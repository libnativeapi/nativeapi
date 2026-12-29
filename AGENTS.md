# libnativeapi workspace

This is the workspace repo (`libnativeapi/nativeapi`, formerly `nativeapi-flutter` and `nativeapi-workspace`) for the [libnativeapi](https://github.com/libnativeapi) project family. Every binding (`bindings/dart/`, `bindings/rust/`, `bindings/csharp/`, `bindings/js/`, `bindings/python/`, `bindings/go/`, `bindings/swift/`), the code generator (`tools/codegen/`), the `./codegen` script, the specs and the shared tooling live directly in this repo (the Rust and C# histories were merged in from `nativeapi-rust` and `nativeapi-csharp`); only `core/` and the leanflutter packages under `bindings/dart/` (`tray_manager/`, `screen_retriever/`, `window_manager/`, `hotkey_manager/`, `protocol_handler/`, `launch_at_startup/`, `local_notifier/`) are git submodules of independent repositories. Work inside a submodule is committed and pushed from that subdirectory; everything else is committed here.

## Layout

```
core/               # submodule: nativeapi-core — the C++ core library
bindings/
├── dart/           # the Dart binding: nativeapi/, cnativeapi/, nativeapi_flutter/; tray_manager/, screen_retriever/, window_manager/, hotkey_manager/, protocol_handler/, launch_at_startup/, local_notifier/ (submodules of the leanflutter repos of the same names)
├── rust/           # the Rust binding: crates/{nativeapi,cnativeapi}
├── csharp/         # the C# binding: src/, tests/, NativeAPI.slnx
├── js/             # the JS/TS binding: a Node-API addon (src/) + TypeScript (lib/)
├── python/         # the Python binding: ctypes package (nativeapi/) + native shim (src/)
├── go/             # the Go binding: generated cgo API + native shared library
└── swift/          # the Swift binding: SwiftPM package over the core submodule
examples/           # every binding's example apps, prefixed dart_*, flutter_*, rust_*, csharp_*, js_*, python_*, go_*, swift_*
prototype/          # interface prototypes for the examples (Storybook + DazzUI, pnpm), see prototype/docs/architecture.md
pubspec.yaml        # pub workspace + melos root: Dart packages and Flutter examples
Cargo.toml          # cargo workspace root: Rust crates and examples
tools/codegen/      # in-repo Rust workspace: the code generator
website/            # the project website (TanStack Start on Cloudflare Workers): landing page, docs, API reference
tools/gui/          # GUI tests and demo scenarios for the examples (built on the skills)
codegen             # Python entry point orchestrating the generators
.agents/skills/     # agent skills: core API changes, GUI testing, demo recording (see below)
.claude/skills      # symlink → ../.agents/skills, so Claude Code discovers the same skills
```

## Architecture

- `core` — the C++ core library (repo: `nativeapi-core`). The source of truth for the native API surface (windows, tray icons, menus, displays, keyboard, dialogs, storage, etc.) with per-platform implementations (macOS/Windows/Linux).
- `tools/codegen` — three crates: `shared` (libclang parser, IR, naming), `capi` (C ABI + umbrella header), `bindings` (Rust/Dart/C#/JS/Python/Go/Swift generators, consuming the IR JSON emitted by `capi`). Only `capi` depends on libclang. See tools/codegen/README.md.
- `bindings/*` — language bindings wrapping the core library. All live in this repo and build against the `core/` submodule directly (Rust `build.rs`, the Dart `cnativeapi` package's build hook, the C# native CMake, the JS, Python and Go bindings' `CMakeLists.txt`, and the Swift package's SwiftPM target that compiles core). Only a published package carries its own copy of core, in `cxx_impl/`, which the release workflows vendor and never commit. The Rust binding layers `nativeapi` (safe API) over `cnativeapi` (FFI). The Python binding has no compiled extension: generated `ctypes` code (`nativeapi/_capi.py` plus one module per header) calls a shared library built from core and a small event loop shim, which `Application.run_async()` pumps from asyncio.

## Design specs

`specs/` holds the settled design rules for `core/` — layering, the identity/value object
model, the public API style, the platform seam, the event system, managers, and the C ABI.
Start at [specs/README.md](specs/README.md); read the relevant spec before adding or
reshaping public API in `core/src/`.

Any diff that touches a public header in `core/src/` must pass the checklist at the end of
[specs/api-style.md](specs/api-style.md) — naming vocabulary, parameter and return types,
failure reporting, platform-availability notes, and the codegen constraints. When existing
headers disagree with each other, follow the spec, not the nearest neighbour: it records
which side of each split is the rule and which is legacy.

There is no separate issue list: each spec carries the open questions and known legacy
gaps of its own area inline (an "未决" section, or a "存量缺口" note next to the rule it
breaks). When one is resolved, edit the spec text itself.

## Code generation

Always drive the generators through `./codegen` at the workspace root:

- `./codegen` — full run: C ABI, then all bindings
- `./codegen capi` / `./codegen bindings [--lang rust,dart,csharp,js,python,go,swift]`
- `./codegen check` — read-only verification, non-zero exit when stale (CI mode)
- `./codegen readme` — copy the shared README sections (`tools/readme/*.md`, e.g. Contributing) into core and every binding; `check` flags drift, `sync` runs it. Edit the snippet, never the copies.
- `./codegen sync [-m "msg"] [--push]` — full downstream propagation, see below

Every bindings run also writes the API reference the website renders, `website/content/api/` (one JSON file per header: the doc comments parsed from the headers plus every binding's signature for each symbol). Each generator's `reference()` builds those signatures with the same helpers that render the binding, keyed by `tools/codegen/shared/src/symbols.rs`, so the reference cannot drift from the generated code; `./codegen check` verifies it and `./codegen sync` commits it. Doc text comes only from the doxygen comments in `core/src/` — document a symbol there, not in the website.

Generated files start with `// AUTO-GENERATED. DO NOT EDIT.` (`#` in Python; a `"$comment"` key in JSON) — change the C++ headers in `core/src/` and regenerate instead of editing outputs. Files without that banner are hand-written and never overwritten. The header list (`API_HEADERS`) lives in `tools/codegen/shared/src/lib.rs`.

Go builds require Go 1.22+, cgo and CMake 3.24+; build the shared library with
`cmake -S bindings/go -B bindings/go/build && cmake --build bindings/go/build --config Release`.
Go examples are standalone modules with a local `replace` pointing to `../../bindings/go`.
The Go generator uses `gofmt` before writing and checking its output. Public Go getters
omit `Get`, `ToString` becomes `String`, constructor names omit shared overload
parameters, and fallible operations return `error` while predicates keep `bool`.
Native singletons are exported values with methods (`DisplayManager.All()`,
`Application.Run()`), backed by private stateless types.
Object getters retain nil-for-absence semantics; native failures without detailed
causes wrap `ErrOperationFailed`. Examples intentionally use dot imports as requested.
Swift builds require Swift 5.9+ (Xcode 15+) on macOS 11+; the Swift package compiles
the `core/` submodule directly, so it needs no CMake build or separate native library.
The Swift generator mirrors `core/src/` into `Sources/NativeAPI/` (with camel-cased
directories) and writes `Support.swift`; it has no formatter step.

## Changing the core API

### Pull request policy (core vs. main repo)

- **Submit core changes only to `libnativeapi/nativeapi-core`.** Maintainers run `./codegen` and sync generated outputs into this repository (`libnativeapi/nativeapi`) after the `core` PR is merged.
- **Do NOT open a PR against `libnativeapi/nativeapi`** if the only workspace changes are bumping the `core` submodule pointer, regenerating `AUTO-GENERATED` files under `bindings/` or `website/content/api/`, or adding routine module registration entries (`API_HEADERS` / `modules.rs`) for a new core header.
- **Only open a PR against `libnativeapi/nativeapi`** when modifying **hand-written (non-generated) code** in `bindings/` (e.g., build hooks, `Package.swift`, `build.rs`, `nativeapi_flutter` widgets, hand-written tests), generator logic in `tools/codegen/`, `specs/`, `examples/`, or `website/` source.

### Maintainer sync flow

A core change ripples to every binding. After merging or editing headers in `core`, maintainers run:

```bash
./codegen sync -m "<core commit message>"
```

It regenerates everything, reruns `bindgen` (Rust raw FFI) and `ffigen` (Dart raw FFI), then commits core and this repo (`Sync with core <sha>`: the core pointer plus everything regenerated under `bindings/`). Add `--push` to publish in dangling-safe order (core → workspace).

Manual follow-ups sync cannot do (details in tools/codegen/README.md):

- New handle types need an `IdTypeTag<T>` entry in `core/src/foundation/id_allocator.h` (append only; a miss is a compile error, not silent).
- Hand-written files in the bindings (exports, re-exports, changelogs, examples) are never touched by the generators. Rust's `pub mod` list is generated (`modules.rs`), and so is Dart's (`nativeapi/lib/src/generated.dart`) and Python's (`nativeapi/__init__.py`); `nativeapi_flutter`'s exports are not.

The `core-api-change` skill walks the whole flow, including what to check before `sync` commits.

## Agent skills

`.agents/skills/` holds skills (a `SKILL.md` plus scripts each) for verifying windowing
work on a real desktop. Read the relevant `SKILL.md` before doing any of this by hand:

| Skill | Use it to |
| --- | --- |
| `core-api-change` | carry a public API change from `core/src/*.h` through codegen, every binding and the commits in core and this repo — including the pre-flight before `./codegen sync` |
| `dazzbuild` | sync code (`dazzbuild host sync`), build/test/verify on remote machines (`dazzbuild host exec <host> --sync`), and run cross-platform UI/Golden tests (`dazzbuild -H <host> test ...`) |
| `flutter-ui-probe` | find where texts/widgets are in a running debug Flutter app (VM service) |
| `gui-test` | end-to-end test an app: launch, drive with guarded synthetic mouse input (read its safety rules first), assert on real window geometry and state |
| `record-demo` | record a scripted demo of an app and cut it into an X-ready MP4 |

Skills hold only generic harnesses, recorders, and templates. The GUI tests and demo
scenarios for *this project's* examples live in [tools/gui/](tools/gui/README.md).

## Remote verification (DazzBuild)

Always use `dazzbuild` for remote syncing, builds, tests, and cross-platform verification — never fall back to ad-hoc `scp` or raw `ssh` against remote checkouts:

- Sync code incrementally without dirtying remote git checkouts: `dazzbuild host sync <host> --json` or `dazzbuild host exec <host> --sync -T --timeout <sec> --json -- <cmd>` (per-host `remote_dir` overrides live in the gitignored `.dazzbuild/hosts.local.yaml`). Because `core/` is a git submodule and root `host sync` skips nested git repos, also sync `core/` via `dazzbuild host sync <host> --dir core --json` (or `dazzbuild host exec <host> --sync --dir core ...`, configured in `core/.dazzbuild/hosts.local.yaml`) whenever `core/` changes.
- Run cross-platform integration / UI / Golden suites via `dazzbuild -H <host> test targets|doctor|run --json`.
- For Windows remote desktop tests that require Session 1 (e.g., `Shell_TrayWnd` / WinEvents), check `dazzbuild -H <host> test doctor --json` first; when the remote daemon is running in Session 0 over SSH, run the test command through `dazzbuild host exec <host> --sync` using an interactive Scheduled Task bridge against the synced directory.

## Conventions

- `core` tracks `branch = main`. Use `make sync` to fast-forward it; `make status` to see dirty state everywhere; `make bump` to stage its pointer.
- The leanflutter packages built on nativeapi (`tray_manager`, `window_manager`, `launch_at_startup`, …) live in their own repos under github.com/leanflutter and depend on the published `nativeapi`. Some ride along as submodules under `bindings/dart/<package>` (tracking `main`): `tray_manager`, `screen_retriever`, `window_manager`, `hotkey_manager`, `protocol_handler`, `launch_at_startup` and `local_notifier` so far. They are not members of the root pub workspace, melos ignores them (add the path to `ignore` in the root `pubspec.yaml`), and CI does not check them out. To try one against local changes, point a `dependency_overrides` entry in that package at `bindings/dart/nativeapi_flutter` (and `nativeapi`, `cnativeapi`) and never commit the override.
- Commit workspace submodule pointer updates only when the combination is compatible (a known-good snapshot).
- The `hotkey_manager`, `local_notifier` and `protocol_handler` submodules are single packages: the package sits at the submodule root and the app in `example/`. For local verification, put nativeapi/cnativeapi overrides in both the root and `example/`; do not commit them. `protocol_handler` also carries a thin native plugin (Android/iOS/macOS/Windows) that hands URLs arriving before Dart runs to core through the host contract in [specs/protocol-handler.md](specs/protocol-handler.md); change both sides together.
- Examples live in `examples/<binding>_<name>_example` (`dart_` for plain Dart programs, `flutter_`, `rust_`, `csharp_`, `js_`, `python_`, `go_`, `swift_`), not inside the bindings; a new Dart, Flutter or Rust example must also be listed in the root `pubspec.yaml` / `Cargo.toml`, a C# one in `bindings/csharp/NativeAPI.slnx`, a JS one in the root `package.json`. A Python example is a standalone uv project whose `pyproject.toml` points `nativeapi` at `../../bindings/python` (`uv run main.py` builds the wheel). A Go example is a standalone module whose `go.mod` replaces `github.com/libnativeapi/nativeapi/bindings/go` with `../../bindings/go`. A Swift example is a standalone SwiftPM package whose `Package.swift` declares a path dependency on `../../bindings/swift`. Only the pub.dev package examples (`bindings/dart/*/example`) stay inside their package.
- CI is one workflow per binding (`dart-ci.yml`, `rust-ci.yml`, `csharp-ci.yml`, `js-ci.yml`, `python-ci.yml`, `go-ci.yml`, `swift-ci.yml`), each running only for changes under its `bindings/<lang>/` and its examples (`examples/dart_*` and `examples/flutter_*` for Dart, `examples/rust_*`, `examples/csharp_*`, `examples/js_*`, `examples/python_*`, `examples/go_*`, `examples/swift_*`). Release tags are per binding: `v*` publishes the Dart packages (`dart-release.yml`), `rust-v*` publishes the crates (`rust-release.yml`), `python-v*` publishes the Python package to PyPI (`python-release.yml`: an sdist carrying core in `cxx_impl/`, and wheels built from it with cibuildwheel; the tag must equal `python-v` + the version in `bindings/python/pyproject.toml`); never push a bare `v*` tag for anything but the Dart packages. Nothing has been published to PyPI yet: the first release needs `nativeapi` set up on PyPI with this workflow and the `pypi` environment as a trusted publisher.
- A release of any package bumps only the last version number (0.5.0 → 0.5.1), unless the user asks for a minor or major bump. Breaking changes do not pick the number: mark them in the CHANGELOG instead.
- The Dart packages `cnativeapi`, `nativeapi` and `nativeapi_flutter` share one version: a release bumps all three pubspecs and CHANGELOGs, because pub.dev's automated publishing matches the tag `v<version>` against each package's own version. `cnativeapi` and `nativeapi` are plain Dart (no Flutter dependency; a build hook compiles core); `nativeapi_flutter` is the Flutter-facing package, holding the widgets, the `dart:ui` conversions and `windowing.dart`, and re-exporting `nativeapi` minus the names that clash with Flutter's.
- Never commit in a submodule while on a detached HEAD — check out `main` first (`./codegen sync` enforces this).
- Do not add Co-Authored-By trailers to commits.
