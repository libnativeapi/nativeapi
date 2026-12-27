#!/usr/bin/env python3
"""Binary size measurement, exclusion verification, and PR report generator for nativeapi bindings (Dart & Rust).

Subcommands:
  measure-dart   Build bindings/dart/cnativeapi via its native build hook across include/exclude
                 profiles and backend variants, verify exclusions, and output JSON.
  measure-rust   Build bindings/rust/{cnativeapi,nativeapi} and real Rust examples across
                 include/exclude profiles and backend variants, verify exclusions, and output JSON.
  report         Merge measurement JSONs (optionally comparing head against base), render
                 a Markdown PR comment + full summary, and optionally fail on assertion errors.
"""

from __future__ import annotations

import argparse
import concurrent.futures
import gzip
import json
import os
import platform as py_platform
import re
import shutil
import subprocess
import sys
import tempfile
import time
from dataclasses import dataclass
from pathlib import Path
from typing import Any


# ---------------------------------------------------------------------------
# Profiles & Targets
# ---------------------------------------------------------------------------

VIEW_EXT_MODULES = (
    "scroll_view",
    "virtual_list",
    "canvas_view",
)

CAPTURE_MODULES = (
    "screen_capture",
    "screen_capture_common",
    "screen_capturer",
    "screen_recorder",
    "capture_source",
    "audio_capturer",
)

HEAVY_OPTIONAL_MODULES = VIEW_EXT_MODULES + CAPTURE_MODULES


@dataclass(frozen=True)
class ProfileSpec:
    name: str
    label: str
    category: str
    include_modules: tuple[str, ...] = ()
    exclude_modules: tuple[str, ...] = ()
    expect_smaller_than: tuple[str, ...] = ()
    forbid_modules: tuple[str, ...] = ()
    rust_example_pkg: str = "window_example"


PROFILES: dict[str, ProfileSpec] = {
    "default": ProfileSpec(
        name="default",
        label="Default (Full)",
        category="default",
        rust_example_pkg="window_example",
    ),
    "include_minimal": ProfileSpec(
        name="include_minimal",
        label="Include: url_opener (Minimal)",
        category="include",
        include_modules=("url_opener",),
        expect_smaller_than=("default",),
        forbid_modules=("canvas_view", "virtual_list", "screen_recorder", "screen_capturer"),
        rust_example_pkg="url_opener_example",
    ),
    "include_display": ProfileSpec(
        name="include_display",
        label="Include: display_manager",
        category="include",
        include_modules=("display_manager",),
        expect_smaller_than=("default",),
        forbid_modules=("canvas_view", "virtual_list", "tray_icon", "file_dialog"),
        rust_example_pkg="display_example",
    ),
    "include_keyboard": ProfileSpec(
        name="include_keyboard",
        label="Include: keyboard_monitor",
        category="include",
        include_modules=("keyboard_monitor",),
        expect_smaller_than=("default",),
        forbid_modules=("canvas_view", "virtual_list", "screen_recorder", "tray_icon"),
        rust_example_pkg="keyboard_example",
    ),
    "include_app_lite": ProfileSpec(
        name="include_app_lite",
        label="Include: application (Exclude view_ext + capture)",
        category="combined",
        include_modules=("application",),
        exclude_modules=HEAVY_OPTIONAL_MODULES,
        expect_smaller_than=("default",),
        forbid_modules=HEAVY_OPTIONAL_MODULES + ("tray_icon", "file_dialog", "secure_storage", "clipboard"),
        rust_example_pkg="window_example",
    ),
    "include_app_display": ProfileSpec(
        name="include_app_display",
        label="Include: application + display_manager (Lite)",
        category="combined",
        include_modules=("application", "display_manager"),
        exclude_modules=HEAVY_OPTIONAL_MODULES,
        expect_smaller_than=("default",),
        forbid_modules=HEAVY_OPTIONAL_MODULES + ("tray_icon", "file_dialog", "secure_storage"),
        rust_example_pkg="display_example",
    ),
    "include_window": ProfileSpec(
        name="include_window",
        label="Include: application + window + canvas_view",
        category="include",
        include_modules=("application", "window", "canvas_view"),
        forbid_modules=("tray_icon", "file_dialog"),
        rust_example_pkg="window_example",
    ),
    "include_window_lite": ProfileSpec(
        name="include_window_lite",
        label="Include: application + window (Exclude view_ext + capture)",
        category="combined",
        include_modules=("application", "window"),
        exclude_modules=HEAVY_OPTIONAL_MODULES,
        expect_smaller_than=("default", "include_window"),
        forbid_modules=HEAVY_OPTIONAL_MODULES + ("tray_icon",),
        rust_example_pkg="window_example",
    ),
    "exclude_view_ext": ProfileSpec(
        name="exclude_view_ext",
        label="Exclude: scroll_view + virtual_list + canvas_view",
        category="exclude",
        exclude_modules=VIEW_EXT_MODULES,
        expect_smaller_than=("default",),
        forbid_modules=VIEW_EXT_MODULES,
        rust_example_pkg="window_example",
    ),
    "exclude_capture": ProfileSpec(
        name="exclude_capture",
        label="Exclude: screen/audio capture",
        category="exclude",
        exclude_modules=CAPTURE_MODULES,
        expect_smaller_than=("default",),
        forbid_modules=CAPTURE_MODULES,
        rust_example_pkg="window_example",
    ),
    "exclude_view_and_capture": ProfileSpec(
        name="exclude_view_and_capture",
        label="Exclude: view_ext + capture",
        category="exclude",
        exclude_modules=HEAVY_OPTIONAL_MODULES,
        expect_smaller_than=("default",),
        forbid_modules=HEAVY_OPTIONAL_MODULES,
        rust_example_pkg="window_example",
    ),
}

PRIMARY_DART_PROFILES = (
    "default",
    "include_app_lite",
    "exclude_view_ext",
    "exclude_capture",
    "exclude_view_and_capture",
)

COMPACT_DART_PROFILES = (
    "default",
    "include_app_lite",
    "exclude_view_and_capture",
)

PRIMARY_RUST_PROFILES = (
    "default",
    "include_minimal",
    "include_display",
    "include_window_lite",
    "exclude_view_ext",
    "exclude_capture",
    "exclude_view_and_capture",
)

COMPACT_RUST_PROFILES = (
    "default",
    "include_minimal",
    "exclude_view_and_capture",
)


@dataclass(frozen=True)
class TargetSpec:
    id: str
    binding: str  # "dart" | "rust"
    display_name: str
    module_platform: str  # "linux" | "macos" | "windows"
    artifact_kind: str  # "elf_so" | "macho_dylib" | "pe_dll" | "elf_bin" | "macho_bin" | "pe_exe"
    default_profiles: tuple[str, ...]
    variant_group: str | None = None
    variant_label: str | None = None
    linux_backend: str | None = None
    winui3: bool = False


