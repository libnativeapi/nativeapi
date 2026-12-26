# nativeapi_gpui

在 Linux、macOS 和 Windows 上的 [GPUI](https://www.gpui.rs) 应用中使用 [nativeapi](https://crates.io/crates/nativeapi)，转换坐标、尺寸和颜色，将原生事件转发给 GPUI 实体，并在界面中响应托盘菜单操作。

[English](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/nativeapi_gpui/README.md) | 简体中文 · [安装](#安装) · [Rust 使用指南](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/README-ZH.md)

## Linux、macOS 和 Windows 通用功能

| 功能 | 可以做什么 | 示例或 API |
| --- | --- | --- |
| 几何与颜色 | 在 GPUI 和 nativeapi 之间转换坐标、尺寸、矩形和颜色。 | [`ToNative` 和 `ToGpui`](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/nativeapi_gpui/src/conversions.rs) |
| 事件订阅 | 将 nativeapi 的窗口和拖动事件转发给 GPUI 实体。 | [事件订阅接口](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/nativeapi_gpui/src/events.rs) |
| 托盘菜单 | 在 GPUI 中切换托盘图标，响应托盘菜单操作。 | [托盘图标](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_tray_icon_example) |

在 Linux 上，显示托盘控件前请用 `TrayManager::is_supported()` 检查桌面环境是否支持托盘。托盘菜单由桌面环境管理。

## macOS 和 Windows 上的 GPUI 窗口控制

以下窗口示例通过 `WindowExt::native_window()` 获取 macOS 的 `NSWindow` 或 Windows 的 `HWND`。**在 Linux 上，此方法返回 `None`**，因为 GPUI 不使用 nativeapi 所需的 `GtkWindow` 句柄。

### 自定义窗口

| 功能 | 可以做什么 | 示例或 API |
| --- | --- | --- |
| 窗口控制 | 用 `WindowExt::native_window()` 获取原生窗口，设置置顶或跟踪尺寸变化。 | [控制面板](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_window_example) |
| 自定义标题栏 | 隐藏系统标题栏，使用 `DragToMoveArea` 拖动窗口，用 `DragToResizeArea` 调整大小。 | [标题栏](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_window_title_bar_example) · [拖动区域](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_window_drag_areas_example) |
| 形状与特效 | 按自定义轮廓裁剪窗口，或设置半透明背景。 | [异形窗口](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_shaped_window_example) · [视觉特效](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_visual_effect_example) |

### 管理多个窗口

| 功能 | 可以做什么 | 示例或 API |
| --- | --- | --- |
| 窗口布局 | 在显示窗口前，将它们排列在主屏幕的可用区域内。 | [窗口排列](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_multiple_window_example) |
| 悬浮工具栏 | 让工具栏随父窗口移动、调整大小或最小化。 | [工具栏](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_floating_toolbar_example) |
| 内容分离 | 把面板拖出成独立窗口，或在窗口之间移动标签页。 | [面板](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_detachable_window_example) · [标签页](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_browser_tabs_example) |

## 安装

将以下依赖加入 `Cargo.toml`。启用 `runtime_shaders` 后，在 macOS 上无需安装 Xcode 的 Metal 工具链。构建原生核心库需要 CMake 和支持 C++17 的编译器。

```toml
[dependencies]
nativeapi = "0.6.4"
nativeapi_gpui = "0.6.4"
gpui = { version = "0.2.2", features = ["runtime_shaders"] }
```

## 在 macOS 或 Windows 上置顶 GPUI 窗口

将代码保存到 `src/main.rs` 并执行 `cargo run`。打开的窗口会保持在普通窗口上方。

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

显示、移动窗口或修改尺寸、样式时，使用 `defer_native` 将调用推迟到当前 GPUI 更新结束后。系统可能同步回报窗口变化，延后调用可让 GPUI 正确接收新尺寸并更新布局。需要反复操作窗口时可保存原生句柄。

## 添加拖动与缩放区域

在无边框窗口中使用下面的函数。两个组件都会自动延后原生拖动操作，双击移动区域可最大化或还原窗口。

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

用 `resize_edge_margin`、`resize_edge_color` 和 `enabled_edges` 调整缩放区域的边距、颜色和可用边。

## 处理原生事件

- 用 `observe_window_events(cx, f)` 将窗口事件传给 GPUI 实体。只关心某个窗口时，可按窗口 ID 过滤。
- 用 `observe_drag_session(&session, cx, f)` 将拖动事件转交给 GPUI 任务。如果新窗口在渲染时要读取同一个实体，请通过 `cx.defer` 打开它。
- 保存返回的 `NativeSubscription`。释放订阅会移除监听器，调用 `.detach()` 可让实体持续接收事件。
- 用 `ToNative` 和 `ToGpui` 在两套坐标、尺寸、矩形和颜色类型之间转换。

## 运行示例

每个 GPUI 示例都有独立的 Cargo 工作区。要运行其他示例，替换最后一条命令中的示例目录即可。

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
cd nativeapi
cargo run --manifest-path examples/gpui_tray_icon_example/Cargo.toml
```

## 许可证

MIT
