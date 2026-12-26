# nativeapi_flutter

给 Flutter 应用添加自定义标题栏、托盘菜单和全局快捷键。这个包重新导出 [`nativeapi`](https://pub.dev/packages/nativeapi)，并提供 Flutter 组件、资源加载、`dart:ui` 类型转换和实验性多窗口桥接。

[English](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi_flutter/README.md) | 简体中文 · [安装](#安装) · [API 参考](https://pub.dev/documentation/nativeapi_flutter/latest/)

## 可以给 Flutter 应用添加哪些功能？

### 管理窗口和显示器

| 功能 | 可以做什么 | 示例或 API |
| --- | --- | --- |
| 窗口控制 | 调整当前 Flutter 窗口的大小、居中、最大化或置顶。 | [窗口示例](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_window_example) |
| 自定义标题栏 | 用 `DragToMoveArea` 和 `DragToResizeArea` 拖动无边框窗口、调整大小。 | [拖动区域](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_window_drag_areas_example) |
| Windows 11 贴靠布局 | 用 `MaximizeButtonArea` 包裹自定义最大化按钮，鼠标悬停时显示贴靠布局。 | [标题栏示例](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_window_title_bar_example) |
| 多窗口 | 通过实验性的 `windowing.dart` 在悬浮工具栏或独立标签窗口中显示 Flutter 组件。 | [工具栏](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_floating_toolbar_example) · [标签分离](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_detachable_window_example) |
| 多显示器 | 列出显示器，读取可用区域和缩放比例，监听显示器变化。 | [显示器示例](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_display_example) |
| Windows 任务栏 | 显示进度、叠加图标，或在窗口缩略图上添加按钮。 | [`WindowTaskbar`](https://pub.dev/documentation/nativeapi/latest/nativeapi/WindowTaskbar-class.html) |

### 接入桌面系统

| 功能 | 可以做什么 | 示例或 API |
| --- | --- | --- |
| 托盘图标 | 创建托盘图标、更新提示文字并响应点击。 | [托盘示例](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_tray_icon_example) |
| 右键菜单 | 用 `ContextMenuRegion` 为组件添加带勾选项和子菜单的原生右键菜单。 | [菜单示例](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_menu_example) |
| 快捷键与键盘 | 注册全局快捷键，或监听按键按下和释放。 | [`ShortcutManager`](https://pub.dev/documentation/nativeapi/latest/nativeapi/ShortcutManager-class.html) · [`KeyboardMonitor`](https://pub.dev/documentation/nativeapi/latest/nativeapi/KeyboardMonitor-class.html) |
| 对话框 | 弹出确认框，选择文件、文件夹或保存位置。 | [`MessageDialog`](https://pub.dev/documentation/nativeapi/latest/nativeapi/MessageDialog-class.html) · [`FileDialog`](https://pub.dev/documentation/nativeapi/latest/nativeapi/FileDialog-class.html) |
| 通知 | 发送桌面通知并处理用户点击。 | [`NotificationManager`](https://pub.dev/documentation/nativeapi/latest/nativeapi/NotificationManager-class.html) |
| 登录自启 | 让用户开启或关闭登录时自动启动。 | [自启示例](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_launch_at_login_example) |
| 单实例 | 再次启动时把参数交给已有实例，并将其窗口带到前台。 | [单实例示例](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_single_instance_example) |

### 交换数据与保存设置

| 功能 | 可以做什么 | 示例或 API |
| --- | --- | --- |
| 拖放 | 用 `DropRegion` 接收文件和文本，用 `DragOutArea` 把它们拖到其他应用。 | [拖放示例](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_drag_drop_example) |
| 剪贴板 | 读写文本、HTML、图片和文件路径，监听剪贴板变化。 | [`Clipboard`](https://pub.dev/documentation/nativeapi/latest/nativeapi/Clipboard-class.html) |
| 链接处理 | 在浏览器中打开网页，配置宿主后还可接收自定义协议链接。 | [打开网页](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_url_opener_example) · [`ProtocolHandler`](https://pub.dev/documentation/nativeapi/latest/nativeapi/ProtocolHandler-class.html) |
| 偏好设置 | 按用户配置保存设置。仅当 `SecureStorage.isAvailable()` 返回 `true` 时才可用安全存储保存敏感信息。 | [存储示例](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_storage_example) |

使用 `Clipboard` 和 `ShortcutManager` 时，请参阅[与 Flutter 重名的类型](#与-flutter-重名的类型)。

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

需要 Flutter 3.50 或更高版本及 Dart 3.14 或更高版本。

```bash
flutter pub add nativeapi_flutter
```

## 切换窗口置顶

示例中的按钮来自 `material_ui`。如果项目中还没有这个依赖，请先执行 `flutter pub add material_ui`。将以下代码放到桌面应用的 `lib/main.dart` 中运行。点击按钮即可切换窗口置顶状态。

```dart
import 'package:material_ui/material_ui.dart';
import 'package:nativeapi_flutter/nativeapi_flutter.dart' as na;

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: FilledButton(
            onPressed: () {
              final window = na.WindowManager.instance.getCurrent();
              if (window == null) return;
              window.isAlwaysOnTop = !window.isAlwaysOnTop;
            },
            child: const Text('Toggle always on top'),
          ),
        ),
      ),
    ),
  );
}
```

## 自定义标题栏

用 `DragToResizeArea` 包裹整个窗口，用 `DragToMoveArea` 包裹标题栏中允许拖动的区域。双击该区域会触发系统标题栏的双击操作。

```dart
import 'package:flutter/widgets.dart';
import 'package:nativeapi_flutter/nativeapi_flutter.dart';

Widget windowContent(Widget body, {Window? window}) {
  return DragToResizeArea(
    window: window,
    child: Column(
      children: [
        DragToMoveArea(
          window: window,
          child: const SizedBox(height: 40, child: Center(child: Text('My app'))),
        ),
        Expanded(child: body),
      ],
    ),
  );
}
```

这些组件默认使用 `WindowManager.instance.getCurrent()`。如果应用有多个窗口，请明确传入目标 `window`。

### 在第二个窗口中渲染 Flutter 组件

用 `Window.create()` 创建的窗口不含 Flutter 视图。要渲染组件，请导入 `package:nativeapi_flutter/windowing.dart`，创建 Flutter 的 `WindowController`，再将 Flutter 的 `Window` 组件加入组件树。可通过 `controller.nativeWindow` 修改标题栏或置顶该窗口。多个窗口共享同一个引擎和 isolate。

桥接依赖 Flutter 的实验性内部接口。[浏览器标签页示例](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_browser_tabs_example) 演示了在 Flutter 3.50 上如何在初始化 Flutter binding 前开启 `isWindowingEnabled`。

## 尺寸和图片

用 `toNative()` 把 Flutter 的尺寸传给窗口，用 `toSize()` 把读取的值转回 Flutter 类型。

```dart
import 'package:flutter/widgets.dart';
import 'package:nativeapi_flutter/nativeapi_flutter.dart';

Size configureWindow(Window window) {
  window.minimumSize = const Size(400, 300).toNative();
  window.setSize(const Size(800, 600).toNative(), false);

  return window.size.toSize();
}
```

同样可以转换 `Offset`、`Rect`、`Color` 和 `Brightness`。要加载托盘图标，请在 `pubspec.yaml` 的 `flutter.assets` 中声明图片，再调用 `ImageAsset.fromAsset('assets/tray.png')`。

## 与 Flutter 重名的类型

这个包不会重新导出与 Flutter 重名的类型，例如 `ShortcutManager`、`Clipboard`、`Display` 和 `View`。需要使用这些类型时，请执行 `flutter pub add nativeapi`，然后用前缀导入。

```dart
import 'package:nativeapi/nativeapi.dart' as na;

bool canRegisterHotkeys() => na.ShortcutManager.instance.isSupported();
```

## 运行示例

要运行其他示例，把 `flutter_tray_icon_example` 换成对应的目录名即可。

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
cd nativeapi
flutter pub get
cd examples/flutter_tray_icon_example
flutter run
```

## 许可证

[MIT](LICENSE)