TARGETS: dict[str, TargetSpec] = {
    # Dart / Flutter (cnativeapi shared library via build hook)
    "dart-linux-gtk3": TargetSpec(
        id="dart-linux-gtk3",
        binding="dart",
        display_name="Dart / Flutter · Linux (GTK3)",
        module_platform="linux",
        artifact_kind="elf_so",
        default_profiles=PRIMARY_DART_PROFILES,
        variant_group="dart-linux",
        variant_label="GTK3 (Default)",
        linux_backend="gtk3",
    ),
    "dart-linux-gtk4": TargetSpec(
        id="dart-linux-gtk4",
        binding="dart",
        display_name="Dart / Flutter · Linux (GTK4)",
        module_platform="linux",
        artifact_kind="elf_so",
        default_profiles=COMPACT_DART_PROFILES,
        variant_group="dart-linux",
        variant_label="GTK4",
        linux_backend="gtk4",
    ),
    "dart-macos": TargetSpec(
        id="dart-macos",
        binding="dart",
        display_name="Dart / Flutter · macOS",
        module_platform="macos",
        artifact_kind="macho_dylib",
        default_profiles=PRIMARY_DART_PROFILES,
    ),
    "dart-windows": TargetSpec(
        id="dart-windows",
        binding="dart",
        display_name="Dart / Flutter · Windows (Win32)",
        module_platform="windows",
        artifact_kind="pe_dll",
        default_profiles=PRIMARY_DART_PROFILES,
        variant_group="dart-windows",
        variant_label="Win32 (Default)",
    ),
    "dart-windows-winui3": TargetSpec(
        id="dart-windows-winui3",
        binding="dart",
        display_name="Dart / Flutter · Windows (WinUI 3)",
        module_platform="windows",
        artifact_kind="pe_dll",
        default_profiles=COMPACT_DART_PROFILES,
        variant_group="dart-windows",
        variant_label="WinUI 3",
        winui3=True,
    ),
    # Rust (cnativeapi static lib + linked example binaries)
    "rust-linux-gtk4": TargetSpec(
        id="rust-linux-gtk4",
        binding="rust",
        display_name="Rust · Linux (GTK4)",
        module_platform="linux",
        artifact_kind="elf_bin",
        default_profiles=PRIMARY_RUST_PROFILES,
        variant_group="rust-linux",
        variant_label="GTK4 (Default)",
        linux_backend="GTK4",
    ),
    "rust-linux-gtk3": TargetSpec(
        id="rust-linux-gtk3",
        binding="rust",
        display_name="Rust · Linux (GTK3)",
        module_platform="linux",
        artifact_kind="elf_bin",
        default_profiles=COMPACT_RUST_PROFILES,
        variant_group="rust-linux",
        variant_label="GTK3",
        linux_backend="GTK3",
    ),
    "rust-macos": TargetSpec(
        id="rust-macos",
        binding="rust",
        display_name="Rust · macOS",
        module_platform="macos",
        artifact_kind="macho_bin",
        default_profiles=PRIMARY_RUST_PROFILES,
    ),
    "rust-windows": TargetSpec(
        id="rust-windows",
        binding="rust",
        display_name="Rust · Windows",
        module_platform="windows",
        artifact_kind="pe_exe",
        default_profiles=PRIMARY_RUST_PROFILES,
    ),
}


# ---------------------------------------------------------------------------
# Utilities
# ---------------------------------------------------------------------------

def log(msg: str) -> None:
    print(f"[nativeapi-size] {msg}", flush=True)


def run_cmd(
    cmd: list[str],
    *,
    cwd: Path | None = None,
    env: dict[str, str] | None = None,
    capture: bool = False,
    check: bool = True,
) -> subprocess.CompletedProcess[str]:
    log(f"$ {' '.join(str(c) for c in cmd)}")
    return subprocess.run(
        [str(c) for c in cmd],
        cwd=str(cwd) if cwd else None,
        env=env,
        text=True,
        capture_output=capture,
        check=check,
    )


def gzip_size(path: Path) -> int:
    return len(gzip.compress(path.read_bytes(), compresslevel=9, mtime=0))


def format_bytes(num: int | float | None) -> str:
    if num is None:
        return "—"
    sign = "-" if num < 0 else ""
    v = abs(float(num))
    if v < 1024:
        return f"{sign}{int(round(v))} B"
    if v < 1024 * 1024:
        return f"{sign}{v / 1024:.1f} KB"
    return f"{sign}{v / (1024 * 1024):.2f} MB"


def format_delta(
    base_val: int | None,
    head_val: int | None,
    *,
    warn_pct: float = 5.0,
    warn_bytes: int = 50 * 1024,
) -> tuple[str, str]:
    if head_val is None:
        return "—", "➖"
    if base_val is None:
        return "new", "🆕"
    diff = head_val - base_val
    pct = (diff / base_val * 100.0) if base_val > 0 else (100.0 if diff > 0 else 0.0)
    sign = "+" if diff > 0 else ""
    text = f"{sign}{format_bytes(diff)} ({sign}{pct:.2f}%)"
    if diff == 0:
        return "0 B (0.00%)", "✅"
    if diff > 0 and (pct >= warn_pct or diff >= warn_bytes):
        return f"**{text}**", "⚠️"
    if diff < 0 and (abs(pct) >= 1.0 or abs(diff) >= 10 * 1024):
        return text, "📉"
    return text, "✅"


def format_savings(default_val: int | None, filtered_val: int | None) -> str:
    if not default_val or filtered_val is None:
        return "—"
    diff = filtered_val - default_val
    pct = diff / default_val * 100.0
    sign = "+" if diff > 0 else ""
    return f"{sign}{format_bytes(diff)} ({sign}{pct:.1f}%)"


def source_stem_from_object(obj_name_or_path: str, platform_name: str) -> str:
    norm = obj_name_or_path.replace("\\", "/")
    name = norm.split("/")[-1]
    for ext in (".obj", ".o"):
        if name.endswith(ext):
            name = name[: -len(ext)]
            break
    for ext in (".cpp", ".mm", ".cc", ".cxx", ".c"):
        if name.endswith(ext):
            name = name[: -len(ext)]
            break
    if name.endswith("_c"):
        return name[:-2]
    suffix = f"_{platform_name}"
    if name.endswith(suffix):
        base = name[: -len(suffix)]
        if base.endswith("_winui3"):
            base = base[: -len("_winui3")]
        return base
    return name


def extract_capi_symbols_for_module(core_dir: Path, stem: str) -> set[str]:
    header = core_dir / "src" / "capi" / f"{stem}_c.h"
    if not header.exists():
        return set()
    text = header.read_text(encoding="utf-8", errors="replace")
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.S)
    text = re.sub(r"//.*", "", text)
    return set(re.findall(r"\b(native_[a-z0-9_]+)\s*\(", text))


def find_vs_tool(tool_name: str) -> str | None:
    found = shutil.which(tool_name)
    if found:
        return found
    if os.name != "nt":
        return None
    vswhere = (
        Path(os.environ.get("ProgramFiles(x86)", r"C:\Program Files (x86)"))
        / "Microsoft Visual Studio"
        / "Installer"
        / "vswhere.exe"
    )
    if not vswhere.exists():
        return None
    try:
        res = subprocess.run(
            [
                str(vswhere),
                "-latest",
                "-products",
                "*",
                "-requires",
                "Microsoft.VisualStudio.Component.VC.Tools.x86.x64",
                "-property",
                "installationPath",
            ],
            capture_output=True,
            text=True,
            check=True,
        )
        vs_path = Path(res.stdout.strip())
        candidates = sorted(
            vs_path.glob(f"VC/Tools/MSVC/*/bin/Hostx64/x64/{tool_name}"),
            reverse=True,
        )
        if candidates:
            return str(candidates[0])
    except Exception:
        return None
    return None


def strip_binary(artifact_kind: str, binary_path: Path) -> Path:
    stripped = binary_path.with_name(binary_path.stem + ".stripped" + binary_path.suffix)
    shutil.copy2(binary_path, stripped)

    if artifact_kind in ("pe_dll", "pe_exe"):
        return stripped
    if artifact_kind == "macho_dylib":
        strip_bin = shutil.which("strip")
        if strip_bin:
            run_cmd([strip_bin, "-x", str(stripped)], capture=True)
        return stripped
    if artifact_kind == "macho_bin":
        strip_bin = shutil.which("strip")
        if strip_bin:
            run_cmd([strip_bin, "-u", "-r", str(stripped)], capture=True, check=False)
        return stripped
    # ELF shared library or executable
    strip_bin = shutil.which("llvm-strip") or shutil.which("strip")
    if strip_bin:
        run_cmd([strip_bin, "--strip-all", str(stripped)], capture=True)
    return stripped


