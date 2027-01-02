//! Generates `core/src/modules.json`: the declarative module dependency
//! manifest shared by CMake (`ModuleFilter.cmake`), Dart (`hook/build.dart`),
//! Swift (`Package.swift`), and Rust (`build.rs`).

use std::collections::{BTreeMap, BTreeSet, VecDeque};
use std::fmt::Write as _;
use std::fs;
use std::path::{Component, Path, PathBuf};

use codegen_shared::GeneratedFile;

const BASE_SOURCES: &[&str] = &[
    "capi/common_c.cpp",
    "capi/string_utils_c.cpp",
    "platform/wasi/wasi_runtime.cpp",
];

const WINUI3_SOURCES: &[&str] = &[
    "platform/windows/menu_winui3_windows.cpp",
    "platform/windows/message_dialog_winui3_windows.cpp",
    "platform/windows/system_colors_winui3_windows.cpp",
    "platform/windows/view_winui3_windows.cpp",
    "platform/windows/window_winui3_windows.cpp",
    "platform/windows/winui3_runtime_windows.cpp",
];

const WINUI3_REPLACED_SOURCES: &[&str] = &["platform/windows/message_dialog_windows.cpp"];

#[derive(Clone, Copy, PartialEq, Eq)]
enum Kind {
    Capi,
    Platform,
    Foundation,
    Common,
}

fn source_stem(rel: &str) -> (String, Kind) {
    let file_name = Path::new(rel)
        .file_name()
        .and_then(|s| s.to_str())
        .unwrap_or(rel);
    let name_we = file_name
        .rsplit_once('.')
        .map(|(stem, _)| stem)
        .unwrap_or(file_name);

    if let Some(rest) = rel.strip_prefix("capi/") {
        if let Some(stem) = rest
            .strip_suffix("_c.cpp")
            .or_else(|| rest.strip_suffix("_c.c"))
        {
            return (stem.to_string(), Kind::Capi);
        }
    }
    if let Some(rest) = rel.strip_prefix("platform/") {
        if let Some((plat, _)) = rest.split_once('/') {
            let suffix = format!("_{plat}");
            if let Some(base) = name_we.strip_suffix(&suffix) {
                let stem = base.strip_suffix("_winui3").unwrap_or(base);
                return (stem.to_string(), Kind::Platform);
            }
            return (name_we.to_string(), Kind::Platform);
        }
    }
    if rel.starts_with("foundation/") {
        return (name_we.to_string(), Kind::Foundation);
    }
    (name_we.to_string(), Kind::Common)
}

const PLATFORMS: &[&str] = &["android", "ios", "linux", "macos", "ohos", "wasi", "windows"];

fn collect_dir(src_root: &Path, dir: &Path, exts: &[&str], out: &mut Vec<String>) {
    let Ok(entries) = fs::read_dir(dir) else {
        return;
    };
    for entry in entries.flatten() {
        let path = entry.path();
        if !path.is_file() {
            continue;
        }
        let ext = path.extension().and_then(|e| e.to_str()).unwrap_or("");
        if !exts.contains(&ext) {
            continue;
        }
        if let Ok(rel) = path.strip_prefix(src_root) {
            out.push(rel.to_string_lossy().replace('\\', "/"));
        }
    }
}

fn collect_platform_sources(src_root: &Path, os: &str) -> Vec<String> {
    let mut out = Vec::new();
    collect_dir(src_root, src_root, &["cpp"], &mut out);
    collect_dir(src_root, &src_root.join("foundation"), &["cpp"], &mut out);
    collect_dir(src_root, &src_root.join("capi"), &["cpp", "c"], &mut out);
    collect_dir(
        src_root,
        &src_root.join("platform").join(os),
        &["cpp", "mm"],
        &mut out,
    );
    out.sort();
    out.dedup();
    out
}

fn normalize_rel(path: &Path) -> Option<String> {
    let mut parts: Vec<String> = Vec::new();
    for comp in path.components() {
        match comp {
            Component::CurDir => {}
            Component::ParentDir => {
                parts.pop()?;
            }
            Component::Normal(s) => parts.push(s.to_string_lossy().into_owned()),
            _ => return None,
        }
    }
    Some(parts.join("/"))
}

