#!/usr/bin/env python3
"""Sync CrossSwift and DazzUI to NativeAPI origin/main without releasing packages.

Run from any directory with Python 3.11+, Git, Flutter and Cargo.
Use --check for a read-only comparison, or --push to commit and push both
downstream main branches after dependency resolution succeeds.
"""

import argparse
import os
import re
import subprocess
import sys
import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
URL = "https://github.com/libnativeapi/nativeapi.git"
SHA = r"[0-9a-f]{40}"


def git(repo, *args):
    return subprocess.check_output(["git", *args], cwd=repo, text=True).strip()


def remote_main(repo):
    return git(repo, "ls-remote", "--exit-code", "origin", "refs/heads/main").split()[0]


def replace(text, prefix, rev, path):
    result, count = re.subn(f"({prefix}){SHA}", rf"\g<1>{rev}", text, flags=re.M)
    if count != 1:
        raise ValueError(f"{path}: expected one matching pin, found {count}")
    return result


def plan(cross, ui, rev, core):
    files = {}
    for name in ("ci", "size-check", "publish-examples"):
        path = cross / f".github/workflows/{name}.yml"
        files[path] = replace(path.read_text(), r"^  NATIVEAPI_REF: ", rev, path)

    path = cross / "Tools/UIParity/GalleryParity.md"
    text = path.read_text()
    for repo, label, sha in [("nativeapi", "NativeAPI ", rev), ("nativeapi-core", "", core)]:
        link = f"](https://github.com/libnativeapi/{repo}/commit/"
        pattern = re.escape("[" + label) + "[0-9a-f]{8}" + re.escape(link) + SHA
        text, count = re.subn(pattern, f"[{label}{sha[:8]}{link}{sha}", text)
        if count != 1:
            raise ValueError(f"{path}: expected one {repo} link")
    files[path] = text

    for name in ("csharp-ci", "swift-mobile-ci"):
        path = ui / f".github/workflows/{name}.yml"
        files[path] = replace(path.read_text(), r"repository: libnativeapi/nativeapi\s+ref: ", rev, path)

    rust = ui / "packages/rust/dazzui"
    path = rust / "Cargo.toml"
    prefix = re.escape(f'nativeapi = {{ git = "{URL}", rev = "')
    files[path] = replace(path.read_text(), "^" + prefix, rev, path)

    dart = ui / "packages/dart/dazzui"
    apps = [dart, dart / "example"]
    apps += sorted(p.parent for p in (ui / "examples").glob("flutter_*/pubspec_overrides.yaml")
                   if URL in p.read_text())
    for app in apps:
        path = app / "pubspec_overrides.yaml"
        text = path.read_text()
        for package in ("nativeapi", "cnativeapi"):
            prefix = rf"^  {package}:\s+git:\s+url: {re.escape(URL)}\s+ref: "
            text = replace(text, prefix, rev, path)
        files[path] = text
    return files, rust, apps


def stale_locks(rust, apps, rev):
    path = rust / "Cargo.lock"
    packages = tomllib.loads(path.read_text())["package"]
    source = f"git+{URL}?rev={rev}#{rev}"
    names = ("nativeapi", "cnativeapi")
    if any([p.get("source") for p in packages if p["name"] == name] != [source] for name in names):
        yield path
    for app in apps[1:]:  # The library's own pubspec.lock is ignored.
        path = app / "pubspec.lock"
        text = path.read_text()
        for name in names:
            block = re.search(rf"^  {name}:\n(?:    .*\n)+", text, re.M)
            # Pub quotes revisions starting with a digit, but can emit a
            # plain scalar for a revision beginning with a letter.
            fields = {}
            if block:
                for line in block[0].splitlines():
                    key, _, value = line.strip().partition(": ")
                    fields[key] = value.strip("\"'")
            expected = {"path": f"bindings/dart/{name}", "ref": rev,
                        "resolved-ref": rev, "url": URL, "source": "git"}
            if not expected.items() <= fields.items():
                yield path
                break