def inspect_symbols(artifact_kind: str, binary_path: Path) -> tuple[set[str], str]:
    symbols: set[str] = set()
    if artifact_kind == "pe_dll":
        dumpbin = find_vs_tool("dumpbin.exe")
        if dumpbin:
            res = run_cmd([dumpbin, "/EXPORTS", str(binary_path)], capture=True, check=False)
            if res.returncode == 0:
                for line in res.stdout.splitlines():
                    m = re.search(r"\b(native_[a-z0-9_]+|free_c_[a-z0-9_]+)\b", line)
                    if m:
                        symbols.add(m.group(1))
                return symbols, "dumpbin /EXPORTS"
        data = binary_path.read_bytes()
        for m in re.finditer(rb"(native_[a-z0-9_]+)", data):
            symbols.add(m.group(1).decode("ascii", errors="ignore"))
        return symbols, "binary-scan"

    if artifact_kind == "pe_exe":
        # For static-linked PE exe (Rust), inspect the accompanying nativeapi.lib via dumpbin /SYMBOLS
        # or fall back to binary string scan if needed.
        data = binary_path.read_bytes()
        for m in re.finditer(rb"(native_[a-z0-9_]+)", data):
            symbols.add(m.group(1).decode("ascii", errors="ignore"))
        return symbols, "binary-scan"

    if artifact_kind in ("macho_dylib", "macho_bin"):
        nm = shutil.which("nm")
        if nm:
            res = run_cmd([nm, "-gU", str(binary_path)], capture=True, check=False)
            if res.returncode == 0:
                for line in res.stdout.splitlines():
                    parts = line.split()
                    if parts:
                        sym = parts[-1].lstrip("_")
                        if sym.startswith(("native_", "free_c_")):
                            symbols.add(sym)
                return symbols, "nm -gU"

    if artifact_kind in ("elf_so", "elf_bin"):
        nm = shutil.which("llvm-nm") or shutil.which("nm")
        if nm:
            flags = ["-D", "--defined-only"] if artifact_kind == "elf_so" else ["--defined-only"]
            res = run_cmd([nm, *flags, str(binary_path)], capture=True, check=False)
            if res.returncode == 0:
                for line in res.stdout.splitlines():
                    parts = line.split()
                    if parts and parts[-1].startswith(("native_", "free_c_")):
                        symbols.add(parts[-1])
                return symbols, f"{Path(nm).name} {' '.join(flags)}"

    return symbols, "unavailable"


def inspect_archive_symbols(archive_path: Path) -> tuple[set[str], str]:
    """Inspect defined native_* C API symbols inside a static library (.a / .lib)."""
    symbols: set[str] = set()
    if archive_path.suffix == ".lib":
        dumpbin = find_vs_tool("dumpbin.exe")
        if dumpbin:
            res = run_cmd([dumpbin, "/SYMBOLS", str(archive_path)], capture=True, check=False)
            if res.returncode == 0:
                for line in res.stdout.splitlines():
                    if "External" in line and "UNDEF" not in line:
                        m = re.search(r"\b(native_[a-z0-9_]+|free_c_[a-z0-9_]+)\b", line)
                        if m:
                            symbols.add(m.group(1))
                return symbols, "dumpbin /SYMBOLS"
        return symbols, "unavailable"

    nm = shutil.which("llvm-nm") or shutil.which("nm")
    if nm:
        res = run_cmd([nm, "-g", "--defined-only", str(archive_path)], capture=True, check=False)
        if res.returncode == 0:
            for line in res.stdout.splitlines():
                parts = line.split()
                if parts:
                    sym = parts[-1].lstrip("_")
                    if sym.startswith(("native_", "free_c_")):
                        symbols.add(sym)
            return symbols, f"{Path(nm).name} -g --defined-only"
    return symbols, "unavailable"


def check_forbidden_modules(
    core_dir: Path,
    target_id: str,
    profile: ProfileSpec,
    compiled_stems: set[str],
    symbols: set[str],
    sym_tool: str,
) -> list[dict[str, Any]]:
    assertions: list[dict[str, Any]] = []
    if not profile.forbid_modules:
        return assertions

    leaked_objs = sorted(m for m in profile.forbid_modules if m in compiled_stems)
    assertions.append({
        "name": f"{target_id}/{profile.name}: excluded objects absent",
        "passed": len(leaked_objs) == 0,
        "detail": (
            f"Checked {len(profile.forbid_modules)} forbidden modules; 0 compiled."
            if not leaked_objs
            else f"Forbidden object files compiled: {', '.join(leaked_objs)}"
        ),
    })

    if sym_tool != "unavailable":
        leaked_syms: list[str] = []
        total_checked = 0
        for mod in profile.forbid_modules:
            mod_syms = extract_capi_symbols_for_module(core_dir, mod)
            total_checked += len(mod_syms)
            leaked_syms.extend(sorted(s for s in mod_syms if s in symbols)[:5])
        assertions.append({
            "name": f"{target_id}/{profile.name}: excluded C API symbols absent",
            "passed": len(leaked_syms) == 0,
            "detail": (
                f"Verified via {sym_tool}: 0/{total_checked} forbidden C API symbols present."
                if not leaked_syms
                else f"Leaked symbols ({sym_tool}): {', '.join(leaked_syms[:10])}"
            ),
        })
    return assertions


def evaluate_cross_profile_assertions(
    target: TargetSpec,
    profile_results: dict[str, dict[str, Any]],
) -> list[dict[str, Any]]:
    checks: list[dict[str, Any]] = []
    for pname, data in profile_results.items():
        spec = PROFILES.get(pname)
        if not spec or not spec.expect_smaller_than:
            continue
        cur_inter = data["intermediate"]["raw_bytes"]
        cur_strip = data["linked"]["stripped_bytes"]
        for ref_name in spec.expect_smaller_than:
            if ref_name not in profile_results:
                continue
            ref = profile_results[ref_name]
            ref_inter = ref["intermediate"]["raw_bytes"]
            # For Rust include_minimal / include_display, compare against the matching default example binary
            # if recorded in ref["extra_linked"], so the comparison is apples-to-apples!
            ref_strip = ref["linked"]["stripped_bytes"]
            ref_label = ref_name
            if target.binding == "rust" and ref_name == "default":
                ex_pkg = spec.rust_example_pkg
                if ex_pkg in ref.get("extra_linked", {}):
                    ref_strip = ref["extra_linked"][ex_pkg]["stripped_bytes"]
                    ref_label = f"{ref_name}:{ex_pkg}"

            # Only assert intermediate/object shrinkage when intermediate artifacts were produced on disk
            # (e.g., native_toolchain_c on Linux compiles .cpp directly to .so without keeping .o files).
            if ref_inter > 0:
                inter_ok = cur_inter < ref_inter
                inter_diff = ref_inter - cur_inter
                inter_pct = (inter_diff / ref_inter * 100.0) if ref_inter else 0.0
                checks.append({
                    "name": f"{target.id}/{pname} < {ref_name} ({data['intermediate']['label']})",
                    "passed": inter_ok,
                    "detail": (
                        f"{format_bytes(cur_inter)} vs {format_bytes(ref_inter)} "
                        f"(-{format_bytes(inter_diff)}, -{inter_pct:.1f}%)"
                    ),
                })

            # For Dart dynamic libraries (exports all compiled C API symbols), stripped shared lib MUST be strictly smaller.
            # For Rust statically-linked executables, linker GC already strips unreferenced code in `default`,
            # so filtered exe is guaranteed <= default exe (and static archive is strictly smaller above).
            linked_ok = (cur_strip < ref_strip) if target.binding == "dart" else (cur_strip <= ref_strip)
            linked_diff = ref_strip - cur_strip
            linked_pct = (linked_diff / ref_strip * 100.0) if ref_strip else 0.0
            checks.append({
                "name": f"{target.id}/{pname} {'<' if target.binding == 'dart' else '<='} {ref_label} (linked stripped)",
                "passed": linked_ok,
                "detail": (
                    f"{format_bytes(cur_strip)} vs {format_bytes(ref_strip)} "
                    f"[{format_savings(ref_strip, cur_strip)}]"
                ),
            })
    return checks


