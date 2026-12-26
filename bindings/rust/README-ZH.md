# nativeapi 的 Rust 绑定

用 Rust 在 macOS、Windows 和 Linux 上控制窗口、创建托盘菜单、注册全局快捷键。

[English](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/README.md) | 简体中文 · [安装](#安装) · [API 参考](https://docs.rs/nativeapi/latest/nativeapi/) · [变更日志](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/CHANGELOG.md)

应用开发推荐使用 [`nativeapi`](https://crates.io/crates/nativeapi) 提供的安全 Rust API。需要直接调用 C 接口时使用 [`cnativeapi`](https://crates.io/crates/cnativeapi)，集成 GPUI 时使用 [`nativeapi_gpui`](https://crates.io/crates/nativeapi_gpui)。

## 管理窗口和显示器

| 功能 | 可以做什么 | 示例或 API |
| --- | --- | --- |
| 窗口管理 | 创建窗口，设置尺寸和标题栏，监听焦点与关闭事件。 | [窗口控制](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_window_example) · [事件循环](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_application_example) |
| 多窗口 | 在 macOS 和 Windows 上创建跟随 GPUI 主窗口的悬浮工具栏，或在窗口间移动标签页。 | [GPUI 工具栏](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_floating_toolbar_example) · [标签页](https://github.com/libnativeapi/nativeapi/tree/main/examples/gpui_browser_tabs_example) |
| 多显示器 | 获取主屏幕、鼠标位置、可用区域和缩放比例。 | [显示器示例](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_display_example) |
| 原生视图 | 布局控件、编辑多行文本、绘制路径，或在长列表中复用行视图。 | [`TextView`](https://docs.rs/nativeapi/latest/nativeapi/view/struct.TextView.html) · [`CanvasView`](https://docs.rs/nativeapi/latest/nativeapi/canvas_view/struct.CanvasView.html) · [`VirtualList`](https://docs.rs/nativeapi/latest/nativeapi/virtual_list/struct.VirtualList.html) |
| 字体与辅助功能 | 查询字体家族、系统排版设置和辅助功能权限。 | [`FontManager`](https://docs.rs/nativeapi/latest/nativeapi/font_manager/struct.FontManager.html) · [`SystemTypography`](https://docs.rs/nativeapi/latest/nativeapi/system_typography/struct.SystemTypography.html) · [权限示例](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_accessibility_example) |

## 接入桌面系统

| 功能 | 可以做什么 | 示例或 API |
| --- | --- | --- |
| 托盘与菜单 | 更新状态图标，设置托盘菜单并处理点击。 | [托盘图标](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_tray_icon_example) · [菜单](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_menu_example) |
| 键盘输入 | 注册全局快捷键，监听按键按下和释放。 | [快捷键](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_shortcut_example) · [键盘事件](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_keyboard_example) |
| 应用启动 | 设置登录自启，或把启动参数交给已运行的实例。 | [登录自启](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_launch_at_login_example) · [`Application`](https://docs.rs/nativeapi/latest/nativeapi/application/struct.Application.html) |
| 对话框与通知 | 弹出确认框、选择文件或发送带操作按钮的通知。 | [消息框](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_message_dialog_example) · [`FileDialog`](https://docs.rs/nativeapi/latest/nativeapi/file_dialog/struct.FileDialog.html) · [`NotificationManager`](https://docs.rs/nativeapi/latest/nativeapi/notification_manager/struct.NotificationManager.html) |
| 链接处理 | 用其他应用打开链接，或配置宿主来接收自定义协议链接。 | [打开链接](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_url_opener_example) · [`ProtocolHandler`](https://docs.rs/nativeapi/latest/nativeapi/protocol_handler/struct.ProtocolHandler.html) |

## 处理文件、媒体和应用设置

| 功能 | 可以做什么 | 示例或 API |
| --- | --- | --- |
| 剪贴板与拖放 | 在应用之间传递文本、图片和文件路径。 | [`Clipboard`](https://docs.rs/nativeapi/latest/nativeapi/clipboard/struct.Clipboard.html) · [`DragSource`](https://docs.rs/nativeapi/latest/nativeapi/drag_source/struct.DragSource.html) · [`DropTarget`](https://docs.rs/nativeapi/latest/nativeapi/drop_target/struct.DropTarget.html) |
| 文件与偏好设置 | 监听目录变化，在文件管理器中定位文件，按用户配置保存设置。 | [`FileManager`](https://docs.rs/nativeapi/latest/nativeapi/file_manager/struct.FileManager.html) · [存储示例](https://github.com/libnativeapi/nativeapi/tree/main/examples/rust_storage_example) |
| 截图与录屏 | 在 macOS 14+ 或 Windows 10 2004 及以上版本截取窗口或屏幕，录制无声 MP4。 | [`ScreenCapturer`](https://docs.rs/nativeapi/latest/nativeapi/screen_capturer/struct.ScreenCapturer.html) · [`ScreenRecorder`](https://docs.rs/nativeapi/latest/nativeapi/screen_recorder/struct.ScreenRecorder.html) |
| 音频采集 | 采集系统输出音频，部分平台可单独采集指定应用的声音。 | [`AudioCapturer`](https://docs.rs/nativeapi/latest/nativeapi/audio_capturer/struct.AudioCapturer.html) |

各平台支持的功能不同，可通过 `TrayManager::is_supported()` 或 `SecureStorage::is_available()` 等方法检查。macOS 上监听键盘可能需要辅助功能权限。

## 安装

```bash
cargo add nativeapi@0.6.4
```

构建脚本会编译随包分发的 C++ 核心库。请安装 CMake 和支持 C++17 的编译器。在 Debian 或 Ubuntu 上还需安装 GTK 4 和 X11 开发包。

```bash
sudo apt install libgtk-4-dev libx11-dev libxi-dev
```

如需使用 GTK 3，请安装 `libgtk-3-dev`，并启用 Cargo 的 `gtk3` 特性或设置 `NATIVEAPI_LINUX_BACKEND=GTK3`。

## 列出已连接的显示器

将代码保存为 `src/main.rs`，在桌面会话中执行 `cargo run`。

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

## 底层 FFI 与构建选项

如需直接调用 C ABI，请运行 `cargo add cnativeapi@0.6.4`。例如，安全 Rust 接口 `TrayManager::is_supported()` 封装了 [`native_tray_manager_is_supported`](https://docs.rs/cnativeapi/latest/cnativeapi/fn.native_tray_manager_is_supported.html)。使用安全接口时，Rust 会自动管理原生句柄的生命周期。

用 `NATIVEAPI_INCLUDE_MODULES` 或 `NATIVEAPI_EXCLUDE_MODULES` 指定要包含或排除的模块，多个模块名用逗号分隔。排除的模块不会提供 C 符号，请一并移除对它们的调用。

```bash
NATIVEAPI_EXCLUDE_MODULES="accessibility_manager,keyboard_monitor" cargo build
```

## 运行示例

克隆仓库及核心库子模块。Rust 示例共用根目录的 Cargo 工作区。

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
cd nativeapi
cargo run -p display_example
cargo run -p application_example
```

[GPUI](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/nativeapi_gpui/README-ZH.md) 和 [Native Shell](https://github.com/libnativeapi/nativeapi/tree/main/examples/nsh_shared) 示例使用独立工作区。在仓库根目录运行以下任一命令。

```bash
cargo run --manifest-path examples/gpui_tray_icon_example/Cargo.toml
cargo run --manifest-path examples/nsh_tray_icon_example/Cargo.toml
```

## 参与贡献

请在 [GitHub Issues](https://github.com/libnativeapi/nativeapi/issues) 提交问题，注明 crate 名称、版本、操作系统和复现步骤。API 由 [C++ 核心库](https://github.com/libnativeapi/nativeapi-core) 的头文件生成，修改接口时请从核心库入手。

## 许可证

MIT
