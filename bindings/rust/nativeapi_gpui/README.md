# nativeapi_gpui

Use [nativeapi](https://crates.io/crates/nativeapi) in [GPUI](https://www.gpui.rs) apps on Linux, macOS and Windows. Convert geometry and colors, forward native events to GPUI entities and connect system tray menus to your UI.

English | [简体中文](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/nativeapi_gpui/README-ZH.md) · [Installation](#installation) · [Rust guide](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/README.md)

## Linux, macOS and Windows

| Feature | What you can do |
| --- | --- |
| Geometry and colors | [Convert points, sizes, bounds and colors](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/nativeapi_gpui/src/conversions.rs) between GPUI and nativeapi. |
| Events | [Forward window and drag events](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/nativeapi_gpui/src/events.rs) from nativeapi to a GPUI entity. |
| Tray menus | Update a [tray icon](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_tray_icon_example) and handle menu actions from GPUI. |

On Linux, check `TrayManager::is_supported()` before showing tray controls. The desktop shell manages the tray menu.

## GPUI window controls on macOS and Windows

The window examples below use `WindowExt::native_window()` to wrap an `NSWindow` on macOS or an `HWND` on Windows. **On Linux this method returns `None`** because GPUI does not use the `GtkWindow` handle that nativeapi expects.

### Customize a window

| Feature | What you can do |
| --- | --- |
| Window controls | [Pin the window](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_window_example) or track size changes through its native handle. |
| Custom title bar | [Hide the system title bar](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_window_title_bar_example) and add [drag and resize areas](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_window_drag_areas_example). |
| Shapes and effects | [Clip the window](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_shaped_window_example) to a custom outline or apply a [translucent background](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_visual_effect_example). |

### Coordinate multiple windows

| Feature | What you can do |
| --- | --- |
| Window placement | [Arrange windows](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_multiple_window_example) in the primary display’s work area before showing them. |
| Floating toolbar | Keep a [toolbar](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_floating_toolbar_example) with its parent as the window moves, resizes or minimizes. |
| Detachable content | Drag a [panel](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_detachable_window_example) into its own window or move [tabs](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_browser_tabs_example) between windows. |

## Installation

Add these dependencies to `Cargo.toml`. The `runtime_shaders` feature lets macOS apps build without the Xcode Metal toolchain. The native core requires CMake and a C++17 compiler.

```toml
[dependencies]
nativeapi = "0.6.4"
nativeapi_gpui = "0.6.4"
gpui = { version = "0.2.2", features = ["runtime_shaders"] }
```

## Pin a GPUI window on macOS or Windows

Save this as `src/main.rs` and run `cargo run`. The window stays above ordinary windows.

```rust
use gpui::{div, prelude::*, App, Application, Window, WindowOptions};
use nativeapi_gpui::{defer_native, WindowExt};

struct Panel;

impl Render for Panel {
    fn render(&mut self, _: &mut Window, _: &mut Context<Self>) -> impl IntoElement {
        div().p_4().child("Pinned window")
    }
}

fn main() {
    Application::new().run(|cx: &mut App| {
        cx.open_window(WindowOptions::default(), |window, cx| {
            if let Some(native) = window.native_window() {
                defer_native(cx, move || native.set_always_on_top(true));
            }
            window.on_window_should_close(cx, |_, cx| {
                cx.quit();
                true
            });
            cx.new(|_| Panel)
        })
        .expect("failed to open window");
        cx.activate(true);
    });
}
```

Use `defer_native` for calls that show, move, resize or restyle a window. The platform can report changes synchronously while GPUI is updating. Deferring the call lets GPUI process the new bounds and prevents stale layouts. Use `defer_native_entity` from a `Context<T>` when you also need a `WeakEntity<T>` and `&mut AsyncApp` to update the entity after the native call. Cache the native handle if you use it repeatedly.

## Add drag and resize areas

Use this helper in a frameless window. Both elements defer native drag operations automatically. Double-click the move area to maximize or restore the window.

```rust
use gpui::{div, prelude::*, px};
use nativeapi_gpui::{DragToMoveArea, DragToResizeArea};

fn window_content() -> impl IntoElement {
    let bar = DragToMoveArea::new("title-bar").h(px(40.)).child("My app");
    DragToResizeArea::new("resize")
        .resize_edge_size(px(6.))
        .child(div().size_full().child(bar).child("Window content"))
}
```

Use `resize_edge_margin`, `resize_edge_color` and `enabled_edges` to adjust the resize handles.

## Handle native events

- `observe_window_events(cx, f)` delivers window events to a GPUI entity. Filter by window ID to track a single window.
- `observe_drag_session(&session, cx, f)` forwards drag events to a GPUI task. If a new window reads the same entity while rendering, open it with `cx.defer`.
- Keep the returned `NativeSubscription` alive. Dropping it removes the listener. Call `.detach()` to keep listening for the lifetime of the entity.
- Use `ToNative` and `ToGpui` to convert points, sizes, bounds and colors.

## Run the examples

Each GPUI example has its own Cargo workspace. To try another one, replace the example directory in the last command.

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
cd nativeapi
cargo run --manifest-path examples/gpui_tray_icon_example/Cargo.toml
```

## License

MIT