# ---------------------------------------------------------------------------
# Dart (cnativeapi build hook) Measurement
# ---------------------------------------------------------------------------

def cmd_measure_dart(args: argparse.Namespace) -> int:
    repo_dir = Path(args.repo_dir).resolve()
    core_dir = repo_dir / "core"
    cnativeapi_dir = repo_dir / "bindings" / "dart" / "cnativeapi"
    helper_script = Path(__file__).resolve().parent / "measure_dart_hook.dart"

    if not (cnativeapi_dir / "hook" / "build.dart").exists():
        raise SystemExit(f"cnativeapi hook not found under {cnativeapi_dir}")
    if not helper_script.exists():
        raise SystemExit(f"Helper script not found: {helper_script}")

    target = TARGETS[args.target]
    if target.binding != "dart":
        raise SystemExit(f"Target {target.id} is not a Dart target")

    profile_names = (
        [p.strip() for p in args.profiles.split(",") if p.strip()]
        if args.profiles
        else list(target.default_profiles)
    )
    for p in profile_names:
        if p not in PROFILES:
            raise SystemExit(f"Unknown profile '{p}'")

    dart_bin = shutil.which("dart") or shutil.which("dart.bat")
    if not dart_bin:
        raise SystemExit("dart executable not found in PATH")

    work_dir = Path(args.work_dir).resolve() if args.work_dir else Path(tempfile.mkdtemp(prefix="nativeapi_dart_size_"))
    try:
        profile_results: dict[str, dict[str, Any]] = {}
        all_assertions: list[dict[str, Any]] = []

        def _run_one(pname: str) -> tuple[str, dict[str, Any]]:
            profile = PROFILES[pname]
            log(f"=== Measuring {target.display_name} [{pname}] ===")
            out_dir = work_dir / f"{target.id}_{pname}"
            if out_dir.exists():
                shutil.rmtree(out_dir)

            # Generate a tiny wrapper in out_dir pointing at repo_dir's own hook/build.dart
            # so measuring a PR base checkout runs base's hook/build.dart (not head's).
            hook_uri = (cnativeapi_dir / "hook" / "build.dart").resolve().as_uri()
            runner_src = helper_script.read_text(encoding="utf-8").replace(
                "import '../../bindings/dart/cnativeapi/hook/build.dart' as cnativeapi_hook;",
                f"import '{hook_uri}' as cnativeapi_hook;",
            )
            out_dir.mkdir(parents=True, exist_ok=True)
            runner_file = out_dir / "run_dart_hook.dart"
            runner_file.write_text(runner_src, encoding="utf-8")

            pkg_config = repo_dir / ".dart_tool" / "package_config.json"
            if not pkg_config.exists():
                pkg_config = cnativeapi_dir / ".dart_tool" / "package_config.json"

            cmd = [dart_bin, "run"]
            if pkg_config.exists():
                cmd.append(f"--packages={pkg_config}")
            cmd.extend([str(runner_file), "--out-dir", str(out_dir)])
            if profile.include_modules:
                cmd.extend(["--include-modules", ",".join(profile.include_modules)])
            if profile.exclude_modules:
                cmd.extend(["--exclude-modules", ",".join(profile.exclude_modules)])
            if target.linux_backend:
                cmd.extend(["--linux-backend", target.linux_backend])
            if target.winui3:
                cmd.append("--winui3")

            # Clear ambient filter env vars so each profile is deterministic.
            env = os.environ.copy()
            env.pop("NATIVEAPI_INCLUDE_MODULES", None)
            env.pop("NATIVEAPI_EXCLUDE_MODULES", None)
            env.pop("NATIVEAPI_LINUX_BACKEND", None)

            run_cmd(cmd, cwd=cnativeapi_dir, env=env)

            hook_meta = json.loads((out_dir / "hook_result.json").read_text(encoding="utf-8"))
            main_asset = Path(hook_meta["main_asset_path"])
            linked_raw = main_asset.stat().st_size
            stripped_asset = strip_binary(target.artifact_kind, main_asset)
            linked_stripped = stripped_asset.stat().st_size
            linked_gzip = gzip_size(stripped_asset)

            # Aggregate intermediate object files by module stem
            modules_map: dict[str, dict[str, Any]] = {}
            compiled_stems: set[str] = set()
            total_obj_bytes = 0
            for obj in hook_meta.get("object_files", []):
                stem = source_stem_from_object(obj["rel_path"], target.module_platform)
                compiled_stems.add(stem)
                sz = int(obj["bytes"])
                total_obj_bytes += sz
                entry = modules_map.setdefault(stem, {"bytes": 0, "files": 0})
                entry["bytes"] += sz
                entry["files"] += 1

            exported_syms, sym_tool = inspect_symbols(target.artifact_kind, main_asset)
            assertions = check_forbidden_modules(
                core_dir, target.id, profile, compiled_stems, exported_syms, sym_tool
            )

            extra_artifacts: dict[str, int] = {}
            for ea in hook_meta.get("extra_assets", []):
                extra_artifacts[ea["file"]] = int(ea["raw_bytes"])

            prof_payload: dict[str, Any] = {
                "profile": pname,
                "label": profile.label,
                "category": profile.category,
                "include_modules": list(profile.include_modules),
                "exclude_modules": list(profile.exclude_modules),
                "intermediate": {
                    "label": "Compiled Objects",
                    "raw_bytes": total_obj_bytes,
                    "object_files": len(hook_meta.get("object_files", [])),
                    "module_count": len(modules_map),
                },
                "linked": {
                    "file": main_asset.name,
                    "kind": target.artifact_kind,
                    "raw_bytes": linked_raw,
                    "stripped_bytes": linked_stripped,
                    "gzip_bytes": linked_gzip,
                    "exported_capi_symbols": len(exported_syms),
                    "symbol_tool": sym_tool,
                },
                "extra_artifacts": extra_artifacts,
                "assertions": assertions,
                "duration_sec": hook_meta.get("duration_sec", 0.0),
            }
            if pname == "default":
                prof_payload["modules"] = dict(
                    sorted(modules_map.items(), key=lambda kv: kv[1]["bytes"], reverse=True)
                )
            return pname, prof_payload

        workers = max(1, int(args.jobs or 1))
        if workers == 1 or len(profile_names) <= 1:
            results_list = [_run_one(p) for p in profile_names]
        else:
            # Run sequentially for first profile (warms WinUI3 NuGet/projection cache if enabled),
            # then parallelize the remaining profiles.
            results_list = [_run_one(profile_names[0])]
            with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as ex:
                fut_map = {ex.submit(_run_one, p): p for p in profile_names[1:]}
                ordered_rest: dict[str, dict[str, Any]] = {}
                for fut in concurrent.futures.as_completed(fut_map):
                    k, v = fut.result()
                    ordered_rest[k] = v
                for p in profile_names[1:]:
                    results_list.append((p, ordered_rest[p]))

        for pname, prof_payload in results_list:
            profile_results[pname] = prof_payload
            all_assertions.extend(prof_payload["assertions"])

        all_assertions.extend(evaluate_cross_profile_assertions(target, profile_results))

        payload = build_target_payload(repo_dir, target, args.ref_label, profile_results, all_assertions)
        write_json(Path(args.output), payload)
        return finalize_assertions(all_assertions, args.fail_on_assertion_error)
    finally:
        if not args.keep_work and not args.work_dir and work_dir.exists():
            shutil.rmtree(work_dir, ignore_errors=True)


# ---------------------------------------------------------------------------
# Rust (cnativeapi + nativeapi + examples) Measurement
# ---------------------------------------------------------------------------

