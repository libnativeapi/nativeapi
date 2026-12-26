# nativeapi for Dart

Control desktop windows, add tray menus and register global shortcuts from Dart. This package works without Flutter. For Flutter apps, start with [`nativeapi_flutter`](https://pub.dev/packages/nativeapi_flutter).

English | [简体中文](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/README-ZH.md) · [Install](#installation) · [API reference](https://pub.dev/documentation/nativeapi/latest/nativeapi/)

## What can I do with nativeapi?

### Manage windows and displays

| Feature | What you can do | Example or API |
| --- | --- | --- |
| Windows | Resize the current window, keep it on top or listen for close requests. | [`WindowManager`](https://pub.dev/documentation/nativeapi/latest/nativeapi/WindowManager-class.html) · [`Window`](https://pub.dev/documentation/nativeapi/latest/nativeapi/Window-class.html) |
| Custom windows | Hide the system title bar, change the window shape or build a floating toolbar. | [Window shapes](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_shaped_window_example) · [Flutter toolbar](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_floating_toolbar_example) |
| Displays | List displays, read work areas and scale factors, and detect display changes. | [`DisplayManager`](https://pub.dev/documentation/nativeapi/latest/nativeapi/DisplayManager-class.html) |
| Windows taskbar | Show progress, overlay an icon or add buttons to the window thumbnail. | [`WindowTaskbar`](https://pub.dev/documentation/nativeapi/latest/nativeapi/WindowTaskbar-class.html) |
| Native controls | Arrange labels, buttons and text fields inside a native view. | [`View`](https://pub.dev/documentation/nativeapi/latest/nativeapi/View-class.html) · [`Button`](https://pub.dev/documentation/nativeapi/latest/nativeapi/Button-class.html) · [`TextField`](https://pub.dev/documentation/nativeapi/latest/nativeapi/TextField-class.html) |

### Integrate with the desktop

| Feature | What you can do | Example or API |
| --- | --- | --- |
| Tray icons | Add a status icon, update its tooltip and respond to clicks. | [`TrayIcon`](https://pub.dev/documentation/nativeapi/latest/nativeapi/TrayIcon-class.html) · [`TrayManager`](https://pub.dev/documentation/nativeapi/latest/nativeapi/TrayManager-class.html) |
| Menus | Build native popup menus with checkboxes, radio groups and submenus. | [`Menu`](https://pub.dev/documentation/nativeapi/latest/nativeapi/Menu-class.html) · [`MenuItem`](https://pub.dev/documentation/nativeapi/latest/nativeapi/MenuItem-class.html) |
| Shortcuts and keyboard | Register global hotkeys or listen for key presses and releases. | [`ShortcutManager`](https://pub.dev/documentation/nativeapi/latest/nativeapi/ShortcutManager-class.html) · [`KeyboardMonitor`](https://pub.dev/documentation/nativeapi/latest/nativeapi/KeyboardMonitor-class.html) |
| Dialogs | Ask for confirmation, select files or folders, or choose a save location. | [`MessageDialog`](https://pub.dev/documentation/nativeapi/latest/nativeapi/MessageDialog-class.html) · [`FileDialog`](https://pub.dev/documentation/nativeapi/latest/nativeapi/FileDialog-class.html) |
| Notifications | Send a desktop notification and handle clicks on it. | [`NotificationManager`](https://pub.dev/documentation/nativeapi/latest/nativeapi/NotificationManager-class.html) |
| Launch at login | Let users turn automatic startup on or off. | [`LaunchAtLogin`](https://pub.dev/documentation/nativeapi/latest/nativeapi/LaunchAtLogin-class.html) |
| Single instance | Forward launch arguments to the running instance and bring its window forward. | [`Application`](https://pub.dev/documentation/nativeapi/latest/nativeapi/Application-class.html) · [Second launch](https://pub.dev/documentation/nativeapi/latest/nativeapi/ApplicationSecondInstanceEvent-class.html) |
| Accessibility | Check whether macOS grants accessibility access and request it if needed. | [`AccessibilityManager`](https://pub.dev/documentation/nativeapi/latest/nativeapi/AccessibilityManager-class.html) |

### Exchange data and save settings

| Feature | What you can do | Example or API |
| --- | --- | --- |
| Drag and drop | Accept files and text from other apps or drag them out of your window. | [`DragSource`](https://pub.dev/documentation/nativeapi/latest/nativeapi/DragSource-class.html) · [`DropTarget`](https://pub.dev/documentation/nativeapi/latest/nativeapi/DropTarget-class.html) |
| Clipboard | Read and write text, HTML, images and file paths. Watch for clipboard changes. | [`Clipboard`](https://pub.dev/documentation/nativeapi/latest/nativeapi/Clipboard-class.html) |
| Links | Open web pages in the browser. Receive custom URL schemes with host setup. | [`UrlOpener`](https://pub.dev/documentation/nativeapi/latest/nativeapi/UrlOpener-class.html) · [`ProtocolHandler`](https://pub.dev/documentation/nativeapi/latest/nativeapi/ProtocolHandler-class.html) |
| Preferences | Save settings per profile. Use secure storage for secrets only when `SecureStorage.isAvailable()` returns true. | [`Preferences`](https://pub.dev/documentation/nativeapi/latest/nativeapi/Preferences-class.html) · [`SecureStorage`](https://pub.dev/documentation/nativeapi/latest/nativeapi/SecureStorage-class.html) |
| App and device info | Read the app version, OS version and CPU architecture. | [`AppInfo`](https://pub.dev/documentation/nativeapi/latest/nativeapi/AppInfo-class.html) · [`DeviceInfo`](https://pub.dev/documentation/nativeapi/latest/nativeapi/DeviceInfo-class.html) |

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

For a Dart program, use Dart 3.14 or later.

```bash
dart pub add nativeapi
```

[`cnativeapi`](https://pub.dev/packages/cnativeapi) builds the native library automatically. See its build requirements for your platform. In a Flutter app, use `flutter pub add nativeapi_flutter` for widgets, `dart:ui` conversions and the experimental multi-window bridge.

## List connected displays

Save this as `bin/displays.dart` and run `dart run bin/displays.dart` on a desktop.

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

## Event listeners

Event listeners run on the isolate that registered them, including events emitted
from a native UI thread. A listener may return a `Future<void>`; its event payload
and borrowed objects remain valid until the callback finishes. Use an owned
`EventDecision` when confirmation must continue after the callback returns.
Removing a listener skips queued callbacks that have not started; an active
callback can finish its asynchronous work. Method callback parameters retain
their documented thread requirements.

## Examples

To try the [Flutter examples](https://github.com/libnativeapi/nativeapi/tree/main/examples), clone the repository with its submodules.

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
cd nativeapi
flutter pub get
cd examples/flutter_display_example
flutter run
```

**Standalone Dart windows.** The experimental `runNativeApp()` runner in [`dart_view_example`](https://github.com/libnativeapi/nativeapi/tree/main/examples/dart_view_example) depends on Dart 3.13 VM APIs removed in Dart 3.14. It cannot run with this package’s current SDK constraint. Ordinary `package:nativeapi/nativeapi.dart` imports and Flutter apps do not use this runner.

## Contributing

Development happens in [nativeapi](https://github.com/libnativeapi/nativeapi), which holds every binding and the code generator and checks out the core library as a submodule:

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
```

Files marked `AUTO-GENERATED. DO NOT EDIT.` are generated from the C++ headers in [nativeapi](https://github.com/libnativeapi/nativeapi-core). To change the API, send a pull request there; maintainers regenerate the bindings.

Report all bugs and feature requests in [nativeapi issues](https://github.com/libnativeapi/nativeapi/issues). Include the affected package or binding, its version, your operating system, and a minimal reproduction.

## License

[MIT](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi/LICENSE)
