# nativeapi_flutter

Give your Flutter app a custom title bar, a tray menu and global shortcuts. This package re-exports [`nativeapi`](https://pub.dev/packages/nativeapi) and adds Flutter widgets, asset loading, `dart:ui` conversions and a multi-window bridge.

English | [简体中文](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi_flutter/README-ZH.md) · [Install](#installation) · [API reference](https://pub.dev/documentation/nativeapi_flutter/latest/)

## What can I add to my Flutter app?

### Manage windows and displays

| Feature | What you can do |
| --- | --- |
| Window controls | Resize, center, maximize or pin the [current Flutter window](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_window_example). |
| Custom title bar | Add [drag and resize areas](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_window_drag_areas_example) to a frameless window. |
| Windows 11 Snap Layouts | Show Snap Layouts when the pointer hovers over a [custom maximize button](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_window_title_bar_example). |
| Multiple windows | Use `windowing.dart` to render Flutter widgets in a [floating toolbar](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_floating_toolbar_example) or a [detached tab](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_detachable_window_example). |
| Displays | List [displays](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_display_example), read work areas and scale factors, and detect changes. |
| Windows taskbar | Show [taskbar progress](https://pub.dev/documentation/nativeapi/latest/nativeapi/WindowTaskbar-class.html), overlay an icon or add thumbnail buttons. |
| Custom views | [Draw paths and gradients](https://pub.dev/documentation/nativeapi/latest/nativeapi/CanvasView-class.html) or reuse rows in a [scrolling list](https://pub.dev/documentation/nativeapi/latest/nativeapi/VirtualList-class.html). |
| Fonts | List [installed fonts](https://pub.dev/documentation/nativeapi/latest/nativeapi/FontManager-class.html) and read the [system body font](https://pub.dev/documentation/nativeapi/latest/nativeapi/SystemTypography-class.html). |

### Integrate with the desktop

| Feature | What you can do |
| --- | --- |
| Tray icons | Add a [tray icon](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_tray_icon_example), update its tooltip and respond to clicks. |
| Context menus | Give a widget a [native context menu](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_menu_example) with checkboxes and submenus. |
| Shortcuts and keyboard | Register [global hotkeys](https://pub.dev/documentation/nativeapi/latest/nativeapi/ShortcutManager-class.html) or listen for [key presses and releases](https://pub.dev/documentation/nativeapi/latest/nativeapi/KeyboardMonitor-class.html). |
| Dialogs | [Ask for confirmation](https://pub.dev/documentation/nativeapi/latest/nativeapi/MessageDialog-class.html) or [pick files, folders and save locations](https://pub.dev/documentation/nativeapi/latest/nativeapi/FileDialog-class.html). |
| Notifications | Send [desktop notifications](https://pub.dev/documentation/nativeapi/latest/nativeapi/NotificationManager-class.html) with actions and handle clicks or dismissals. |
| Launch at login | Let users turn [automatic startup](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_launch_at_login_example) on or off. |
| Single instance | Forward launch arguments to the [running instance](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_single_instance_example) and bring its window forward. |

### Work with files, media and settings

| Feature | What you can do |
| --- | --- |
| Drag and drop | [Drag files and text](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_drag_drop_example) between a Flutter window and other apps. |
| Clipboard | [Read and write](https://pub.dev/documentation/nativeapi/latest/nativeapi/Clipboard-class.html) text, HTML, images and file paths. Watch for changes. |
| File management | [Reveal a file](https://pub.dev/documentation/nativeapi/latest/nativeapi/FileManager-class.html) in the system file manager or watch a directory for changes. |
| Screen capture | [Capture a window or display](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_screen_capture_example) as PNG or record silent MP4 video on macOS 14+ or Windows 10 version 2004+. |
| Audio capture | [Capture system audio](https://pub.dev/documentation/nativeapi/latest/nativeapi/AudioCapturer-class.html) or a single app’s output where supported. |
| Links | [Open web pages](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_url_opener_example) or receive [custom URL schemes](https://pub.dev/documentation/nativeapi/latest/nativeapi/ProtocolHandler-class.html) with host setup. |
| Preferences | Save [settings per profile](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_storage_example). Use secure storage for secrets. |

For `Clipboard` and `ShortcutManager`, see [Names shared with Flutter](#names-shared-with-flutter).

**Platform support** varies by feature. Most examples target Linux, macOS and Windows. Android and iOS support a subset of the API. Check availability before showing an action, for example with `TrayManager.instance.isSupported()`. Only store secrets when `SecureStorage.isAvailable()` returns `true`.

## Installation

Use Flutter 3.50 or later with Dart 3.14 or later.

```bash
flutter pub add nativeapi_flutter
```

## Read the packaged Flutter version

```dart
import 'package:nativeapi_flutter/nativeapi_flutter.dart';

final version = AppInfo.instance.getVersion();
final build = AppInfo.instance.getBuildNumber();
```

For a Flutter build of `2.3.4+57`, these calls return `2.3.4` and `57`. Windows uses the runner's version resource. Linux reads the bundled `data/flutter_assets/version.json` once, falling back to native values if the file is missing or invalid. The application name and identifier always come from the platform.

To use both APIs, import `package:nativeapi/nativeapi.dart` with a prefix such as `na`. Use `na.AppInfo.instance` for the original platform values.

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

This bridge uses experimental Flutter internals. The [browser tabs example](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_browser_tabs_example) shows how to enable `isWindowingEnabled` before initializing the Flutter binding.

## Start hidden on desktop

Flutter’s desktop runners show the initial window automatically at startup (after the first frame on Windows and Linux, or via `visibleAtLaunch` in `MainMenu.xib` on macOS). Hiding the window later in Dart can cause a brief flash. The example runners for [Windows](example/windows/runner/), [Linux](example/linux/runner/) and [macOS](example/macos/Runner/) check for the exact `--start-hidden` flag (stopping at `--`) and skip that initial show so the window is never mapped until shown explicitly. Without the flag they show the window as usual.

To use this in your own app, copy the runner changes for your target platforms and provide a way to reveal the window, such as a tray action or a shortcut. The flag only affects runners that implement it. To verify the hidden startup path, launch the built example binary with `--start-hidden`:

- Windows: `nativeapi_example.exe --start-hidden`
- Linux: `./nativeapi_example --start-hidden`
- macOS: `./nativeapi_example.app/Contents/MacOS/nativeapi_example --start-hidden`

In each case the process stays running without mapping a window until explicitly shown or stopped.

In a single-window app, the tray action can call the following function.

```dart
import 'package:nativeapi_flutter/nativeapi_flutter.dart';

void showMainWindow() {
  final window = WindowManager.instance.getCurrent();
  if (window == null) return;
  window.show(); // Use window.showInactive() to show without taking focus.
}
```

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