def find_newest_cnativeapi_build_dir(target_dir: Path, hinted_out_dir: Path | None = None) -> Path:
    """Locate the cnativeapi Cargo build-script OUT_DIR containing build/src."""
    if hinted_out_dir and (hinted_out_dir / "build" / "src").exists():
        return hinted_out_dir

    # Search recursively across CARGO_TARGET_DIR so both legacy target/release/build/cnativeapi-*/out
    # and newer Cargo build-dir layouts (Rust 1.95+/1.101+) are discovered reliably.
    candidates: list[Path] = []
    for lib_name in ("libnativeapi.a", "nativeapi.lib"):
        for lib_file in target_dir.rglob(lib_name):
            # Expected: <out_dir>/build/src/[Release/]libnativeapi.a
            for parent in lib_file.parents:
                if (parent / "build" / "src").exists():
                    candidates.append(parent)
                    break
    if not candidates:
        raise FileNotFoundError(f"Could not find cnativeapi build output (libnativeapi.a / nativeapi.lib) under {target_dir}")
    candidates.sort(key=lambda p: (p / "build" / "src").stat().st_mtime, reverse=True)
    return candidates[0]


def collect_cmake_objects(cmake_build_dir: Path, module_platform: str) -> tuple[dict[str, dict[str, Any]], set[str]]:
    modules: dict[str, dict[str, Any]] = {}
    stems: set[str] = set()
    obj_roots = [
        cmake_build_dir / "src" / "CMakeFiles" / "nativeapi.dir",
        cmake_build_dir / "src" / "nativeapi.dir" / "Release",
        cmake_build_dir / "src" / "nativeapi.dir",
    ]
    obj_files: list[Path] = []
    for root in obj_roots:
        if root.exists():
            obj_files.extend(p for p in root.rglob("*") if p.is_file() and p.suffix in (".o", ".obj"))
            if obj_files:
                break
    for obj in obj_files:
        stem = source_stem_from_object(obj.as_posix(), module_platform)
        stems.add(stem)
        entry = modules.setdefault(stem, {"bytes": 0, "files": 0})
        entry["bytes"] += obj.stat().st_size
        entry["files"] += 1
    return modules, stems


def locate_static_core_lib(cmake_build_dir: Path) -> Path:
    for pattern in ("src/libnativeapi.a", "src/Release/nativeapi.lib", "src/nativeapi.lib"):
        p = cmake_build_dir / pattern
        if p.is_file():
            return p
    raise FileNotFoundError(f"libnativeapi.a / nativeapi.lib not found in {cmake_build_dir}")


def locate_rust_exe(target_dir: Path, pkg_name: str) -> Path:
    suffix = ".exe" if os.name == "nt" else ""
    p = target_dir / "release" / f"{pkg_name}{suffix}"
    if not p.is_file():
        raise FileNotFoundError(f"Rust binary not found at {p}")
    return p


def cmd_measure_rust(args: argparse.Namespace) -> int:
    repo_dir = Path(args.repo_dir).resolve()
    core_dir = repo_dir / "core"

    target = TARGETS[args.target]
    if target.binding != "rust":
        raise SystemExit(f"Target {target.id} is not a Rust target")

    profile_names = (
        [p.strip() for p in args.profiles.split(",") if p.strip()]
        if args.profiles
        else list(target.default_profiles)
    )
    for p in profile_names:
        if p not in PROFILES:
            raise SystemExit(f"Unknown profile '{p}'")

    cargo_bin = shutil.which("cargo")
    if not cargo_bin:
        raise SystemExit("cargo executable not found in PATH")

    work_dir = Path(args.work_dir).resolve() if args.work_dir else Path(tempfile.mkdtemp(prefix="nativeapi_rust_size_"))
    cargo_target_dir = work_dir / "target"

    try:
        profile_results: dict[str, dict[str, Any]] = {}
        all_assertions: list[dict[str, Any]] = []

        for pname in profile_names:
            t0 = time.monotonic()
            profile = PROFILES[pname]
            log(f"=== Measuring {target.display_name} [{pname}] ===")

            env = os.environ.copy()
            env["CARGO_TARGET_DIR"] = str(cargo_target_dir)
            # ThinLTO lets rustc dead-strip unreachable FFI wrappers in nativeapi.rlib so
            # filtered core builds (NATIVEAPI_INCLUDE_MODULES / NATIVEAPI_EXCLUDE_MODULES)
            # link cleanly without pulling in excluded C API symbols.
            env["CARGO_PROFILE_RELEASE_LTO"] = "thin"
            if profile.include_modules:
                env["NATIVEAPI_INCLUDE_MODULES"] = ",".join(profile.include_modules)
            else:
                env.pop("NATIVEAPI_INCLUDE_MODULES", None)
            if profile.exclude_modules:
                env["NATIVEAPI_EXCLUDE_MODULES"] = ",".join(profile.exclude_modules)
            else:
                env.pop("NATIVEAPI_EXCLUDE_MODULES", None)
            if target.linux_backend:
                env["NATIVEAPI_LINUX_BACKEND"] = target.linux_backend
            else:
                env.pop("NATIVEAPI_LINUX_BACKEND", None)

            # Clean cnativeapi build artifacts between profiles using official Cargo CLI
            # so object lists never mix across profiles on any Cargo version while keeping deps cached.
            if profile_results:
                run_cmd([cargo_bin, "clean", "-p", "cnativeapi", "--release"], cwd=repo_dir, env=env, check=False)

            pkgs = [profile.rust_example_pkg]
            if pname == "default":
                # Build all three representative examples on default for apples-to-apples comparisons.
                pkgs = ["window_example", "display_example", "url_opener_example"]

            cmd = [cargo_bin, "build", "--release", "--locked", "--message-format=json-render-diagnostics"]
            for pkg in pkgs:
                cmd.extend(["-p", pkg])
            proc = run_cmd(cmd, cwd=repo_dir, env=env, capture=True, check=False)
            if proc.stderr:
                print(proc.stderr, file=sys.stderr, end="", flush=True)
            if proc.returncode != 0:
                raise subprocess.CalledProcessError(proc.returncode, cmd, output=proc.stdout, stderr=proc.stderr)

            hinted_out_dir: Path | None = None
            exe_paths: dict[str, Path] = {}
            rlib_paths: dict[str, Path] = {}
            for line in proc.stdout.splitlines():
                line = line.strip()
                if not line.startswith("{"):
                    continue
                try:
                    msg = json.loads(line)
                except json.JSONDecodeError:
                    continue
                reason = msg.get("reason")
                if reason == "build-script-executed":
                    pkg_id = str(msg.get("package_id", ""))
                    if "cnativeapi" in pkg_id and msg.get("out_dir"):
                        hinted_out_dir = Path(msg["out_dir"])
                elif reason == "compiler-artifact":
                    tgt = msg.get("target") or {}
                    tname = tgt.get("name", "")
                    exe = msg.get("executable")
                    if exe and tname:
                        exe_paths[tname] = Path(exe)
                    for fn in msg.get("filenames") or []:
                        if fn.endswith(".rlib") and tname in ("cnativeapi", "nativeapi"):
                            rlib_paths[f"lib{tname}.rlib"] = Path(fn)

            cnative_out = find_newest_cnativeapi_build_dir(cargo_target_dir, hinted_out_dir)
            cmake_build = cnative_out / "build"
            static_lib = locate_static_core_lib(cmake_build)
            static_raw = static_lib.stat().st_size
            static_gz = gzip_size(static_lib)
            modules_map, compiled_stems = collect_cmake_objects(cmake_build, target.module_platform)

            main_exe = exe_paths.get(profile.rust_example_pkg) or locate_rust_exe(cargo_target_dir, profile.rust_example_pkg)
            linked_raw = main_exe.stat().st_size
            stripped_exe = strip_binary(target.artifact_kind, main_exe)
            linked_stripped = stripped_exe.stat().st_size
            linked_gzip = gzip_size(stripped_exe)

            extra_linked: dict[str, dict[str, Any]] = {}
            if pname == "default":
                for ex_pkg in pkgs:
                    ex_bin = exe_paths.get(ex_pkg) or locate_rust_exe(cargo_target_dir, ex_pkg)
                    ex_strip = strip_binary(target.artifact_kind, ex_bin)
                    extra_linked[ex_pkg] = {
                        "file": ex_bin.name,
                        "raw_bytes": ex_bin.stat().st_size,
                        "stripped_bytes": ex_strip.stat().st_size,
                        "gzip_bytes": gzip_size(ex_strip),
                    }

            # Inspect static archive symbols to verify excluded modules truly aren't compiled/archived.
            arch_syms, sym_tool = inspect_archive_symbols(static_lib)
            assertions = check_forbidden_modules(
                core_dir, target.id, profile, compiled_stems, arch_syms, sym_tool
            )
            all_assertions.extend(assertions)

            # Record rlib sizes as metadata if present
            extra_artifacts: dict[str, int] = {}
            for k, p in rlib_paths.items():
                if p.is_file():
                    extra_artifacts[k] = p.stat().st_size

            prof_payload: dict[str, Any] = {
                "profile": pname,
                "label": profile.label,
                "category": profile.category,
                "include_modules": list(profile.include_modules),
                "exclude_modules": list(profile.exclude_modules),
                "intermediate": {
                    "label": "Static Core Lib",
                    "file": static_lib.name,
                    "raw_bytes": static_raw,
                    "gzip_bytes": static_gz,
                    "object_files": sum(m["files"] for m in modules_map.values()),
                    "module_count": len(modules_map),
                },
                "linked": {
                    "file": main_exe.name,
                    "package": profile.rust_example_pkg,
                    "kind": target.artifact_kind,
                    "raw_bytes": linked_raw,
                    "stripped_bytes": linked_stripped,
                    "gzip_bytes": linked_gzip,
                    "exported_capi_symbols": len(arch_syms),
                    "symbol_tool": sym_tool,
                },
                "extra_linked": extra_linked,
                "extra_artifacts": extra_artifacts,
                "assertions": assertions,
                "duration_sec": round(time.monotonic() - t0, 1),
            }
            if pname == "default":
                prof_payload["modules"] = dict(
                    sorted(modules_map.items(), key=lambda kv: kv[1]["bytes"], reverse=True)
                )
            profile_results[pname] = prof_payload

        all_assertions.extend(evaluate_cross_profile_assertions(target, profile_results))

        payload = build_target_payload(repo_dir, target, args.ref_label, profile_results, all_assertions)
        write_json(Path(args.output), payload)
        return finalize_assertions(all_assertions, args.fail_on_assertion_error)
    finally:
        if not args.keep_work and not args.work_dir and work_dir.exists():
            shutil.rmtree(work_dir, ignore_errors=True)