fn scan_local_includes(src_root: &Path, rel: &str, cache: &mut BTreeMap<String, Vec<String>>) -> Vec<String> {
    if let Some(hit) = cache.get(rel) {
        return hit.clone();
    }
    let abs = src_root.join(rel);
    let mut result = Vec::new();
    if let Ok(content) = fs::read_to_string(&abs) {
        let rel_dir = Path::new(rel).parent().unwrap_or(Path::new(""));
        for line in content.lines() {
            let trimmed = line.trim_start();
            let Some(rest) = trimmed.strip_prefix('#') else {
                continue;
            };
            let rest = rest.trim_start();
            let Some(rest) = rest.strip_prefix("include") else {
                continue;
            };
            let rest = rest.trim_start();
            let Some(rest) = rest.strip_prefix('"') else {
                continue;
            };
            let Some((inc, _)) = rest.split_once('"') else {
                continue;
            };
            let candidate = rel_dir.join(inc);
            if let Some(norm) = normalize_rel(&candidate) {
                if src_root.join(&norm).is_file() {
                    result.push(norm);
                }
            }
        }
    }
    result.sort();
    result.dedup();
    cache.insert(rel.to_string(), result.clone());
    result
}

fn json_str_array(items: &[&str]) -> String {
    let inner: Vec<String> = items.iter().map(|s| format!("\"{s}\"")).collect();
    format!("[{}]", inner.join(", "))
}

fn bfs(
    src_root: &Path,
    seeds: Vec<String>,
    impls_by_header: &BTreeMap<String, Vec<String>>,
    inc_cache: &mut BTreeMap<String, Vec<String>>,
) -> BTreeSet<String> {
    let mut visited = BTreeSet::new();
    let mut queue = VecDeque::new();
    for seed in seeds {
        if visited.insert(seed.clone()) {
            queue.push_back(seed.clone());
        }
        if let Some(impls) = impls_by_header.get(&seed) {
            for imp in impls {
                if visited.insert(imp.clone()) {
                    queue.push_back(imp.clone());
                }
            }
        }
    }
    while let Some(curr) = queue.pop_front() {
        for inc in scan_local_includes(src_root, &curr, inc_cache) {
            if visited.insert(inc.clone()) {
                queue.push_back(inc.clone());
            }
            if let Some(impls) = impls_by_header.get(&inc) {
                for imp in impls {
                    if visited.insert(imp.clone()) {
                        queue.push_back(imp.clone());
                    }
                }
            }
        }
    }
    visited
}

