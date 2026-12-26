# nativeapi 的 Dart 绑定

用 Dart 控制桌面窗口、添加托盘菜单、注册全局快捷键，无需依赖 Flutter。Flutter 应用建议安装 [`nativeapi_flutter`](https://pub.dev/packages/nativeapi_flutter)。

[English](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/README.md) | 简体中文 · [安装](#安装) · [API 参考](https://pub.dev/documentation/nativeapi/latest/nativeapi/)

## nativeapi 能做什么？

### 管理窗口和显示器

| 功能 | 可以做什么 | 示例或 API |
| --- | --- | --- |
| 窗口管理 | 获取当前窗口、调整大小、设置置顶或监听关闭请求。 | [`WindowManager`](https://pub.dev/documentation/nativeapi/latest/nativeapi/WindowManager-class.html) · [`Window`](https://pub.dev/documentation/nativeapi/latest/nativeapi/Window-class.html) |
| 自定义窗口 | 隐藏系统标题栏、改变窗口形状或制作悬浮工具栏。 | [异形窗口](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_shaped_window_example) · [Flutter 工具栏](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_floating_toolbar_example) |
| 多显示器 | 列出显示器，读取可用区域和缩放比例，监听显示器变化。 | [`DisplayManager`](https://pub.dev/documentation/nativeapi/latest/nativeapi/DisplayManager-class.html) |
| Windows 任务栏 | 显示进度、叠加图标，或在窗口缩略图上添加按钮。 | [`WindowTaskbar`](https://pub.dev/documentation/nativeapi/latest/nativeapi/WindowTaskbar-class.html) |
| 原生控件 | 在原生视图中排列标签、按钮和文本输入框。 | [`View`](https://pub.dev/documentation/nativeapi/latest/nativeapi/View-class.html) · [`Button`](https://pub.dev/documentation/nativeapi/latest/nativeapi/Button-class.html) · [`TextField`](https://pub.dev/documentation/nativeapi/latest/nativeapi/TextField-class.html) |

### 接入桌面系统

| 功能 | 可以做什么 | 示例或 API |
| --- | --- | --- |
| 托盘图标 | 创建托盘图标、更新提示文字并响应点击。 | [`TrayIcon`](https://pub.dev/documentation/nativeapi/latest/nativeapi/TrayIcon-class.html) · [`TrayManager`](https://pub.dev/documentation/nativeapi/latest/nativeapi/TrayManager-class.html) |
| 菜单 | 创建带勾选项、单选组和子菜单的原生弹出菜单。 | [`Menu`](https://pub.dev/documentation/nativeapi/latest/nativeapi/Menu-class.html) · [`MenuItem`](https://pub.dev/documentation/nativeapi/latest/nativeapi/MenuItem-class.html) |
| 快捷键与键盘 | 注册全局快捷键，或监听按键按下和释放。 | [`ShortcutManager`](https://pub.dev/documentation/nativeapi/latest/nativeapi/ShortcutManager-class.html) · [`KeyboardMonitor`](https://pub.dev/documentation/nativeapi/latest/nativeapi/KeyboardMonitor-class.html) |
| 对话框 | 弹出确认框，选择文件、文件夹或保存位置。 | [`MessageDialog`](https://pub.dev/documentation/nativeapi/latest/nativeapi/MessageDialog-class.html) · [`FileDialog`](https://pub.dev/documentation/nativeapi/latest/nativeapi/FileDialog-class.html) |
| 通知 | 发送桌面通知并处理用户点击。 | [`NotificationManager`](https://pub.dev/documentation/nativeapi/latest/nativeapi/NotificationManager-class.html) |
| 登录自启 | 让用户开启或关闭登录时自动启动。 | [`LaunchAtLogin`](https://pub.dev/documentation/nativeapi/latest/nativeapi/LaunchAtLogin-class.html) |
| 单实例 | 再次启动时把参数交给已有实例，并将其窗口带到前台。 | [`Application`](https://pub.dev/documentation/nativeapi/latest/nativeapi/Application-class.html) · [再次启动事件](https://pub.dev/documentation/nativeapi/latest/nativeapi/ApplicationSecondInstanceEvent-class.html) |
| 辅助功能 | 检查 macOS 辅助功能权限，需要时引导用户授权。 | [`AccessibilityManager`](https://pub.dev/documentation/nativeapi/latest/nativeapi/AccessibilityManager-class.html) |

### 交换数据与保存设置

| 功能 | 可以做什么 | 示例或 API |
| --- | --- | --- |
| 拖放 | 接收从其他应用拖来的文件和文本，也可把它们拖出当前窗口。 | [`DragSource`](https://pub.dev/documentation/nativeapi/latest/nativeapi/DragSource-class.html) · [`DropTarget`](https://pub.dev/documentation/nativeapi/latest/nativeapi/DropTarget-class.html) |
| 剪贴板 | 读写文本、HTML、图片和文件路径，监听剪贴板变化。 | [`Clipboard`](https://pub.dev/documentation/nativeapi/latest/nativeapi/Clipboard-class.html) |
| 链接处理 | 在浏览器中打开网页，配置宿主后还可接收自定义协议链接。 | [`UrlOpener`](https://pub.dev/documentation/nativeapi/latest/nativeapi/UrlOpener-class.html) · [`ProtocolHandler`](https://pub.dev/documentation/nativeapi/latest/nativeapi/ProtocolHandler-class.html) |
| 偏好设置 | 按用户配置保存设置。仅当 `SecureStorage.isAvailable()` 返回 `true` 时才可用安全存储保存敏感信息。 | [`Preferences`](https://pub.dev/documentation/nativeapi/latest/nativeapi/Preferences-class.html) · [`SecureStorage`](https://pub.dev/documentation/nativeapi/latest/nativeapi/SecureStorage-class.html) |
| 应用与设备信息 | 获取应用版本、操作系统版本和 CPU 架构。 | [`AppInfo`](https://pub.dev/documentation/nativeapi/latest/nativeapi/AppInfo-class.html) · [`DeviceInfo`](https://pub.dev/documentation/nativeapi/latest/nativeapi/DeviceInfo-class.html) |

**平台支持因功能而异。** 大多数示例面向 Linux、macOS 和 Windows，Android 和 iOS 支持部分 API。显示操作入口前可以先检查可用性，例如调用 `TrayManager.instance.isSupported()`。

### 0.6.3 之后新增的功能

以下链接指向 `main` 分支。0.6.3 版本尚未提供这些 API。

| 功能 | 可以做什么 | 示例或 Dart API |
| --- | --- | --- |
| 截图与录屏 | 在 macOS 14+ 或 Windows 10 2004 及以上版本截取窗口或屏幕，保存为 PNG 或录制无声 MP4。 | [Flutter 示例](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_screen_capture_example) |
| 音频采集 | 采集系统输出音频，部分平台还可单独采集指定应用的声音。 | [`AudioCapturer`](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi/lib/src/audio_capturer.dart) |
| 文件管理 | 在系统文件管理器中定位文件，或监听目录变化。 | [`FileManager`](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi/lib/src/file_manager.dart) |
| 字体 | 列出已安装的字体家族，获取系统正文字体。 | [`FontManager`](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi/lib/src/font_manager.dart) · [`SystemTypography`](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi/lib/src/system_typography.dart) |
| 自定义视图 | 绘制路径和渐变，或在长列表滚动时复用行视图。 | [`CanvasView`](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi/lib/src/canvas_view.dart) · [`VirtualList`](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi/lib/src/virtual_list.dart) |

## 安装

纯 Dart 程序需要 Dart 3.14 或更高版本。

```bash
dart pub add nativeapi
```

[`cnativeapi`](https://pub.dev/packages/cnativeapi) 会自动编译原生库，所需工具链见该包的说明。Flutter 应用使用 `flutter pub add nativeapi_flutter` 即可获得 Flutter 组件、`dart:ui` 类型转换和实验性多窗口桥接。

## 列出已连接的显示器

把下面的代码保存为 `bin/displays.dart`，在桌面系统上运行 `dart run bin/displays.dart`。

```dart
import 'package:nativeapi/nativeapi.dart';

void main() {
  for (final display in DisplayManager.instance.getAll()) {
    final size = display.size;
    print(
      '${display.name ?? '(unnamed)'}: '
      '${size.width}x${size.height} @${display.scaleFactor}x',
    );
  }
}
```

## 事件监听器

事件监听器运行在注册它的 isolate 上，包括由原生 UI 线程发出的事件。监听器可以返回 `Future<void>`；在回调结束前，事件负载与借用对象均保持有效。如果确认流程需要在回调返回后继续，请通过 `defer()` 获取一个独立的 `EventDecision`。移除监听器会跳过尚未开始的排队回调，正在执行的回调仍可完成其异步工作。方法回调参数保留其文档中说明的线程要求。

## 示例

要运行 [Flutter 示例](https://github.com/libnativeapi/nativeapi/tree/main/examples)，请连同子模块一起克隆仓库。

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
cd nativeapi
flutter pub get
cd examples/flutter_display_example
flutter run
```

**纯 Dart 窗口。** [`dart_view_example`](https://github.com/libnativeapi/nativeapi/tree/main/examples/dart_view_example) 使用的实验性运行器 `runNativeApp()` 依赖 Dart 3.13 的 VM API。Dart 3.14 已移除这些接口，因此该示例无法在当前包要求的 SDK 下运行。普通的 `package:nativeapi/nativeapi.dart` 导入和 Flutter 应用不依赖这个运行器。

## 参与贡献

开发在 [nativeapi](https://github.com/libnativeapi/nativeapi) 中进行，它包含所有绑定和代码生成器，并以 submodule 的形式检出核心库：

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
```

标有 `AUTO-GENERATED. DO NOT EDIT.` 的文件由 [nativeapi](https://github.com/libnativeapi/nativeapi-core) 的 C++ 头文件生成。如需修改 API，请向该仓库提交 PR，绑定由维护者重新生成。

所有问题反馈和功能需求统一提交到 [nativeapi issues](https://github.com/libnativeapi/nativeapi/issues)。请注明涉及的包或绑定、版本、操作系统，并提供最小复现示例。

## 许可证

[MIT](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi/LICENSE)