def build_target_payload(
    repo_dir: Path,
    target: TargetSpec,
    ref_label: str,
    profile_results: dict[str, dict[str, Any]],
    assertions: list[dict[str, Any]],
) -> dict[str, Any]:
    git_sha = ""
    core_sha = ""
    try:
        git_sha = subprocess.check_output(["git", "-C", str(repo_dir), "rev-parse", "--short", "HEAD"], text=True).strip()
    except Exception:
        pass
    try:
        core_sha = subprocess.check_output(["git", "-C", str(repo_dir / "core"), "rev-parse", "--short", "HEAD"], text=True).strip()
    except Exception:
        pass
    return {
        "schema_version": 1,
        "repo": "nativeapi",
        "git_sha": git_sha,
        "core_sha": core_sha,
        "ref_label": ref_label or "",
        "host_os": py_platform.system(),
        "target": {
            "id": target.id,
            "binding": target.binding,
            "display_name": target.display_name,
            "module_platform": target.module_platform,
            "artifact_kind": target.artifact_kind,
            "variant_group": target.variant_group,
            "variant_label": target.variant_label,
        },
        "profiles": profile_results,
        "assertions": assertions,
    }


def write_json(path: Path, payload: dict[str, Any]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(payload, indent=2), encoding="utf-8")
    log(f"Wrote measurement report to {path}")


def finalize_assertions(assertions: list[dict[str, Any]], fail_on_error: bool) -> int:
    failed = [a for a in assertions if not a.get("passed", False)]
    if failed:
        log(f"ASSERTION FAILURES ({len(failed)}):")
        for f in failed:
            log(f"  FAIL: {f['name']} — {f['detail']}")
        if fail_on_error:
            return 1
    else:
        log(f"All {len(assertions)} assertions passed.")
    return 0


# ---------------------------------------------------------------------------
# Report Generation (Merge + Diff Base vs Head + Markdown)
# ---------------------------------------------------------------------------

def load_measurements(paths: list[str]) -> dict[str, dict[str, Any]]:
    by_target: dict[str, dict[str, Any]] = {}
    for raw in paths:
        p = Path(raw)
        files = sorted(p.rglob("*.json")) if p.is_dir() else ([p] if p.exists() else [])
        for f in files:
            try:
                data = json.loads(f.read_text(encoding="utf-8"))
            except Exception as exc:
                log(f"Skipping unreadable JSON {f}: {exc}")
                continue
            if isinstance(data, dict) and "target" in data and "profiles" in data:
                by_target[data["target"]["id"]] = data
    return by_target


def ordered_target_ids(keys: set[str]) -> list[str]:
    order = list(TARGETS.keys())
    return sorted(keys, key=lambda k: order.index(k) if k in order else 999)


