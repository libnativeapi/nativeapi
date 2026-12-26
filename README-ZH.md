<p align="center">
  <a href="https://beyondtranslate.com/zh?utm_source=github&utm_medium=readme&utm_campaign=nativeapi">
    <img src="https://beyondtranslate.com/banner-zh.png" alt="Beyond Translate — 本地优先的 AI 翻译软件" />
  </a>
</p>
<p align="center">
  由本项目维护者基于 <strong>nativeapi</strong> 打造：<a href="https://beyondtranslate.com/zh?utm_source=github&utm_medium=readme&utm_campaign=nativeapi"><strong>Beyond Translate</strong></a>，本地优先的 AI 翻译软件。
</p>

# nativeapi

用 Dart/Flutter、Rust、C#、JavaScript/TypeScript、Python、Go 或 Swift 开发桌面应用，调用系统窗口、菜单、快捷键等原生功能。各语言绑定共用同一个 C++ 核心库。

[English](./README.md) | 简体中文 · [选择语言绑定](#语言绑定)

## 能做什么？

### 管理窗口和显示器

| 功能 | 可以做什么 | 示例或 API |
| --- | --- | --- |
| 窗口管理 | 调整窗口大小、置顶、自定义标题栏或改变窗口形状。 | [Flutter](examples/flutter_window_example) · [GPUI](examples/gpui_shaped_window_example) · [Deno](examples/deno_window_title_bar_example) |
| 多窗口应用 | 把标签页拖出成独立窗口，或给编辑器加一个悬浮工具栏。 | [Flutter](examples/flutter_detachable_window_example) · [GPUI](examples/gpui_floating_toolbar_example) |
| 多显示器 | 获取主屏幕、可用区域和缩放比例，决定窗口放在哪块屏幕上。 | [C#](examples/csharp_display_example) · [Swift](examples/swift_display_example) |
| 原生控件 | 在窗口中添加原生标签、按钮和文本输入框。 | [Go](examples/go_window_example) · [`View`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/view.h) |
| 自定义视图 | 绘制路径和渐变，或在长列表滚动时复用行视图。 | [`CanvasView`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/canvas_view.h) · [`VirtualList`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/virtual_list.h) |
| 字体 | 列出已安装的字体家族，获取系统正文字体。 | [`FontManager`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/font_manager.h) · [`SystemTypography`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/system_typography.h) |
| 辅助功能 | 检查 macOS 辅助功能权限，读取减少动态效果等显示偏好。 | [Rust](examples/rust_accessibility_example) · [`AccessibilityManager`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/accessibility_manager.h) |

### 接入桌面系统

| 功能 | 可以做什么 | 示例或 API |
| --- | --- | --- |
| 托盘与菜单 | 添加带提示文字的托盘图标，在菜单中放入勾选项、子菜单和退出按钮。 | [Python](examples/python_tray_icon_example) · [Rust](examples/rust_menu_example) · [Flutter](examples/flutter_tray_icon_example) |
| 快捷键与键盘 | 注册全局快捷键，监听按键按下和释放。 | [Rust 快捷键](examples/rust_shortcut_example) · [键盘事件](examples/rust_keyboard_example) |
| 启动与单实例 | 设置登录时自动启动，再次打开应用时把参数转交给已有进程。 | [Rust](examples/rust_launch_at_login_example) · [Flutter](examples/flutter_single_instance_example) |
| 链接处理 | 在浏览器中打开网页，或配置宿主以接收自定义协议链接。 | [Rust](examples/rust_url_opener_example) · [`ProtocolHandler`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/protocol_handler.h) |
| 对话框与通知 | 弹出确认框、选择文件或发送桌面通知。 | [Rust](examples/rust_message_dialog_example) · [`FileDialog`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/file_dialog.h) · [`NotificationManager`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/notification_manager.h) |

### 处理文件、媒体和应用设置

| 功能 | 可以做什么 | 示例或 API |
| --- | --- | --- |
| 剪贴板与拖放 | 复制富文本和图片，或在应用之间拖放文件。 | [Go](examples/go_mygo_clipboard_example) · [Deno](examples/deno_drag_drop_example) |
| 偏好设置 | 持久保存应用设置，按用户配置隔离数据。 | [C#](examples/csharp_preferences_example) · [Rust](examples/rust_storage_example) |
| 文件管理 | 在系统文件管理器中定位文件，或监听目录变化。 | [`FileManager`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/file_manager.h) |
| 截图与录屏 | 在 macOS 14+ 或 Windows 10 2004 及以上版本截取窗口或屏幕，保存为 PNG 或录制无声 MP4。 | [Flutter 示例](examples/flutter_screen_capture_example) |
| 音频采集 | 采集系统输出音频，部分平台还可单独采集指定应用的声音。 | [`AudioCapturer`](https://github.com/libnativeapi/nativeapi-core/blob/main/src/audio_capturer.h) |

Linux、macOS 和 Windows 的功能支持有所差异，Android 和 iOS 支持部分 API。部分功能还需要[移动端宿主接入](website/content/docs/zh-Hans/architecture.md#移动端宿主接入)。

## 语言绑定

| 绑定 | 包 / 模块 | 状态 |
| --- | --- | --- |
| [Dart](bindings/dart/README-ZH.md) / [Flutter](bindings/dart/nativeapi_flutter/README-ZH.md) | pub.dev 上的 [`cnativeapi`](https://pub.dev/packages/cnativeapi)、[`nativeapi`](https://pub.dev/packages/nativeapi)、[`nativeapi_flutter`](https://pub.dev/packages/nativeapi_flutter) | 已发布 |
| [Rust](bindings/rust) | crates.io 上的 [`cnativeapi`](https://crates.io/crates/cnativeapi)、[`nativeapi`](https://crates.io/crates/nativeapi)、[`nativeapi_gpui`](https://crates.io/crates/nativeapi_gpui) | 已发布 |
| [C#](bindings/csharp) | `CNativeAPI`、`NativeAPI` | 从源码构建 |
| [JavaScript / TypeScript](bindings/js) | `nativeapi`（适用于 Node.js、Deno 与 Bun 的 Node-API 插件） | 从源码构建 |
| [Python](bindings/python) | `nativeapi`（`ctypes`，Python 3.10+） | 从源码构建 |
| [Go](bindings/go) | `github.com/libnativeapi/nativeapi/bindings/go`（cgo，Go 1.22+） | 从源码构建 |
| [Swift](bindings/swift) | `NativeAPI`（SwiftPM，Swift 5.9+；macOS 11+、Windows、Linux、WASI、HarmonyOS PC） | 从源码构建 |

各绑定的安装与使用方式请参阅对应目录下的 README。

[Native Shell 示例](examples/nsh_shared) 展示了如何在 NSH Rust 应用中使用 nativeapi，包括带原生菜单的托盘图标、全局快捷键与消息对话框。

## 历史沿革

本仓库曾先后名为 `nativeapi-flutter` 和 `nativeapi-workspace`，现更名为 `nativeapi`；旧名称会自动重定向至此，原有的提交历史、Issue 与 Star 均已保留。原 `workspace`、`nativeapi-rust` 和 `nativeapi-csharp` 仓库的提交历史也已合并进来，因此 Rust 和 C# 绑定在 `bindings/` 下保留了完整的历史记录，原 `nativeapi-rust` 与 `nativeapi-csharp` 仓库已归档。

## 目录结构

本仓库汇集了所有语言绑定：Dart、Rust、C#、JS、Python、Go 和 Swift 绑定、代码生成器、设计规范以及公共工具均直接位于此仓库中，C++ 核心库（[nativeapi-core](https://github.com/libnativeapi/nativeapi-core)）作为 git submodule 检出。核心库的变更与其重新生成的绑定（core → codegen → bindings）会一起提交和追踪。

| 路径 | 说明 |
| --- | --- |
| [core](https://github.com/libnativeapi/nativeapi-core) | submodule：C++ 核心库（`nativeapi-core`） |
| [bindings/dart](bindings/dart) | Dart 绑定（包含 `cnativeapi`、`nativeapi`、`nativeapi_flutter`） |
| [bindings/rust](bindings/rust) | Rust 绑定（包含 `cnativeapi`、`nativeapi`、`nativeapi_gpui` crate） |
| [bindings/csharp](bindings/csharp) | C# 绑定（`CNativeAPI`、`NativeAPI`） |
| [bindings/js](bindings/js) | JavaScript / TypeScript 绑定（Node-API 插件） |
| [bindings/python](bindings/python) | Python 绑定（`ctypes`） |
| [bindings/go](bindings/go) | Go 绑定（cgo） |
| [bindings/swift](bindings/swift) | Swift 绑定（SwiftPM） |
| [examples](examples) | 各绑定的示例应用，按绑定加前缀：`dart_*`、`flutter_*`、`rust_*`、`gpui_*`、`nsh_*`、`csharp_*`、`js_*`、`deno_*`、`python_*`、`go_*`、`swift_*` |
| [tools/codegen](tools/codegen) | C ABI 与各语言绑定代码生成器 |
| [specs](specs) | 核心库公共 API 的设计规范 |

## 快速开始

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
```

如果克隆时未加 `--recursive`：

```bash
git submodule update --init --recursive
```

根目录的 `pubspec.yaml` 是 Dart 包与 Flutter 示例的 pub workspace（及 melos）根目录，根目录的 `Cargo.toml` 是 Rust crate 与示例的 Cargo workspace，因此可以直接在仓库根目录运行 `flutter pub get` 和 `cargo build`。C# 解决方案位于 `bindings/csharp/NativeAPI.slnx`。

## 代码生成

`tools/codegen` 会根据 `core/` 中的 C++ 头文件生成 C ABI 与所有语言绑定。请通过根目录的封装脚本运行：

```bash
./codegen         # 完整生成：先生成 C ABI，再生成所有绑定
./codegen check   # 检查生成文件是否最新（CI 模式）
./codegen readme  # 将共享 README 片段（tools/readme/）同步到各 README
./codegen sync    # 核心库变更后：重新生成全部代码、重跑 bindgen/ffigen，
                  #   并依次提交 core 与本仓库（可加 --push 推送，-m "..." 指定 core 提交信息）
```

详情请参阅 [tools/codegen/README.md](tools/codegen/README.md)。

## 常用任务

```bash
make status   # 查看本仓库及 core submodule 的工作区状态
make sync     # 将 core fast-forward 到 origin/main
make bump     # 暂存更新后的 core submodule 指针
```

绑定、工具与规范相关的改动直接在本仓库提交。`core` 内的改动请在其子目录中按独立仓库的方式提交和推送，待确认组合兼容后再在本仓库记录更新后的指针。

## 问题反馈

所有问题反馈和功能需求统一提交到 [nativeapi issues](https://github.com/libnativeapi/nativeapi/issues)。请注明涉及的包或绑定、版本、操作系统，并提供最小复现示例。

## 发布

发布标签决定使用哪个语言绑定的发布工作流。

| 语言绑定 | 标签 | 工作流 | 发布平台 |
| --- | --- | --- | --- |
| Dart / Flutter | `v<version>` | [dart-release.yml](.github/workflows/dart-release.yml) | pub.dev |
| Rust | `rust-v<version>` | [rust-release.yml](.github/workflows/rust-release.yml) | crates.io |
| Python | `python-v<version>` | [python-release.yml](.github/workflows/python-release.yml) | PyPI |

## 许可证

MIT