pub fn generate(src_root: &Path) -> GeneratedFile {
    let mut inc_cache = BTreeMap::new();
    let base_set: BTreeSet<&str> = BASE_SOURCES.iter().copied().collect();
    let base_stems: BTreeSet<String> = BASE_SOURCES
        .iter()
        .map(|s| source_stem(s).0)
        .collect();

    let mut base_modules_by_os: BTreeMap<&str, Vec<String>> = BTreeMap::new();
    let mut closures_by_os: BTreeMap<&str, BTreeMap<String, Vec<String>>> = BTreeMap::new();

    for &os in PLATFORMS {
        let sources = collect_platform_sources(src_root, os);
        let mut impls_by_header: BTreeMap<String, Vec<String>> = BTreeMap::new();
        let mut stems_all: BTreeSet<String> = BTreeSet::new();

        for rel in &sources {
            let (stem, kind) = source_stem(rel);
            if kind != Kind::Foundation && !base_set.contains(rel.as_str()) {
                stems_all.insert(stem.clone());
            }

            let mut matched_headers: Vec<String> = Vec::new();
            if kind == Kind::Capi {
                let cand = format!("capi/{stem}_c.h");
                if src_root.join(&cand).is_file() {
                    matched_headers.push(cand);
                }
            } else {
                for cand in [format!("{stem}.h"), format!("foundation/{stem}.h")] {
                    if src_root.join(&cand).is_file() {
                        matched_headers.push(cand);
                    }
                }
                if kind == Kind::Platform {
                    let p = Path::new(rel);
                    let dir = p
                        .parent()
                        .unwrap_or(Path::new(""))
                        .to_string_lossy()
                        .replace('\\', "/");
                    let name_we = p.file_stem().and_then(|s| s.to_str()).unwrap_or("");
                    let cand = format!("{dir}/{name_we}.h");
                    if src_root.join(&cand).is_file() {
                        matched_headers.push(cand);
                    }
                }
            }

            if matched_headers.is_empty() {
                let direct = scan_local_includes(src_root, rel, &mut inc_cache);
                let mut seam_headers = Vec::new();
                let mut fallback = None;
                for inc in direct {
                    if inc.starts_with("foundation/") || inc.starts_with("capi/") {
                        continue;
                    }
                    if fallback.is_none() {
                        fallback = Some(inc.clone());
                    }
                    if inc.ends_with("_backend.h")
                        || inc.ends_with("_dispatch.h")
                        || inc.ends_with("_impl.h")
                        || inc.starts_with("platform/")
                    {
                        seam_headers.push(inc);
                    }
                }
                if !seam_headers.is_empty() {
                    matched_headers = seam_headers;
                } else if let Some(fb) = fallback {
                    matched_headers.push(fb);
                }
            }

            for hdr in matched_headers {
                impls_by_header.entry(hdr).or_default().push(rel.clone());
            }
        }

        // Base platform modules reachable from foundation/* + base_sources on this OS.
        let base_seeds: Vec<String> = sources
            .iter()
            .filter(|rel| {
                source_stem(rel).1 == Kind::Foundation || base_set.contains(rel.as_str())
            })
            .cloned()
            .collect();
        let base_visited = bfs(src_root, base_seeds, &impls_by_header, &mut inc_cache);
        let mut os_base_modules: BTreeSet<String> = BTreeSet::new();
        for rel in &sources {
            if !base_visited.contains(rel) || base_set.contains(rel.as_str()) {
                continue;
            }
            let (stem, kind) = source_stem(rel);
            if kind == Kind::Platform {
                os_base_modules.insert(stem);
            }
        }

        let mut os_closures: BTreeMap<String, Vec<String>> = BTreeMap::new();
        for module in &stems_all {
            if os_base_modules.contains(module) {
                continue;
            }
            let mut seeds = Vec::new();
            for cand in [
                format!("{module}.h"),
                format!("foundation/{module}.h"),
                format!("capi/{module}_c.h"),
            ] {
                if src_root.join(&cand).is_file() {
                    seeds.push(cand);
                }
            }
            for rel in &sources {
                if source_stem(rel).0 == *module {
                    seeds.push(rel.clone());
                }
            }
            let visited = bfs(src_root, seeds, &impls_by_header, &mut inc_cache);
            let mut dep_stems: BTreeSet<String> = BTreeSet::new();
            for rel in &sources {
                if !visited.contains(rel) {
                    continue;
                }
                let (stem, kind) = source_stem(rel);
                if kind == Kind::Foundation
                    || base_set.contains(rel.as_str())
                    || base_stems.contains(&stem)
                    || os_base_modules.contains(&stem)
                    || stem == *module
                {
                    continue;
                }
                dep_stems.insert(stem);
            }
            if !dep_stems.is_empty() {
                os_closures.insert(module.clone(), dep_stems.into_iter().collect());
            }
        }

        base_modules_by_os.insert(os, os_base_modules.into_iter().collect());
        closures_by_os.insert(os, os_closures);
    }

    let mut out = String::new();
    out.push_str("{\n");
    out.push_str("  \"$comment\": \"AUTO-GENERATED. DO NOT EDIT.\",\n");
    writeln!(out, "  \"base_sources\": {},", json_str_array(BASE_SOURCES)).unwrap();
    writeln!(out, "  \"winui3_sources\": {},", json_str_array(WINUI3_SOURCES)).unwrap();
    writeln!(
        out,
        "  \"winui3_replaced_sources\": {},",
        json_str_array(WINUI3_REPLACED_SOURCES)
    )
    .unwrap();
    out.push_str("  \"platform_links\": {\n");
    out.push_str("    \"android\": {\"libs\": [\"log\", \"android\"]},\n");
    out.push_str("    \"ios\": {\"frameworks\": [\"UIKit\", \"Foundation\", \"CoreGraphics\", \"Security\", \"LocalAuthentication\", \"UserNotifications\", \"StoreKit\", \"Network\", \"CoreTelephony\", \"Contacts\", \"ContactsUI\", \"AuthenticationServices\", \"CoreMedia\", \"AVFoundation\", \"AudioToolbox\", \"CoreAudio\", \"MediaPlayer\", \"ImageIO\", \"CoreImage\", \"Vision\", \"CoreBluetooth\", \"BackgroundTasks\"], \"weak_frameworks\": [\"CoreHaptics\", \"CoreNFC\", \"CoreMotion\", \"UniformTypeIdentifiers\", \"PhotosUI\", \"Speech\"]},\n");
    out.push_str("    \"linux\": {\"libs\": [\"pthread\", \"dl\", \"m\"]},\n");
    out.push_str("    \"macos\": {\n");
    out.push_str("      \"frameworks\": [\"Cocoa\", \"CoreServices\", \"Security\", \"StoreKit\", \"LocalAuthentication\", \"Contacts\", \"ContactsUI\", \"QuartzCore\", \"Carbon\", \"IOKit\", \"CoreGraphics\", \"ApplicationServices\", \"AVFoundation\", \"CoreMedia\", \"CoreVideo\", \"VideoToolbox\", \"CoreImage\", \"Vision\", \"MediaPlayer\", \"ImageIO\", \"AudioToolbox\", \"CoreAudio\", \"CoreBluetooth\"],\n");
    out.push_str("      \"weak_frameworks\": [\"ServiceManagement\", \"ScreenCaptureKit\", \"UniformTypeIdentifiers\", \"Network\", \"AuthenticationServices\"]\n");
    out.push_str("    },\n");
    out.push_str("    \"windows\": {\"libs\": [\"user32\", \"shell32\", \"ole32\", \"oleaut32\", \"uuid\", \"comctl32\", \"dwmapi\", \"gdi32\", \"gdiplus\", \"crypt32\", \"advapi32\", \"version\", \"psapi\", \"shlwapi\", \"ws2_32\", \"d3d11\", \"dxgi\", \"windowsapp\", \"runtimeobject\", \"mfplat\", \"mfreadwrite\", \"mfuuid\", \"windowscodecs\"]}\n");
    out.push_str("  },\n");
    out.push_str("  \"base_modules\": {\n");
    for (idx, (os, mods)) in base_modules_by_os.iter().enumerate() {
        let refs: Vec<&str> = mods.iter().map(String::as_str).collect();
        let comma = if idx + 1 < base_modules_by_os.len() { "," } else { "" };
        writeln!(out, "    \"{os}\": {}{comma}", json_str_array(&refs)).unwrap();
    }
    out.push_str("  },\n");
    out.push_str("  \"module_closures\": {\n");
    for (os_idx, (os, closures)) in closures_by_os.iter().enumerate() {
        let os_comma = if os_idx + 1 < closures_by_os.len() { "," } else { "" };
        if closures.is_empty() {
            writeln!(out, "    \"{os}\": {{}}{os_comma}").unwrap();
            continue;
        }
        writeln!(out, "    \"{os}\": {{").unwrap();
        for (idx, (module, deps)) in closures.iter().enumerate() {
            let refs: Vec<&str> = deps.iter().map(String::as_str).collect();
            let comma = if idx + 1 < closures.len() { "," } else { "" };
            writeln!(out, "      \"{module}\": {}{comma}", json_str_array(&refs)).unwrap();
        }
        writeln!(out, "    }}{os_comma}").unwrap();
    }
    out.push_str("  }\n");
    out.push_str("}\n");

    GeneratedFile {
        path: PathBuf::from(src_root).join("modules.json"),
        contents: out,
    }
}
