# nativeapi for Dart

Control desktop windows, add tray menus and register global shortcuts from Dart. This package works without Flutter. For Flutter apps, start with [`nativeapi_flutter`](https://pub.dev/packages/nativeapi_flutter).

English | [简体中文](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/README-ZH.md) · [Install](#installation) · [API reference](https://pub.dev/documentation/nativeapi/latest/nativeapi/)

## What can I do with nativeapi?

### Manage windows and displays

| Feature | What you can do |
| --- | --- |
| Windows | Get the [current window](https://pub.dev/documentation/nativeapi/latest/nativeapi/WindowManager-class.html), then [resize it](https://pub.dev/documentation/nativeapi/latest/nativeapi/Window-class.html), keep it on top or handle close requests. |
| Custom windows | Hide the title bar, [change the window shape](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_shaped_window_example) or add a [floating Flutter toolbar](https://github.com/libnativeapi/nativeapi/tree/main/examples/flutter_floating_toolbar_example). |
| Displays | List [displays](https://pub.dev/documentation/nativeapi/latest/nativeapi/DisplayManager-class.html), read work areas and scale factors, and detect changes. |
| Windows taskbar | Show [taskbar progress](https://pub.dev/documentation/nativeapi/latest/nativeapi/WindowTaskbar-class.html), overlay an icon or add thumbnail buttons. |
| Native controls | Arrange labels, [buttons](https://pub.dev/documentation/nativeapi/latest/nativeapi/Button-class.html) and [text fields](https://pub.dev/documentation/nativeapi/latest/nativeapi/TextField-class.html) in a [native view](https://pub.dev/documentation/nativeapi/latest/nativeapi/View-class.html). |
| Custom views | [Draw paths and gradients](https://pub.dev/documentation/nativeapi/latest/nativeapi/CanvasView-class.html) or reuse rows in a [scrolling list](https://pub.dev/documentation/nativeapi/latest/nativeapi/VirtualList-class.html). |
| Fonts | List [installed fonts](https://pub.dev/documentation/nativeapi/latest/nativeapi/FontManager-class.html) and read the [system body font](https://pub.dev/documentation/nativeapi/latest/nativeapi/SystemTypography-class.html). |

### Integrate with the desktop

| Feature | What you can do |
| --- | --- |
| Tray icons | [Check tray support](https://pub.dev/documentation/nativeapi/latest/nativeapi/TrayManager-class.html), update a [tray icon](https://pub.dev/documentation/nativeapi/latest/nativeapi/TrayIcon-class.html) and its tooltip, and handle clicks. |
| Menus | Build [popup menus](https://pub.dev/documentation/nativeapi/latest/nativeapi/Menu-class.html) with [checkboxes, radio groups and submenus](https://pub.dev/documentation/nativeapi/latest/nativeapi/MenuItem-class.html). |
| Shortcuts and keyboard | Register [global hotkeys](https://pub.dev/documentation/nativeapi/latest/nativeapi/ShortcutManager-class.html) or listen for [key presses and releases](https://pub.dev/documentation/nativeapi/latest/nativeapi/KeyboardMonitor-class.html). |
| Dialogs | [Ask for confirmation](https://pub.dev/documentation/nativeapi/latest/nativeapi/MessageDialog-class.html) or [pick files, folders and save locations](https://pub.dev/documentation/nativeapi/latest/nativeapi/FileDialog-class.html). |
| Notifications | Send [desktop notifications](https://pub.dev/documentation/nativeapi/latest/nativeapi/NotificationManager-class.html) with actions and handle clicks or dismissals. |
| Launch at login | Let users turn [automatic startup](https://pub.dev/documentation/nativeapi/latest/nativeapi/LaunchAtLogin-class.html) on or off. |
| Single instance | Forward arguments to the [running instance](https://pub.dev/documentation/nativeapi/latest/nativeapi/Application-class.html) and bring its window forward on [second launch](https://pub.dev/documentation/nativeapi/latest/nativeapi/ApplicationSecondInstanceEvent-class.html). |
| Accessibility | Check [macOS permissions](https://pub.dev/documentation/nativeapi/latest/nativeapi/AccessibilityManager-class.html), read display preferences and announce changes. |

### Work with files, media and settings

| Feature | What you can do |
| --- | --- |
| Drag and drop | [Drag files and text out](https://pub.dev/documentation/nativeapi/latest/nativeapi/DragSource-class.html) of your window or [accept drops](https://pub.dev/documentation/nativeapi/latest/nativeapi/DropTarget-class.html) from other apps. |
| Clipboard | [Read and write](https://pub.dev/documentation/nativeapi/latest/nativeapi/Clipboard-class.html) text, HTML, images and file paths. Watch for changes. |
| File management | [Reveal a file](https://pub.dev/documentation/nativeapi/latest/nativeapi/FileManager-class.html) in the system file manager or watch a directory for changes. |
| Screen capture | [Capture PNGs](https://pub.dev/documentation/nativeapi/latest/nativeapi/ScreenCapturer-class.html) or [record silent MP4s](https://pub.dev/documentation/nativeapi/latest/nativeapi/ScreenRecorder-class.html) of a window or display on macOS 14+ or Windows 10 version 2004+. |
| Audio capture | [Capture system audio](https://pub.dev/documentation/nativeapi/latest/nativeapi/AudioCapturer-class.html) or a single app’s output where supported. |
| Links | [Open web pages](https://pub.dev/documentation/nativeapi/latest/nativeapi/UrlOpener-class.html) or receive [custom URL schemes](https://pub.dev/documentation/nativeapi/latest/nativeapi/ProtocolHandler-class.html) with host setup. |
| Preferences | Save [settings per profile](https://pub.dev/documentation/nativeapi/latest/nativeapi/Preferences-class.html). Use [secure storage](https://pub.dev/documentation/nativeapi/latest/nativeapi/SecureStorage-class.html) for secrets. |
| App and device info | Read the [app version](https://pub.dev/documentation/nativeapi/latest/nativeapi/AppInfo-class.html) and [OS version and CPU architecture](https://pub.dev/documentation/nativeapi/latest/nativeapi/DeviceInfo-class.html). |

**Platform support** varies by feature. Most examples target Linux, macOS and Windows. Android and iOS support a subset of the API. Check availability before showing an action, for example with `TrayManager.instance.isSupported()`. Only store secrets when `SecureStorage.isAvailable()` returns `true`.

## Installation

Use Dart 3.14 or later. Import `package:nativeapi/nativeapi.dart` for the supported API. The separate `standalone.dart` runner is incompatible with Dart 3.14.

```bash
dart pub add nativeapi
```

[`cnativeapi`](https://pub.dev/packages/cnativeapi) builds the native library automatically. See its build requirements for your platform. In a Flutter app, use `flutter pub add nativeapi_flutter` for widgets, `dart:ui` conversions and the multi-window bridge.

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

Opening a menu can send a `MenuItemValidatingEvent` to each item so the app
can update its state. Filter the event type before running a command, including
when the menu opens from a tray icon.

```dart
final listenerId = menuItem.addListener((event) {
  if (event is! MenuItemClickedEvent) return;
  openSettings();
});
```

## Examples

To try the [Flutter examples](https://github.com/libnativeapi/nativeapi/tree/main/examples), clone the repository with its submodules.

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
cd nativeapi
flutter pub get
cd examples/flutter_display_example
flutter run
```

## Contributing

Development happens in [nativeapi](https://github.com/libnativeapi/nativeapi), which holds every binding and the code generator and checks out the core library as a submodule:

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
```

Files marked `AUTO-GENERATED. DO NOT EDIT.` are generated from the C++ headers in [nativeapi-core](https://github.com/libnativeapi/nativeapi-core). To change the C++ API or platform implementations, open a pull request **only** in [nativeapi-core](https://github.com/libnativeapi/nativeapi-core) — maintainers will regenerate and sync the main repository after merge. Do **not** open pull requests in `libnativeapi/nativeapi` that only bump the `core` submodule pointer or update generated binding/reference files; only open a PR in the main repo if you modified hand-written (non-generated) code under `bindings/`, `tools/codegen/`, `specs/`, `examples/`, or `website/`.

Report all bugs and feature requests in [nativeapi issues](https://github.com/libnativeapi/nativeapi/issues). Include the affected package or binding, its version, your operating system, and a minimal reproduction.

## License

[MIT](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/nativeapi/LICENSE)
