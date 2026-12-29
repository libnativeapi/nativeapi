# nativeapi 的 Dart 绑定

用 Dart 控制桌面窗口、添加托盘菜单、注册全局快捷键，无需依赖 Flutter。Flutter 应用建议安装 [`nativeapi_flutter`](https://pub.dev/packages/nativeapi_flutter)。

[English](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/README.md) | 简体中文 · [安装](#安装) · [API 参考](https://pub.dev/documentation/nativeapi/latest/nativeapi/)

## nativeapi 能做什么？

### 管理窗口和显示器

| 功能 | 可以做什么 |
| --- | --- |
| 窗口管理 | 获取[当前窗口](https://pub.dev/documentation/nativeapi/latest/nativeapi/WindowManager-class.html)，[调整大小](https://pub.dev/documentation/nativeapi/latest/nativeapi/Window-class.html)、设置置顶或监听关闭请求。 |
| 自定义窗口 | 隐藏标题栏、[自定义窗口形状](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_shaped_window_example)或添加 [Flutter 悬浮工具栏](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_floating_toolbar_example)。 |
| 多显示器 | 列出[显示器](https://pub.dev/documentation/nativeapi/latest/nativeapi/DisplayManager-class.html)，读取可用区域和缩放比例，监听显示器变化。 |
| Windows 任务栏 | 在[任务栏](https://pub.dev/documentation/nativeapi/latest/nativeapi/WindowTaskbar-class.html)显示进度、叠加图标或添加缩略图按钮。 |
| 原生控件 | 在[原生视图](https://pub.dev/documentation/nativeapi/latest/nativeapi/View-class.html)中排列标签、[按钮](https://pub.dev/documentation/nativeapi/latest/nativeapi/Button-class.html)和[文本输入框](https://pub.dev/documentation/nativeapi/latest/nativeapi/TextField-class.html)。 |
| 自定义视图 | [绘制路径和渐变](https://pub.dev/documentation/nativeapi/latest/nativeapi/CanvasView-class.html)，或在[长列表](https://pub.dev/documentation/nativeapi/latest/nativeapi/VirtualList-class.html)中复用行视图。 |
| 字体 | 列出[已安装的字体](https://pub.dev/documentation/nativeapi/latest/nativeapi/FontManager-class.html)，获取[系统正文字体](https://pub.dev/documentation/nativeapi/latest/nativeapi/SystemTypography-class.html)。 |

### 接入桌面系统

| 功能 | 可以做什么 |
| --- | --- |
| 托盘图标 | [检查托盘支持情况](https://pub.dev/documentation/nativeapi/latest/nativeapi/TrayManager-class.html)，更新[托盘图标](https://pub.dev/documentation/nativeapi/latest/nativeapi/TrayIcon-class.html)和提示文字并响应点击。 |
| 菜单 | 创建[弹出菜单](https://pub.dev/documentation/nativeapi/latest/nativeapi/Menu-class.html)，添加[勾选项、单选组和子菜单](https://pub.dev/documentation/nativeapi/latest/nativeapi/MenuItem-class.html)。 |
| 快捷键与键盘 | 注册[全局快捷键](https://pub.dev/documentation/nativeapi/latest/nativeapi/ShortcutManager-class.html)，或监听[按键按下和释放](https://pub.dev/documentation/nativeapi/latest/nativeapi/KeyboardMonitor-class.html)。 |
| 对话框 | 弹出[确认框](https://pub.dev/documentation/nativeapi/latest/nativeapi/MessageDialog-class.html)，或[选择文件、文件夹和保存位置](https://pub.dev/documentation/nativeapi/latest/nativeapi/FileDialog-class.html)。 |
| 通知 | 发送带操作按钮的[桌面通知](https://pub.dev/documentation/nativeapi/latest/nativeapi/NotificationManager-class.html)，处理点击和关闭事件。 |
| 登录自启 | 让用户开启或关闭[登录自启](https://pub.dev/documentation/nativeapi/latest/nativeapi/LaunchAtLogin-class.html)。 |
| 单实例 | [再次启动](https://pub.dev/documentation/nativeapi/latest/nativeapi/ApplicationSecondInstanceEvent-class.html)时把参数交给[已有实例](https://pub.dev/documentation/nativeapi/latest/nativeapi/Application-class.html)，并将其窗口带到前台。 |
| 辅助功能 | 检查 [macOS 辅助功能权限](https://pub.dev/documentation/nativeapi/latest/nativeapi/AccessibilityManager-class.html)，读取显示偏好并播报变化。 |

### 处理文件、媒体和应用设置

| 功能 | 可以做什么 |
| --- | --- |
| 拖放 | [拖出文件和文本](https://pub.dev/documentation/nativeapi/latest/nativeapi/DragSource-class.html)或[接收其他应用拖入的内容](https://pub.dev/documentation/nativeapi/latest/nativeapi/DropTarget-class.html)。 |
| 剪贴板 | [读写](https://pub.dev/documentation/nativeapi/latest/nativeapi/Clipboard-class.html)文本、HTML、图片和文件路径，监听剪贴板变化。 |
| 文件管理 | 在系统文件管理器中[定位文件](https://pub.dev/documentation/nativeapi/latest/nativeapi/FileManager-class.html)，或监听目录变化。 |
| 截图与录屏 | 在 macOS 14+ 或 Windows 10 2004 及以上版本[截取窗口或屏幕](https://pub.dev/documentation/nativeapi/latest/nativeapi/ScreenCapturer-class.html)并保存为 PNG，或[录制无声 MP4](https://pub.dev/documentation/nativeapi/latest/nativeapi/ScreenRecorder-class.html)。 |
| 音频采集 | [采集系统音频](https://pub.dev/documentation/nativeapi/latest/nativeapi/AudioCapturer-class.html)，部分平台还可单独采集指定应用的声音。 |
| 链接处理 | 在浏览器中[打开网页](https://pub.dev/documentation/nativeapi/latest/nativeapi/UrlOpener-class.html)，配置宿主后还可接收[自定义协议链接](https://pub.dev/documentation/nativeapi/latest/nativeapi/ProtocolHandler-class.html)。 |
| 偏好设置 | 按用户配置[保存设置](https://pub.dev/documentation/nativeapi/latest/nativeapi/Preferences-class.html)。用[安全存储](https://pub.dev/documentation/nativeapi/latest/nativeapi/SecureStorage-class.html)保存敏感信息。 |
| 应用与设备信息 | 读取[应用版本](https://pub.dev/documentation/nativeapi/latest/nativeapi/AppInfo-class.html)、[操作系统版本和 CPU 架构](https://pub.dev/documentation/nativeapi/latest/nativeapi/DeviceInfo-class.html)。 |

**平台支持因功能而异。** 大多数示例面向 Linux、macOS 和 Windows，Android 和 iOS 支持部分 API。显示操作入口前可以先检查可用性，例如调用 `TrayManager.instance.isSupported()`。保存敏感信息前，请确认 `SecureStorage.isAvailable()` 返回 `true`。

## 安装

请使用 Dart 3.14 或更高版本，并导入 `package:nativeapi/nativeapi.dart`。独立运行器 `standalone.dart` 与 Dart 3.14 不兼容。

```bash
dart pub add nativeapi
```

[`cnativeapi`](https://pub.dev/packages/cnativeapi) 会自动编译原生库，所需工具链见该包的说明。Flutter 应用使用 `flutter pub add nativeapi_flutter` 即可获得 Flutter 组件、`dart:ui` 类型转换和多窗口桥接。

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

## 参与贡献

开发在 [nativeapi](https://github.com/libnativeapi/nativeapi) 中进行，它包含所有绑定和代码生成器，并以 submodule 的形式检出核心库：

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
```

标有 `AUTO-GENERATED. DO NOT EDIT.` 的文件由 [nativeapi-core](https://github.com/libnativeapi/nativeapi-core) 的 C++ 头文件自动生成。如需修改 C++ API 或各平台实现，请**仅向** [nativeapi-core](https://github.com/libnativeapi/nativeapi-core) 提交 PR，主仓库的生成代码与绑定同步将由维护者在合入后统一处理。除非你修改了 `bindings/` 中的**非生成手写代码**（或 `tools/codegen/`、`specs/`、`examples/`、`website/` 源码），否则请勿向主仓库 `libnativeapi/nativeapi` 提交仅同步 `core` 指针或纯生成物的 PR。

所有问题反馈和功能需求统一提交到 [nativeapi issues](https://github.com/libnativeapi/nativeapi/issues)。请注明涉及的包或绑定、版本、操作系统，并提供最小复现示例。

## 许可证

[MIT](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi/LICENSE)
