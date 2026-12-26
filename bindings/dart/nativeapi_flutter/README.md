# nativeapi_flutter

Give your Flutter app a custom title bar, a tray menu and global shortcuts. This package re-exports [`nativeapi`](https://pub.dev/packages/nativeapi) and adds Flutter widgets, asset loading, `dart:ui` conversions and an experimental multi-window bridge.

English | [简体中文](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi_flutter/README-ZH.md) · [Install](#installation) · [API reference](https://pub.dev/documentation/nativeapi_flutter/latest/)

## What can I add to my Flutter app?

### Manage windows and displays

| Feature | What you can do | Example or API |
| --- | --- | --- |
| Window controls | Resize, center, maximize or pin the current Flutter window. | [Window demo](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_window_example) |
| Custom title bar | Move and resize a frameless window with `DragToMoveArea` and `DragToResizeArea`. | [Drag areas](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_window_drag_areas_example) |
| Windows 11 Snap Layouts | Wrap a custom maximize button in `MaximizeButtonArea` to show layouts on hover. | [Title bar](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_window_title_bar_example) |
| Multiple windows | Render Flutter widgets in a floating toolbar or a detached tab with experimental `windowing.dart`. | [Toolbar](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_floating_toolbar_example) · [Detachable tabs](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_detachable_window_example) |
| Displays | List displays, read work areas and scale factors, and detect display changes. | [Display demo](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_display_example) |
| Windows taskbar | Show progress, overlay an icon or add buttons to the window thumbnail. | [`WindowTaskbar`](https://pub.dev/documentation/nativeapi/latest/nativeapi/WindowTaskbar-class.html) |

### Integrate with the desktop

| Feature | What you can do | Example or API |
| --- | --- | --- |
| Tray icons | Add a status icon, update its tooltip and respond to clicks. | [Tray demo](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_tray_icon_example) |
| Context menus | Wrap a widget in `ContextMenuRegion` to show a native menu with checkboxes and submenus. | [Menu demo](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_menu_example) |
| Shortcuts and keyboard | Register global hotkeys or listen for key presses and releases. | [`ShortcutManager`](https://pub.dev/documentation/nativeapi/latest/nativeapi/ShortcutManager-class.html) · [`KeyboardMonitor`](https://pub.dev/documentation/nativeapi/latest/nativeapi/KeyboardMonitor-class.html) |
| Dialogs | Ask for confirmation, select files or folders, or choose a save location. | [`MessageDialog`](https://pub.dev/documentation/nativeapi/latest/nativeapi/MessageDialog-class.html) · [`FileDialog`](https://pub.dev/documentation/nativeapi/latest/nativeapi/FileDialog-class.html) |
| Notifications | Send a desktop notification and handle clicks on it. | [`NotificationManager`](https://pub.dev/documentation/nativeapi/latest/nativeapi/NotificationManager-class.html) |
| Launch at login | Let users turn automatic startup on or off. | [Startup demo](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_launch_at_login_example) |
| Single instance | Forward launch arguments to the running instance and bring its window forward. | [Single-instance demo](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_single_instance_example) |

### Exchange data and save settings

| Feature | What you can do | Example or API |
| --- | --- | --- |
| Drag and drop | Accept files and text with `DropRegion` or drag them into another app with `DragOutArea`. | [Drag and drop demo](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_drag_drop_example) |
| Clipboard | Read and write text, HTML, images and file paths. Watch for clipboard changes. | [`Clipboard`](https://pub.dev/documentation/nativeapi/latest/nativeapi/Clipboard-class.html) |
| Links | Open web pages in the browser. Receive custom URL schemes with host setup. | [Browser demo](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_url_opener_example) · [`ProtocolHandler`](https://pub.dev/documentation/nativeapi/latest/nativeapi/ProtocolHandler-class.html) |
| Preferences | Save settings per profile. Use secure storage for secrets only when `SecureStorage.isAvailable()` returns true. | [Storage demo](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_storage_example) |

For `Clipboard` and `ShortcutManager`, see [Names shared with Flutter](#names-shared-with-flutter).

**Platform support** varies by feature. Most examples target Linux, macOS and Windows. Android and iOS support a subset of the API. Check availability before showing an action, for example with `TrayManager.instance.isSupported()`.

### Features added after 0.6.3

These links point to `main`. The APIs below are unavailable in the 0.6.3 release.

| Feature | What you can do | Example or Dart API |
| --- | --- | --- |
| Screen capture | Capture a window or display as PNG or record silent MP4 video on macOS 14+ or Windows 10 version 2004+. | [Flutter demo](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_screen_capture_example) |
| Audio capture | Stream system output or audio from a selected app where supported. | [`AudioCapturer`](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi/lib/src/audio_capturer.dart) |
| File management | Reveal a file in the system file manager or watch a directory for changes. | [`FileManager`](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi/lib/src/file_manager.dart) |
| Fonts | List installed font families and read the system body font. | [`FontManager`](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi/lib/src/font_manager.dart) · [`SystemTypography`](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi/lib/src/system_typography.dart) |
| Custom views | Draw paths and gradients or reuse rows in a long scrolling list. | [`CanvasView`](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi/lib/src/canvas_view.dart) · [`VirtualList`](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi/lib/src/virtual_list.dart) |

## Installation

Use Flutter 3.50 or later with Dart 3.14 or later.

```bash
flutter pub add nativeapi_flutter
```

## Pin the current window

This example uses `material_ui` for the button. If your project does not include it, run `flutter pub add material_ui`. Run the code as `lib/main.dart` on a desktop and press the button to toggle always on top.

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

## Custom title bars

Wrap the whole window in `DragToResizeArea` and only the draggable part of the title bar in `DragToMoveArea`. Double-clicking that area invokes the system title-bar action.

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

The widgets default to `WindowManager.instance.getCurrent()`. Pass the target `window` explicitly if your app has several windows.

### Render Flutter in a second window

A window created with `Window.create()` has no Flutter view. To render widgets, import `package:nativeapi_flutter/windowing.dart`, create a Flutter `WindowController` and mount Flutter’s `Window` widget. Use `controller.nativeWindow` to change the title bar or pin that window. The windows share an engine and isolate.

This bridge uses experimental Flutter internals. The [browser tabs example](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_browser_tabs_example) shows how to enable `isWindowingEnabled` before initializing the Flutter binding on Flutter 3.50.

## Sizes and images

Use `toNative()` to pass Flutter sizes to a window and `toSize()` to read them back.

```dart
import 'package:flutter/widgets.dart';
import 'package:nativeapi_flutter/nativeapi_flutter.dart';

Size configureWindow(Window window) {
  window.minimumSize = const Size(400, 300).toNative();
  window.setSize(const Size(800, 600).toNative(), false);

  return window.size.toSize();
}
```

Conversions also cover `Offset`, `Rect`, `Color` and `Brightness`. To load a tray icon, declare the image under `flutter.assets` in `pubspec.yaml` and call `ImageAsset.fromAsset('assets/tray.png')`.

## Names shared with Flutter

This package omits names that conflict with Flutter, including `ShortcutManager`, `Clipboard`, `Display` and `View`. To use these types, run `flutter pub add nativeapi` and import it with a prefix.

```dart
import 'package:nativeapi/nativeapi.dart' as na;

bool canRegisterHotkeys() => na.ShortcutManager.instance.isSupported();
```

## Run an example

To try another demo, replace `flutter_tray_icon_example` with its directory name.

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
cd nativeapi
flutter pub get
cd examples/flutter_tray_icon_example
flutter run
```

## License

[MIT](LICENSE)
