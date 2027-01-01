# nativeapi_flutter

给 Flutter 应用添加自定义标题栏、托盘菜单和全局快捷键。这个包重新导出 [`nativeapi`](https://pub.dev/packages/nativeapi)，并提供 Flutter 组件、资源加载、`dart:ui` 类型转换和多窗口桥接。

[English](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi_flutter/README.md) | 简体中文 · [安装](#安装) · [API 参考](https://pub.dev/documentation/nativeapi_flutter/latest/)

## 可以给 Flutter 应用添加哪些功能？

### 管理窗口和显示器

| 功能 | 可以做什么 |
| --- | --- |
| 窗口控制 | 调整[当前 Flutter 窗口](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_window_example)的大小、居中、最大化或置顶。 |
| 自定义标题栏 | 为无边框窗口添加[拖动和缩放区域](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_window_drag_areas_example)。 |
| Windows 11 贴靠布局 | 鼠标悬停在[自定义最大化按钮](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_window_title_bar_example)上时显示贴靠布局。 |
| 多窗口 | 用 `windowing.dart` 在[悬浮工具栏](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_floating_toolbar_example)或[独立标签窗口](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_detachable_window_example)中显示 Flutter 组件。 |
| 多显示器 | 列出[显示器](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_display_example)，读取可用区域和缩放比例，监听显示器变化。 |
| Windows 任务栏 | 在[任务栏](https://pub.dev/documentation/nativeapi/latest/nativeapi/WindowTaskbar-class.html)显示进度、叠加图标或添加缩略图按钮。 |
| 自定义视图 | [绘制路径和渐变](https://pub.dev/documentation/nativeapi/latest/nativeapi/CanvasView-class.html)，或在[长列表](https://pub.dev/documentation/nativeapi/latest/nativeapi/VirtualList-class.html)中复用行视图。 |
| 字体 | 列出[已安装的字体](https://pub.dev/documentation/nativeapi/latest/nativeapi/FontManager-class.html)，获取[系统正文字体](https://pub.dev/documentation/nativeapi/latest/nativeapi/SystemTypography-class.html)。 |

### 接入桌面系统

| 功能 | 可以做什么 |
| --- | --- |
| 托盘图标 | 添加[托盘图标](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_tray_icon_example)、更新提示文字并响应点击。 |
| 右键菜单 | 为组件添加带勾选项和子菜单的[原生右键菜单](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_menu_example)。 |
| 快捷键与键盘 | 注册[全局快捷键](https://pub.dev/documentation/nativeapi/latest/nativeapi/ShortcutManager-class.html)，或监听[按键按下和释放](https://pub.dev/documentation/nativeapi/latest/nativeapi/KeyboardMonitor-class.html)。 |
| 对话框 | 弹出[确认框](https://pub.dev/documentation/nativeapi/latest/nativeapi/MessageDialog-class.html)，或[选择文件、文件夹和保存位置](https://pub.dev/documentation/nativeapi/latest/nativeapi/FileDialog-class.html)。 |
| 通知 | 发送带操作按钮的[桌面通知](https://pub.dev/documentation/nativeapi/latest/nativeapi/NotificationManager-class.html)，处理点击和关闭事件。 |
| 登录自启 | 让用户开启或关闭[登录自启](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_launch_at_login_example)。 |
| 单实例 | 再次启动时把参数交给[已有实例](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_single_instance_example)，并将其窗口带到前台。 |

### 处理文件、媒体和应用设置

| 功能 | 可以做什么 |
| --- | --- |
| 拖放 | 在 Flutter 窗口与其他应用间[拖放文件和文本](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_drag_drop_example)。 |
| 剪贴板 | [读写](https://pub.dev/documentation/nativeapi/latest/nativeapi/Clipboard-class.html)文本、HTML、图片和文件路径，监听剪贴板变化。 |
| 文件管理 | 在系统文件管理器中[定位文件](https://pub.dev/documentation/nativeapi/latest/nativeapi/FileManager-class.html)，或监听目录变化。 |
| 截图与录屏 | 在 macOS 14+ 或 Windows 10 2004 及以上版本[截取窗口或屏幕](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_screen_capture_example)，保存为 PNG 或录制无声 MP4。 |
| 音频采集 | [采集系统音频](https://pub.dev/documentation/nativeapi/latest/nativeapi/AudioCapturer-class.html)，部分平台还可单独采集指定应用的声音。 |
| 链接处理 | 在浏览器中[打开网页](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_url_opener_example)，配置宿主后还可接收[自定义协议链接](https://pub.dev/documentation/nativeapi/latest/nativeapi/ProtocolHandler-class.html)。 |
| 偏好设置 | 按用户配置[保存设置](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_storage_example)。用安全存储保存敏感信息。 |

使用 `Clipboard` 和 `ShortcutManager` 时，请参阅[与 Flutter 重名的类型](#与-flutter-重名的类型)。

**平台支持因功能而异。** 大多数示例面向 Linux、macOS 和 Windows，Android 和 iOS 支持部分 API。显示操作入口前可以先检查可用性，例如调用 `TrayManager.instance.isSupported()`。保存敏感信息前，请确认 `SecureStorage.isAvailable()` 返回 `true`。

## 安装

需要 Flutter 3.50 或更高版本及 Dart 3.14 或更高版本。

```bash
flutter pub add nativeapi_flutter
```

## 读取 Flutter 构建版本

```dart
import 'package:nativeapi_flutter/nativeapi_flutter.dart';

final version = AppInfo.instance.getVersion();
final build = AppInfo.instance.getBuildNumber();
```

以 `2.3.4+57` 为例，两个方法分别返回 `2.3.4` 和 `57`。Windows 读取 Runner 的版本资源。Linux 首次查询时读取随应用打包的 `data/flutter_assets/version.json`，文件缺失或无效时回退到原生值。应用名称和标识符始终由平台提供。

同时使用两个包时，请给 `package:nativeapi/nativeapi.dart` 设置导入前缀，例如 `na`。使用 `na.AppInfo.instance` 可以读取平台原始值。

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

桥接依赖 Flutter 的实验性内部接口。[浏览器标签页示例](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_browser_tabs_example)演示了如何在初始化 Flutter binding 前开启 `isWindowingEnabled`。

## 在桌面端隐藏启动

Flutter 的桌面端 Runner 会在启动时自动显示初始窗口（Windows 和 Linux 在首帧完成后显示，macOS 通过 `MainMenu.xib` 中的 `visibleAtLaunch` 显示）。等到 Dart 侧再隐藏时，窗口可能会先闪一下。[Windows](example/windows/runner/)、[Linux](example/linux/runner/) 和 [macOS](example/macos/Runner/) 的示例 Runner 都会检查精确参数 `--start-hidden`（遇到 `--` 时停止解析），命中时跳过首次显示，使窗口在显式显示前不会被映射；省略该参数时保持默认显示行为。

在自己的应用中使用时，请一并移植对应平台的 Runner 改动，并提供托盘菜单或快捷键等显示入口。只有实现了这个参数的 Runner 才会响应它。可使用构建后的示例可执行文件验证隐藏启动：

- Windows：`nativeapi_example.exe --start-hidden`
- Linux：`./nativeapi_example --start-hidden`
- macOS：`./nativeapi_example.app/Contents/MacOS/nativeapi_example --start-hidden`

在以上平台上，示例进程都会在后台运行且不显示初始窗口，直到显式显示窗口或停止进程。

单窗口应用的托盘菜单可以调用以下函数。

```dart
import 'package:nativeapi_flutter/nativeapi_flutter.dart';

void showMainWindow() {
  final window = WindowManager.instance.getCurrent();
  if (window == null) return;
  window.show(); // 如果不想抢占焦点，可改用 window.showInactive()。
}
```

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
