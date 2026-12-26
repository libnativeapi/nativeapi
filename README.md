<p align="center">
  <a href="https://beyondtranslate.com/?utm_source=github&utm_medium=readme&utm_campaign=nativeapi">
    <img src="https://beyondtranslate.com/banner.png" alt="Beyond Translate — Local-First AI Translator" />
  </a>
</p>
<p align="center">
  Built with <strong>nativeapi</strong> by the maintainers — <a href="https://beyondtranslate.com/?utm_source=github&utm_medium=readme&utm_campaign=nativeapi"><strong>Beyond Translate</strong></a>, a local-first AI translator.
</p>

# nativeapi

Build desktop apps with native windows, menus, shortcuts and system services from Dart/Flutter, Rust, C#, JavaScript/TypeScript, Python, Go or Swift. The bindings share one C++ core.

English | [简体中文](./README-ZH.md) · [Choose a binding](#bindings)

## What can I build?

### Manage windows and displays

| Feature | What you can do | Examples or API |
| --- | --- | --- |
| Window management | Resize and pin windows, customize the title bar or change the window shape. | [Flutter](examples/flutter_window_example) · [GPUI](examples/gpui_shaped_window_example) · [Deno](examples/deno_window_title_bar_example) |
| Multi-window apps | Tear off a tab into a new window or keep a floating toolbar beside your editor. | [Flutter](examples/flutter_detachable_window_example) · [GPUI](examples/gpui_floating_toolbar_example) |
| Displays | Find the primary display, work area and scale factor for window placement. | [C#](examples/csharp_display_example) · [Swift](examples/swift_display_example) |
| Native controls | Build a window with native labels, buttons and text fields. | [Go](examples/go_window_example) · [`View`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/view.h) |
| Custom views | Draw paths and gradients or reuse rows in a long scrolling list. | [`CanvasView`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/canvas_view.h) · [`VirtualList`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/virtual_list.h) |
| Fonts | List installed font families and read the system body font. | [`FontManager`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/font_manager.h) · [`SystemTypography`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/system_typography.h) |
| Accessibility | Check macOS accessibility permissions and read display preferences such as reduced motion. | [Rust](examples/rust_accessibility_example) · [`AccessibilityManager`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/accessibility_manager.h) |

### Integrate with the desktop

| Feature | What you can do | Examples or API |
| --- | --- | --- |
| Tray icons and menus | Add a tray icon with a tooltip, checkboxes, submenus and a Quit action. | [Python](examples/python_tray_icon_example) · [Rust](examples/rust_menu_example) · [Flutter](examples/flutter_tray_icon_example) |
| Shortcuts and keyboard | Register global shortcuts and listen for key presses and releases. | [Rust shortcuts](examples/rust_shortcut_example) · [Key events](examples/rust_keyboard_example) |
| Startup and single instance | Start at login and forward arguments from a second launch to the running app. | [Rust](examples/rust_launch_at_login_example) · [Flutter](examples/flutter_single_instance_example) |
| Links | Open web pages in a browser or receive custom URL schemes through a configured host. | [Rust](examples/rust_url_opener_example) · [`ProtocolHandler`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/protocol_handler.h) |
| Dialogs and notifications | Ask for confirmation, choose files or send a desktop notification. | [Rust](examples/rust_message_dialog_example) · [`FileDialog`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/file_dialog.h) · [`NotificationManager`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/notification_manager.h) |

### Work with files, media and settings

| Feature | What you can do | Examples or API |
| --- | --- | --- |
| Clipboard and drag & drop | Copy rich text and images or drag files between apps. | [Go](examples/go_mygo_clipboard_example) · [Deno](examples/deno_drag_drop_example) |
| Preferences | Save settings between launches and separate them by profile. | [C#](examples/csharp_preferences_example) · [Rust](examples/rust_storage_example) |
| File management | Reveal a file in the system file manager or watch a directory for changes. | [`FileManager`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/file_manager.h) |
| Screen capture | Capture a window or display as PNG or record silent MP4 video on macOS 14+ or Windows 10 version 2004+. | [Flutter demo](examples/flutter_screen_capture_example) |
| Audio capture | Stream system output or audio from a selected app where supported. | [`AudioCapturer`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/audio_capturer.h) |

The API is under active development. These examples track `main` and may use APIs newer than the published packages. Desktop support varies across Linux, macOS and Windows. Android and iOS support a subset of the API.

## Bindings

| Binding | Packages | Status |
| --- | --- | --- |
| [Dart](bindings/dart) / [Flutter](bindings/dart/nativeapi_flutter) | [`cnativeapi`](https://pub.dev/packages/cnativeapi), [`nativeapi`](https://pub.dev/packages/nativeapi), [`nativeapi_flutter`](https://pub.dev/packages/nativeapi_flutter) on pub.dev | published |
| [Rust](bindings/rust) | [`cnativeapi`](https://crates.io/crates/cnativeapi), [`nativeapi`](https://crates.io/crates/nativeapi), [`nativeapi_gpui`](https://crates.io/crates/nativeapi_gpui) on crates.io | published |
| [C#](bindings/csharp) | `CNativeAPI`, `NativeAPI` | not yet on NuGet; build from source |
| [JavaScript / TypeScript](bindings/js) | `nativeapi` (Node-API addon for Node.js, Deno and Bun) | not yet on npm |
| [Python](bindings/python) | `nativeapi` (`ctypes`, Python 3.10+) | prototype, not yet on PyPI |
| [Go](bindings/go) | `github.com/libnativeapi/nativeapi/bindings/go` (cgo, Go 1.22+) | build from source |
| [Swift](bindings/swift) | `NativeAPI` (SwiftPM, Swift 5.9+; macOS 11+, Windows, Linux, WASI, HarmonyOS PC) | build from source |

Each binding's README covers installation and usage.

[Native Shell examples](examples/nsh_shared) demonstrate using nativeapi from NSH
Rust apps: tray icons with native menus, global shortcuts and message dialogs.

## History

This repository was `nativeapi-flutter`, then `nativeapi-workspace`, and is now `nativeapi`; the old names redirect here, and its history, issues and stars carry over. The histories of the former `workspace`, `nativeapi-rust` and `nativeapi-csharp` repositories are merged in, so the Rust and C# bindings keep their full history under `bindings/`. The old `nativeapi-rust` and `nativeapi-csharp` repositories are archived.

## Layout

This repository is the home of every binding: the Dart, Rust, C#, JS, Python, Go and Swift bindings, the code generator, the design specs and the shared tooling live here directly, and the C++ core ([nativeapi-core](https://github.com/libnativeapi/nativeapi-core)) is checked out as a git submodule. A core change and its regenerated bindings (core → codegen → bindings) are made and tracked together.

| Path | Description |
| --- | --- |
| [core](https://github.com/libnativeapi/nativeapi-core) | submodule: the C++ core library (`nativeapi-core`) |
| [bindings/dart](bindings/dart) | Dart binding (packages `cnativeapi`, `nativeapi`, `nativeapi_flutter`) |
| [bindings/rust](bindings/rust) | Rust binding (crates `cnativeapi`, `nativeapi`, `nativeapi_gpui`) |
| [bindings/csharp](bindings/csharp) | C# binding (`CNativeAPI`, `NativeAPI`) |
| [bindings/js](bindings/js) | JavaScript / TypeScript binding (Node-API addon) |
| [bindings/python](bindings/python) | Python binding (`ctypes`) |
| [bindings/go](bindings/go) | Go binding (cgo) |
| [bindings/swift](bindings/swift) | Swift binding (SwiftPM) |
| [examples](examples) | example apps of every binding, prefixed by binding: `dart_*`, `flutter_*`, `rust_*`, `gpui_*`, `nsh_*`, `csharp_*`, `js_*`, `deno_*`, `python_*`, `go_*`, `swift_*` |
| [tools/codegen](tools/codegen) | the C ABI and binding generators |
| [specs](specs) | design rules for the core's public API |

## Getting started

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
```

Already cloned without `--recursive`?

```bash
git submodule update --init --recursive
```

The root `pubspec.yaml` is the pub workspace (and melos) root for the Dart packages and the Flutter examples, and the root `Cargo.toml` is the cargo workspace for the Rust crates and examples, so `flutter pub get` and `cargo build` run from the repository root. The C# solution is `bindings/csharp/NativeAPI.slnx`.

## Code generation

`tools/codegen` generates the C ABI and all language bindings from the C++ headers in `core/`. Run it via the wrapper script:

```bash
./codegen         # full run: C ABI, then all bindings
./codegen check   # verify generated files are up to date (CI mode)
./codegen readme  # copy the shared README sections (tools/readme/) into every README
./codegen sync    # after a core change: regenerate everything, rerun
                  #   bindgen/ffigen, and commit core, then this repo
                  #   (add --push to also push, -m "..." for the core message)
```

See [tools/codegen/README.md](tools/codegen/README.md) for details.

## Common tasks

```bash
make status   # working-tree status of this repo and the core submodule
make sync     # fast-forward core to origin/main
make bump     # stage the updated core pointer for commit
```

Work on the bindings, the tooling and the specs is committed here directly. Work inside `core` is committed and pushed from that subdirectory as if it were a standalone clone; this repository then records the updated pointer once the combination is known to be compatible.

## Issues

Report all bugs and feature requests in [nativeapi issues](https://github.com/libnativeapi/nativeapi/issues). Include the affected package or binding, its version, your operating system, and a minimal reproduction.

## Releases

Each binding is released from a tag of its own: `v<version>` publishes the Dart packages (`cnativeapi`, `nativeapi`, `nativeapi_flutter`) to pub.dev (`dart-release.yml`), and `rust-v<version>` publishes the Rust crates (`cnativeapi`, `nativeapi`, `nativeapi_gpui`) to crates.io (`rust-release.yml`). `python-release.yml` (`python-v<version>`) is prepared for PyPI, while the C#, JS, Python, Go and Swift bindings are not published yet.

## License

MIT