def render_markdown_report(
    head_map: dict[str, dict[str, Any]],
    base_map: dict[str, dict[str, Any]],
    *,
    marker: str = "<!-- nativeapi-workspace-size-report -->",
    title: str = "Binary Size Report (nativeapi: Dart/Flutter & Rust)",
    warn_pct: float = 5.0,
    warn_kb: int = 50,
    head_ref: str = "",
    base_ref: str = "",
    max_comment_chars: int | None = None,
) -> tuple[str, dict[str, Any]]:
    warn_bytes = warn_kb * 1024
    target_ids = ordered_target_ids(set(head_map.keys()))

    warnings_list: list[str] = []
    all_assertions: list[dict[str, Any]] = []
    for tid in target_ids:
        all_assertions.extend(head_map[tid].get("assertions", []))
    failed_assertions = [a for a in all_assertions if not a.get("passed", False)]

    for tid in target_ids:
        h = head_map[tid]
        b = base_map.get(tid)
        t_display = h["target"]["display_name"]
        for prof_name, h_prof in h["profiles"].items():
            b_prof = b["profiles"].get(prof_name) if b else None
            if not b_prof:
                continue
            h_sz = h_prof["linked"]["stripped_bytes"]
            b_sz = b_prof["linked"]["stripped_bytes"]
            diff = h_sz - b_sz
            pct = (diff / b_sz * 100.0) if b_sz > 0 else 0.0
            if diff > 0 and (pct >= warn_pct or diff >= warn_bytes):
                warnings_list.append(
                    f"{t_display} `{prof_name}`: +{format_bytes(diff)} (+{pct:.2f}%)"
                )

    lines: list[str] = [marker, f"## 📦 {title}", ""]
    meta_parts: list[str] = []
    if base_ref and head_ref:
        meta_parts.append(f"Comparing `{head_ref}` against `{base_ref}`")
    elif head_ref:
        meta_parts.append(f"Snapshot for `{head_ref}` (no base comparison)")
    meta_parts.append(f"Warning threshold: `> +{warn_pct:.1f}%` or `> +{warn_kb} KB` (non-blocking)")
    lines.append(" · ".join(meta_parts))
    lines.append("")

    if failed_assertions:
        lines.append(
            f"> ❌ **{len(failed_assertions)}/{len(all_assertions)} exclusion/filter assertions FAILED** — see details below."
        )
    elif all_assertions:
        lines.append(f"> ✅ All **{len(all_assertions)}** exclusion & filter assertions passed.")

    if warnings_list:
        lines.append(
            f"> ⚠️ **{len(warnings_list)}** target(s) exceeded size warning threshold (non-blocking): "
            + "; ".join(warnings_list[:5])
            + (" …" if len(warnings_list) > 5 else "")
        )
    elif base_map:
        lines.append("> 🟢 No binary size regressions above warning threshold.")
    lines.append("")

    # 1. Default Full Build Summary
    lines.append("### Default Full Build Summary")
    lines.append("")
    if base_map:
        lines.append(
            "| Target | Artifact | Intermediate / Static (PR / Δ) | Linked Stripped (Base → PR) | Δ Stripped | Gzip (PR / Δ) | Status |"
        )
        lines.append("| :--- | :--- | ---: | ---: | ---: | ---: | :---: |")
    else:
        lines.append(
            "| Target | Artifact | Intermediate / Static | Linked Raw | Linked Stripped | Gzip |"
        )
        lines.append("| :--- | :--- | ---: | ---: | ---: | ---: |")

    for tid in target_ids:
        h = head_map[tid]
        b = base_map.get(tid)
        h_def = h["profiles"].get("default")
        if not h_def:
            continue
        b_def = b["profiles"].get("default") if b else None
        t_label = h["target"]["display_name"]
        art_name = f"`{h_def['linked']['file']}`"
        h_inter = h_def["intermediate"]["raw_bytes"]
        h_raw = h_def["linked"]["raw_bytes"]
        h_strip = h_def["linked"]["stripped_bytes"]
        h_gz = h_def["linked"]["gzip_bytes"]

        if base_map:
            b_inter = b_def["intermediate"]["raw_bytes"] if b_def else None
            b_strip = b_def["linked"]["stripped_bytes"] if b_def else None
            b_gz = b_def["linked"]["gzip_bytes"] if b_def else None
            d_inter, _ = format_delta(b_inter, h_inter, warn_pct=warn_pct, warn_bytes=warn_bytes)
            d_strip, icon = format_delta(b_strip, h_strip, warn_pct=warn_pct, warn_bytes=warn_bytes)
            d_gz, _ = format_delta(b_gz, h_gz, warn_pct=warn_pct, warn_bytes=warn_bytes)
            b_strip_s = format_bytes(b_strip) if b_strip is not None else "—"
            lines.append(
                f"| **{t_label}** | {art_name} | {format_bytes(h_inter)} ({d_inter}) "
                f"| {b_strip_s} → **{format_bytes(h_strip)}** | {d_strip} "
                f"| {format_bytes(h_gz)} ({d_gz}) | {icon} |"
            )
        else:
            lines.append(
                f"| **{t_label}** | {art_name} | {format_bytes(h_inter)} "
                f"| {format_bytes(h_raw)} | **{format_bytes(h_strip)}** | {format_bytes(h_gz)} |"
            )
    lines.append("")

    # 2. Platform Variants Comparison
    variant_groups: dict[str, list[dict[str, Any]]] = {}
    for tid in target_ids:
        vg = head_map[tid]["target"].get("variant_group")
        if vg:
            variant_groups.setdefault(vg, []).append(head_map[tid])

    if any(len(v) >= 2 for v in variant_groups.values()):
        lines.append("### Platform Variant Comparison")
        lines.append("")
        lines.append("| Variant Group | Variant | Intermediate / Static | Linked Stripped | Gzip | vs First Variant |")
        lines.append("| :--- | :--- | ---: | ---: | ---: | ---: |")
        for vg, items in variant_groups.items():
            if len(items) < 2:
                continue
            ref_def = items[0]["profiles"].get("default")
            ref_strip = ref_def["linked"]["stripped_bytes"] if ref_def else None
            for idx, item in enumerate(items):
                d = item["profiles"].get("default")
                if not d:
                    continue
                cur_strip = d["linked"]["stripped_bytes"]
                vs_ref = "baseline" if idx == 0 else format_savings(ref_strip, cur_strip)
                note = ""
                boot = d.get("extra_artifacts", {}).get("Microsoft.WindowsAppRuntime.Bootstrap.dll")
                if boot:
                    note = f" (+{format_bytes(boot)} Bootstrap DLL)"
                lines.append(
                    f"| `{vg}` | {item['target'].get('variant_label') or item['target']['display_name']} "
                    f"| {format_bytes(d['intermediate']['raw_bytes'])} "
                    f"| **{format_bytes(cur_strip)}**{note} "
                    f"| {format_bytes(d['linked']['gzip_bytes'])} | {vs_ref} |"
                )
        lines.append("")

    # 3. Collapsible Include / Exclude Matrix
    lines.append("<details>")
    lines.append("<summary><strong>📊 Include / Exclude Module Filtering Matrix (Dart & Rust)</strong></summary>")
    lines.append("")
    for tid in target_ids:
        h = head_map[tid]
        b = base_map.get(tid)
        h_def = h["profiles"].get("default")
        def_strip = h_def["linked"]["stripped_bytes"] if h_def else None
        def_inter = h_def["intermediate"]["raw_bytes"] if h_def else None
        is_rust = h["target"]["binding"] == "rust"

        lines.append(f"#### {h['target']['display_name']}")
        lines.append("")
        if base_map:
            lines.append("| Profile | Artifact | Intermediate / Static (vs Default) | Linked Stripped (vs Default) | Gzip | Δ vs Base |")
            lines.append("| :--- | :--- | ---: | ---: | ---: | ---: |")
        else:
            lines.append("| Profile | Artifact | Intermediate / Static (vs Default) | Linked Stripped (vs Default) | Gzip |")
            lines.append("| :--- | :--- | ---: | ---: | ---: |")

        for pname, pdata in h["profiles"].items():
            inter_raw = pdata["intermediate"]["raw_bytes"]
            l_strip = pdata["linked"]["stripped_bytes"]
            l_gz = pdata["linked"]["gzip_bytes"]
            vs_inter = "baseline" if pname == "default" else format_savings(def_inter, inter_raw)

            # For Rust, compare against the matching example binary on default when available
            ref_strip_for_row = def_strip
            if is_rust and pname != "default" and h_def:
                pkg = pdata["linked"].get("package")
                if pkg and pkg in h_def.get("extra_linked", {}):
                    ref_strip_for_row = h_def["extra_linked"][pkg]["stripped_bytes"]
            vs_linked = "baseline" if pname == "default" else format_savings(ref_strip_for_row, l_strip)

            if base_map:
                b_prof = b["profiles"].get(pname) if b else None
                b_strip = b_prof["linked"]["stripped_bytes"] if b_prof else None
                d_str, icon = format_delta(b_strip, l_strip, warn_pct=warn_pct, warn_bytes=warn_bytes)
                lines.append(
                    f"| `{pname}` ({pdata['label']}) | `{pdata['linked']['file']}` "
                    f"| {format_bytes(inter_raw)} ({vs_inter}) | **{format_bytes(l_strip)}** ({vs_linked}) "
                    f"| {format_bytes(l_gz)} | {icon} {d_str} |"
                )
            else:
                lines.append(
                    f"| `{pname}` ({pdata['label']}) | `{pdata['linked']['file']}` "
                    f"| {format_bytes(inter_raw)} ({vs_inter}) | **{format_bytes(l_strip)}** ({vs_linked}) "
                    f"| {format_bytes(l_gz)} |"
                )
        lines.append("")
    lines.append("</details>")
    lines.append("")

    # 4. Collapsible Per-Module Breakdown
    lines.append("<details>")
    lines.append("<summary><strong>🧩 Per-Module Compiled Object Breakdown (Top Modules & Share %)</strong></summary>")
    lines.append("")
    for tid in target_ids:
        h = head_map[tid]
        b = base_map.get(tid)
        h_mods = h["profiles"].get("default", {}).get("modules", {})
        if not h_mods:
            continue
        b_mods = b["profiles"].get("default", {}).get("modules", {}) if b else {}
        total_bytes = sum(v["bytes"] for v in h_mods.values()) or 1
        sorted_mods = sorted(h_mods.items(), key=lambda kv: kv[1]["bytes"], reverse=True)
        top_n = 15

        lines.append(f"#### {h['target']['display_name']} ({len(sorted_mods)} modules, total obj {format_bytes(total_bytes)})")
        lines.append("")
        if base_map:
            lines.append("| # | Module | Object Size | Share | Files | Δ vs Base |")
            lines.append("| ---: | :--- | ---: | ---: | ---: | ---: |")
        else:
            lines.append("| # | Module | Object Size | Share | Files |")
            lines.append("| ---: | :--- | ---: | ---: | ---: |")

        for idx, (mod_name, info) in enumerate(sorted_mods[:top_n], start=1):
            share = info["bytes"] / total_bytes * 100.0
            if base_map:
                b_bytes = b_mods.get(mod_name, {}).get("bytes")
                d_str, icon = format_delta(b_bytes, info["bytes"], warn_pct=10.0, warn_bytes=10 * 1024)
                lines.append(
                    f"| {idx} | `{mod_name}` | {format_bytes(info['bytes'])} | {share:.1f}% | {info['files']} | {icon} {d_str} |"
                )
            else:
                lines.append(
                    f"| {idx} | `{mod_name}` | {format_bytes(info['bytes'])} | {share:.1f}% | {info['files']} |"
                )
        if len(sorted_mods) > top_n:
            rest_bytes = sum(v["bytes"] for _, v in sorted_mods[top_n:])
            rest_share = rest_bytes / total_bytes * 100.0
            extra_col = " | — |" if base_map else " |"
            lines.append(
                f"| — | *Other {len(sorted_mods) - top_n} modules* | {format_bytes(rest_bytes)} | {rest_share:.1f}% | —{extra_col}"
            )
        lines.append("")
    lines.append("</details>")
    lines.append("")

    # 5. Collapsible Assertions
    lines.append("<details>")
    lines.append(
        f"<summary><strong>🛡️ Exclusion & Filter Verification Assertions "
        f"({len(all_assertions) - len(failed_assertions)}/{len(all_assertions)} passed)</strong></summary>"
    )
    lines.append("")
    lines.append("| Status | Check | Details |")
    lines.append("| :---: | :--- | :--- |")
    for a in all_assertions:
        st = "✅" if a.get("passed") else "❌"
        lines.append(f"| {st} | `{a['name']}` | {a['detail']} |")
    lines.append("")
    lines.append("</details>")
    lines.append("")

    md = "\n".join(lines)
    if max_comment_chars and len(md) > max_comment_chars:
        suffix = (
            "\n\n---\n> ℹ️ *Report truncated to fit GitHub PR comment size limit. "
            "See the workflow Job Summary or uploaded `nativeapi-size-report` artifact for the complete breakdown.*\n"
        )
        cut = max_comment_chars - len(suffix)
        md = md[:cut].rsplit("\n", 1)[0] + suffix

    summary = {
        "targets": target_ids,
        "warnings_count": len(warnings_list),
        "warnings": warnings_list,
        "assertions_total": len(all_assertions),
        "assertions_failed": len(failed_assertions),
        "failed_assertions": failed_assertions,
    }
    return md, summary


