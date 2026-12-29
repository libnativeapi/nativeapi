# nativeapi for Rust

Control windows, build tray menus and register global shortcuts from Rust on macOS, Windows and Linux.

English | [简体中文](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/README-ZH.md) · [Installation](#installation) · [API reference](https://docs.rs/nativeapi/latest/nativeapi/) · [Changelog](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/CHANGELOG.md)

Use [`nativeapi`](https://crates.io/crates/nativeapi) for the safe Rust API. Choose [`cnativeapi`](https://crates.io/crates/cnativeapi) for raw FFI or [`nativeapi_gpui`](https://crates.io/crates/nativeapi_gpui) to integrate with GPUI.

## Manage windows and displays

| Feature | What you can do |
| --- | --- |
| Windows | [Create and resize windows](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_window_example), handle focus and close events and [run the event loop](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_application_example). |
| Multiple windows | On macOS and Windows, attach a [GPUI toolbar](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_floating_toolbar_example) or [move tabs](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_browser_tabs_example) between windows. |
| Displays | Find the [primary display](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_display_example), cursor position, work area and scale factor. |
| Native views | Arrange controls, [edit multiline text](https://docs.rs/nativeapi/latest/nativeapi/view/struct.TextView.html), [draw paths](https://docs.rs/nativeapi/latest/nativeapi/canvas_view/struct.CanvasView.html) and [reuse list rows](https://docs.rs/nativeapi/latest/nativeapi/virtual_list/struct.VirtualList.html). |
| Fonts and accessibility | List [font families](https://docs.rs/nativeapi/latest/nativeapi/font_manager/struct.FontManager.html), read [system typography](https://docs.rs/nativeapi/latest/nativeapi/system_typography/struct.SystemTypography.html) and check [accessibility permissions](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_accessibility_example). |

## Integrate with the desktop

| Feature | What you can do |
| --- | --- |
| Tray icons and menus | Update a [tray icon](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_tray_icon_example), attach a [menu](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_menu_example) and handle clicks. |
| Keyboard | Register [global hotkeys](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_shortcut_example) or listen for [key presses and releases](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_keyboard_example). |
| App startup | [Start at login](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_launch_at_login_example) or forward arguments to a [running instance](https://docs.rs/nativeapi/latest/nativeapi/application/struct.Application.html). |
| Dialogs and notifications | [Ask for confirmation](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_message_dialog_example), [pick files](https://docs.rs/nativeapi/latest/nativeapi/file_dialog/struct.FileDialog.html) or send [notifications with actions](https://docs.rs/nativeapi/latest/nativeapi/notification_manager/struct.NotificationManager.html). |
| Links | [Open URLs](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_url_opener_example) in another app or receive [custom URL schemes](https://docs.rs/nativeapi/latest/nativeapi/protocol_handler/struct.ProtocolHandler.html) with host setup. |

## Work with files, media and settings

| Feature | What you can do |
| --- | --- |
| Clipboard and drag & drop | Exchange text, images and paths via the [clipboard](https://docs.rs/nativeapi/latest/nativeapi/clipboard/struct.Clipboard.html), [drag sources](https://docs.rs/nativeapi/latest/nativeapi/drag_source/struct.DragSource.html) and [drop targets](https://docs.rs/nativeapi/latest/nativeapi/drop_target/struct.DropTarget.html). |
| Files and preferences | [Watch directories or reveal files](https://docs.rs/nativeapi/latest/nativeapi/file_manager/struct.FileManager.html) and [save settings](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_storage_example) by profile. |
| Screen capture | [Capture a window or display](https://docs.rs/nativeapi/latest/nativeapi/screen_capturer/struct.ScreenCapturer.html) or [record silent MP4s](https://docs.rs/nativeapi/latest/nativeapi/screen_recorder/struct.ScreenRecorder.html) on macOS 14+ or Windows 10 version 2004+. |
| Audio capture | [Capture system audio](https://docs.rs/nativeapi/latest/nativeapi/audio_capturer/struct.AudioCapturer.html) or a single app’s output where supported. |

Check support at runtime, for example with `TrayManager::is_supported()` or `SecureStorage::is_available()`. Keyboard monitoring may require accessibility permission on macOS.

## Installation

```bash
cargo add nativeapi@0.6.4
```

The build script compiles the bundled C++ core. Install CMake and a C++17 compiler. On Debian or Ubuntu, install the GTK 4 and X11 development headers.

```bash
sudo apt install libgtk-4-dev libx11-dev libxi-dev
```

For GTK 3, install `libgtk-3-dev` and enable the `gtk3` Cargo feature or set `NATIVEAPI_LINUX_BACKEND=GTK3`.

## List connected displays

Save this as `src/main.rs` and run `cargo run` in a desktop session.

```rust
use nativeapi::DisplayManager;

fn main() {
    for display in DisplayManager::get_all() {
        let name = display.name().unwrap_or_else(|| "(unnamed)".into());
        let size = display.size();
        let scale = display.scale_factor();
        println!("{name}: {} × {} @{scale}x", size.width, size.height);
    }
}
```

## Secure storage on macOS

`SecureStorage` uses only the [Data Protection Keychain](https://developer.apple.com/documentation/technotes/tn3137-on-mac-keychains).
It never searches or migrates login keychain entries, and does not enable iCloud sync.
Plan for users to sign in again after upgrading.

Run in a user session. Sign and provision the host executable with its
`com.apple.application-identifier` entitlement. Use distinct app identifiers for
development and production. Each host reads and writes its own private access
group, even when both use the same scope and key. An unprovisioned test runner
can report `AccessDenied` even when the OS supports secure storage.

Interaction is allowed by default. Disable it on the instance used by background
tasks before starting work. Accessibility controls when an item can be decrypted.

```rust
use nativeapi::{SecureStorage, SecureStorageAccessibility};

if let Some(store) = SecureStorage::with_scope("example.credentials") {
    store.set_interaction_allowed(false);
    store.set_accessibility(SecureStorageAccessibility::WhenUnlockedThisDeviceOnly);
    let result = store.read("provider.fixture");
    // Check result.status before using result.value.
}
```

Only `NotFound` indicates a missing key. A locked keychain or a required prompt
can produce `AccessDenied` during silent access. If the system cannot enforce
silent access, reads fail with `Unsupported`. Writes return false on failure.
Use a separate interactive instance for user-initiated operations.

## Raw FFI and build options

Use `cargo add cnativeapi@0.6.4` if you call the C ABI directly. For example, the safe Rust method `TrayManager::is_supported()` wraps [`native_tray_manager_is_supported`](https://docs.rs/cnativeapi/latest/cnativeapi/fn.native_tray_manager_is_supported.html). The safe API manages handle lifetimes for you.

Set `NATIVEAPI_INCLUDE_MODULES` or `NATIVEAPI_EXCLUDE_MODULES` to a comma-separated list of module names. Excluded modules have no C symbols, so remove calls to them from the build.

```bash
NATIVEAPI_EXCLUDE_MODULES="accessibility_manager,keyboard_monitor" cargo build
```

## Run the examples

Clone the repository with its core submodule. The Rust examples share the root Cargo workspace.

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
cd nativeapi
cargo run -p display_example
cargo run -p application_example
```

[GPUI](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/nativeapi_gpui/README.md) and [Native Shell](https://github.com/libnativeapi/nativeapi/tree/main/examples/nsh_shared) examples have separate workspaces. Run either command from the repository root.

```bash
cargo run --manifest-path examples/gpui_tray_icon_example/Cargo.toml
cargo run --manifest-path examples/nsh_tray_icon_example/Cargo.toml
```

## Contributing

Development happens in [nativeapi](https://github.com/libnativeapi/nativeapi), which holds every binding and the code generator and checks out the core library as a submodule:

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
```

Files marked `AUTO-GENERATED. DO NOT EDIT.` are generated from the C++ headers in [nativeapi-core](https://github.com/libnativeapi/nativeapi-core). To change the C++ API or platform implementations, open a pull request **only** in [nativeapi-core](https://github.com/libnativeapi/nativeapi-core) — maintainers will regenerate and sync the main repository after merge. Do **not** open pull requests in `libnativeapi/nativeapi` that only bump the `core` submodule pointer or update generated binding/reference files; only open a PR in the main repo if you modified hand-written (non-generated) code under `bindings/`, `tools/codegen/`, `specs/`, `examples/`, or `website/`.

Report all bugs and feature requests in [nativeapi issues](https://github.com/libnativeapi/nativeapi/issues). Include the affected package or binding, its version, your operating system, and a minimal reproduction.

## License

MIT
