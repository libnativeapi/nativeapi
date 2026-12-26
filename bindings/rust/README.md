# nativeapi for Rust

Control windows, build tray menus and register global shortcuts from Rust on macOS, Windows and Linux.

English | [简体中文](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/README-ZH.md) · [Installation](#installation) · [API reference](https://docs.rs/nativeapi/latest/nativeapi/) · [Changelog](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/CHANGELOG.md)

Use [`nativeapi`](https://crates.io/crates/nativeapi) for the safe Rust API. Choose [`cnativeapi`](https://crates.io/crates/cnativeapi) for raw FFI or [`nativeapi_gpui`](https://crates.io/crates/nativeapi_gpui) to integrate with GPUI.

## Manage windows and displays

| Feature | What you can do | Example or API |
| --- | --- | --- |
| Windows | Create a window, adjust its size and title bar, and listen for focus and close events. | [Window controls](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_window_example) · [Event loop](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_application_example) |
| Multiple windows | On macOS and Windows, attach a GPUI toolbar or move tabs between GPUI windows. | [GPUI toolbar](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_floating_toolbar_example) · [Tabs](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_browser_tabs_example) |
| Displays | Find the primary display, cursor position, work area and scale factor. | [Displays](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_display_example) |
| Native views | Arrange controls, edit multiline text, draw paths and recycle list rows. | [`TextView`](https://docs.rs/nativeapi/latest/nativeapi/view/struct.TextView.html) · [`CanvasView`](https://docs.rs/nativeapi/latest/nativeapi/canvas_view/struct.CanvasView.html) · [`VirtualList`](https://docs.rs/nativeapi/latest/nativeapi/virtual_list/struct.VirtualList.html) |
| Fonts and accessibility | List font families, read system typography and check accessibility permissions. | [`FontManager`](https://docs.rs/nativeapi/latest/nativeapi/font_manager/struct.FontManager.html) · [`SystemTypography`](https://docs.rs/nativeapi/latest/nativeapi/system_typography/struct.SystemTypography.html) · [Permissions](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_accessibility_example) |

## Integrate with the desktop

| Feature | What you can do | Example or API |
| --- | --- | --- |
| Tray icons and menus | Update a status icon, attach a menu and handle clicks. | [Tray icon](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_tray_icon_example) · [Menu](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_menu_example) |
| Keyboard | Register global hotkeys and listen for key presses and releases. | [Shortcuts](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_shortcut_example) · [Key events](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_keyboard_example) |
| App startup | Start at login or forward arguments to an existing instance. | [Login](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_launch_at_login_example) · [`Application`](https://docs.rs/nativeapi/latest/nativeapi/application/struct.Application.html) |
| Dialogs and notifications | Ask for confirmation, pick files or send a notification with actions. | [Messages](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_message_dialog_example) · [`FileDialog`](https://docs.rs/nativeapi/latest/nativeapi/file_dialog/struct.FileDialog.html) · [`NotificationManager`](https://docs.rs/nativeapi/latest/nativeapi/notification_manager/struct.NotificationManager.html) |
| Links | Open URLs in another app or receive custom URL schemes through a configured host. | [Open a URL](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_url_opener_example) · [`ProtocolHandler`](https://docs.rs/nativeapi/latest/nativeapi/protocol_handler/struct.ProtocolHandler.html) |

## Work with files, media and settings

| Feature | What you can do | Example or API |
| --- | --- | --- |
| Clipboard and drag & drop | Exchange text, images and file paths with other apps. | [`Clipboard`](https://docs.rs/nativeapi/latest/nativeapi/clipboard/struct.Clipboard.html) · [`DragSource`](https://docs.rs/nativeapi/latest/nativeapi/drag_source/struct.DragSource.html) · [`DropTarget`](https://docs.rs/nativeapi/latest/nativeapi/drop_target/struct.DropTarget.html) |
| Files and preferences | Watch directories, reveal local files and save settings by profile. | [`FileManager`](https://docs.rs/nativeapi/latest/nativeapi/file_manager/struct.FileManager.html) · [Storage](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_storage_example) |
| Screen capture | Capture a window or display and record silent MP4 video on macOS 14+ or Windows 10 version 2004+. | [`ScreenCapturer`](https://docs.rs/nativeapi/latest/nativeapi/screen_capturer/struct.ScreenCapturer.html) · [`ScreenRecorder`](https://docs.rs/nativeapi/latest/nativeapi/screen_recorder/struct.ScreenRecorder.html) |
| Audio capture | Stream system output or capture a single app where supported. | [`AudioCapturer`](https://docs.rs/nativeapi/latest/nativeapi/audio_capturer/struct.AudioCapturer.html) |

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

Files marked `AUTO-GENERATED. DO NOT EDIT.` are generated from the C++ headers in [nativeapi](https://github.com/libnativeapi/nativeapi-core). To change the API, send a pull request there; maintainers regenerate the bindings.

Report all bugs and feature requests in [nativeapi issues](https://github.com/libnativeapi/nativeapi/issues). Include the affected package or binding, its version, your operating system, and a minimal reproduction.

## License

MIT