def cmd_report(args: argparse.Namespace) -> int:
    head_map = load_measurements(args.head)
    if not head_map:
        raise SystemExit(f"No valid head measurement JSON files found in: {args.head}")
    base_map = load_measurements(args.base) if args.base else {}

    md_full, summary = render_markdown_report(
        head_map,
        base_map,
        marker=args.marker,
        title=args.title,
        warn_pct=args.warn_pct,
        warn_kb=args.warn_kb,
        head_ref=args.head_ref or "",
        base_ref=args.base_ref or "",
    )

    if args.markdown_out:
        p = Path(args.markdown_out)
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(md_full, encoding="utf-8")
        log(f"Wrote full Markdown report to {p} ({len(md_full)} chars)")

    if args.comment_out:
        md_comment, _ = render_markdown_report(
            head_map,
            base_map,
            marker=args.marker,
            title=args.title,
            warn_pct=args.warn_pct,
            warn_kb=args.warn_kb,
            head_ref=args.head_ref or "",
            base_ref=args.base_ref or "",
            max_comment_chars=60000,
        )
        p = Path(args.comment_out)
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(md_comment, encoding="utf-8")
        log(f"Wrote PR comment Markdown to {p} ({len(md_comment)} chars)")

    if args.summary_json:
        p = Path(args.summary_json)
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(json.dumps(summary, indent=2), encoding="utf-8")

    if not args.markdown_out and not args.comment_out:
        print(md_full)

    if summary["assertions_failed"] > 0 and args.fail_on_assertion_error:
        log(f"Failing due to {summary['assertions_failed']} failed exclusion/filter assertion(s).")
        return 1
    return 0


# ---------------------------------------------------------------------------
# CLI
# ---------------------------------------------------------------------------

def build_parser() -> argparse.ArgumentParser:
    repo_default = str(Path(__file__).resolve().parent.parent.parent)
    parser = argparse.ArgumentParser(description="nativeapi (Dart & Rust) binary size check tool")
    sub = parser.add_subparsers(dest="command", required=True)

    dart_targets = sorted(k for k, v in TARGETS.items() if v.binding == "dart")
    md = sub.add_parser("measure-dart", help="Measure Dart/Flutter cnativeapi shared library sizes")
    md.add_argument("--repo-dir", default=repo_default)
    md.add_argument("--target", required=True, choices=dart_targets)
    md.add_argument("--profiles", default="")
    md.add_argument("--output", required=True)
    md.add_argument("--ref-label", default="")
    md.add_argument("--work-dir", default="")
    md.add_argument("--keep-work", action="store_true")
    md.add_argument("--jobs", type=int, default=3, help="Parallel profile workers for Dart hook builds")
    md.add_argument("--fail-on-assertion-error", action="store_true")
    md.set_defaults(func=cmd_measure_dart)

    rust_targets = sorted(k for k, v in TARGETS.items() if v.binding == "rust")
    mr = sub.add_parser("measure-rust", help="Measure Rust cnativeapi + example binary sizes")
    mr.add_argument("--repo-dir", default=repo_default)
    mr.add_argument("--target", required=True, choices=rust_targets)
    mr.add_argument("--profiles", default="")
    mr.add_argument("--output", required=True)
    mr.add_argument("--ref-label", default="")
    mr.add_argument("--work-dir", default="")
    mr.add_argument("--keep-work", action="store_true")
    mr.add_argument("--fail-on-assertion-error", action="store_true")
    mr.set_defaults(func=cmd_measure_rust)

    rep = sub.add_parser("report", help="Merge Dart & Rust measurements and render Markdown report")
    rep.add_argument("--head", nargs="+", required=True)
    rep.add_argument("--base", nargs="*", default=[])
    rep.add_argument("--markdown-out", default="")
    rep.add_argument("--comment-out", default="")
    rep.add_argument("--summary-json", default="")
    rep.add_argument("--marker", default="<!-- nativeapi-workspace-size-report -->")
    rep.add_argument("--title", default="Binary Size Report (nativeapi: Dart/Flutter & Rust)")
    rep.add_argument("--head-ref", default="")
    rep.add_argument("--base-ref", default="")
    rep.add_argument("--warn-pct", type=float, default=5.0)
    rep.add_argument("--warn-kb", type=int, default=50)
    rep.add_argument("--fail-on-assertion-error", action="store_true")
    rep.set_defaults(func=cmd_report)

    return parser


def main() -> int:
    parser = build_parser()
    args = parser.parse_args()
    return args.func(args)


if __name__ == "__main__":
    sys.exit(main())