def resolve(ui, rust, apps):
    for app in apps:
        subprocess.run(["flutter", "pub", "get"], cwd=app, check=True)
        subprocess.run([sys.executable, ui / "packages/dart/prepare_nativeapi.py"], cwd=app, check=True)
    # Cargo fetches the public leanflutter SSH submodules even when only
    # nativeapi is requested. Keep the HTTPS rewrite local to this command.
    env = dict(os.environ, CARGO_NET_GIT_FETCH_WITH_CLI="true")
    n = int(env.get("GIT_CONFIG_COUNT", 0))
    env["GIT_CONFIG_COUNT"] = str(n + 1)
    env[f"GIT_CONFIG_KEY_{n}"] = "url.https://github.com/leanflutter/.insteadOf"
    env[f"GIT_CONFIG_VALUE_{n}"] = "git@github.com:leanflutter/"
    subprocess.run(["cargo", "update", "-p", "nativeapi"], cwd=rust, env=env, check=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--crossswift", type=Path, default=ROOT.parent / "crossswift")
    parser.add_argument("--dazzui", type=Path, default=ROOT.parent.parent / "dazzlabs/dazzui")
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--check", action="store_true", help="exit 1 if any tracked pin is stale")
    mode.add_argument("--push", action="store_true", help="commit and push both main branches")
    args = parser.parse_args()
    repos = (args.crossswift.resolve(), args.dazzui.resolve())
    rev = remote_main(ROOT)
    if git(ROOT, "rev-parse", "HEAD") != rev:
        raise ValueError("Update nativeapi to origin/main first so local Swift and C# use the same revision.")
    core = git(ROOT, "rev-parse", f"{rev}:core")
    print(f"NativeAPI {rev}   core {core}", flush=True)
    files, rust, apps = plan(*repos, rev, core)
    pending = {p: text for p, text in files.items() if p.read_text() != text}
    locks = [rust / "Cargo.lock", *(app / "pubspec.lock" for app in apps[1:])]
    stale = list(stale_locks(rust, apps, rev))
    if not pending and not stale:
        print("CrossSwift and DazzUI are up to date.")
        return 0
    for path in [*pending, *stale]:
        print(f"Update {path}")
    if args.check:
        return 1
    for repo in repos:
        if git(repo, "status", "--porcelain"):
            raise ValueError(f"{repo}: commit or stash local changes before syncing")
        if args.push and (git(repo, "branch", "--show-current") != "main"
                          or git(repo, "rev-parse", "HEAD") != remote_main(repo)):
            raise ValueError(f"{repo}: --push requires an up-to-date main branch")

    original = {p: p.read_bytes() for p in [*pending, *locks]}
    try:
        for path, text in pending.items():
            path.write_text(text)
        if stale or any(repos[1] in p.parents and p.suffix in (".toml", ".yaml") for p in pending):
            resolve(repos[1], rust, apps)
        if list(stale_locks(rust, apps, rev)):
            raise ValueError("Lockfiles did not resolve to the requested NativeAPI revision")
        for repo in repos:
            git(repo, "diff", "--check")
    except BaseException:
        for path, data in original.items():
            path.write_bytes(data)
        raise

    for repo in repos:
        paths = [str(p.relative_to(repo)) for p in original if repo in p.parents]
        if not paths or not git(repo, "diff", "--name-only", "--", *paths):
            continue
        print(repo.name, git(repo, "diff", "--stat", "--", *paths), sep="\n")
        if args.push:
            git(repo, "commit", "--only", "-m", f"Sync NativeAPI to {rev[:8]}", "--", *paths)
            git(repo, "push", "origin", "HEAD:main")
            print(f"{repo.name} pushed {git(repo, 'rev-parse', '--short', 'HEAD')}")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        sys.exit(f"sync-downstream: {error}")
