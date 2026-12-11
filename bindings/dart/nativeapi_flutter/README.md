# nativeapi_flutter

Flutter integration for [nativeapi](https://pub.dev/packages/nativeapi): unified access to native system APIs — windows, tray icons, menus, displays, keyboard, dialogs, storage and more.

`nativeapi` itself is plain Dart. This package is what a Flutter app depends on: it re-exports `nativeapi` and adds

- widgets: `DragToMoveArea`, `DragToResizeArea`, `DragOutArea`, `DropRegion`, `ContextMenuRegion`, `MaximizeButtonArea`;
- `ImageAsset.fromAsset()`, loading a nativeapi `Image` from a Flutter asset;
- conversions between nativeapi's value types and `dart:ui`'s: `point.toOffset()`, `size.toSize()`, `rectangle.toRect()`, `color.toColor()`, and `toNative()` on `Offset`, `Size`, `Rect`, `Color` and `Brightness`;
- `package:nativeapi_flutter/windowing.dart`, which bridges Flutter's experimental multi-window API to nativeapi windows.

See the [API reference on pub.dev](https://pub.dev/documentation/nativeapi_flutter/latest/) for full documentation of every exported class, widget, extension, and callback.

## Installation

```bash
flutter pub add nativeapi_flutter
```

```dart
import 'package:flutter/widgets.dart';
import 'package:nativeapi_flutter/nativeapi_flutter.dart';

final window = WindowManager.instance.getCurrent();
window?.contentSize = const Size(800, 600).toNative();
final Rect bounds = window!.bounds.toRect();
```

## Passing a `Window` to widgets

Window widgets such as `DragToMoveArea`, `DragToResizeArea`, `DragOutArea`, `DropRegion`, and `MaximizeButtonArea` default to `WindowManager.instance.getCurrent()` when `window` is omitted. In multi-window apps — or whenever you already hold a `Window` handle — pass `window` explicitly so interactions always target the right window:

```dart
import 'package:flutter/widgets.dart';
import 'package:nativeapi_flutter/nativeapi_flutter.dart';

class CustomTitleBar extends StatefulWidget {
  const CustomTitleBar({super.key});

  @override
  State<CustomTitleBar> createState() => _CustomTitleBarState();
}

class _CustomTitleBarState extends State<CustomTitleBar> {
  // In a multi-window app, use `controller.nativeWindow` from
  // `package:nativeapi_flutter/windowing.dart` instead.
  final Window? _window = WindowManager.instance.getCurrent();

  @override
  Widget build(BuildContext context) {
    return DragToMoveArea(
      window: _window,
      child: const SizedBox(
        height: 40,
        child: Center(child: Text('My App')),
      ),
    );
  }
}
```

## Size conversions

Flutter's `Size` and nativeapi's `Size` are different types. Use `toNative()` when passing a Flutter size to nativeapi, and `toSize()` when reading a nativeapi size into Flutter:

```dart
import 'package:flutter/widgets.dart';
import 'package:nativeapi_flutter/nativeapi_flutter.dart';

Size configureWindow(Window window) {
  // Flutter Size -> nativeapi Size.
  window.minimumSize = const Size(400, 300).toNative();
  window.setSize(const Size(800, 600).toNative(), false);

  // nativeapi Size -> Flutter Size.
  return window.size.toSize();
}
```

The same conversions apply to `contentSize` and `maximumSize`. Both extensions are exported by `nativeapi_flutter`; no direct dependency on or import of `nativeapi` is needed for these conversions.

## Native type names

The nativeapi names that Flutter already uses are not re-exported: `Brightness`, `Clipboard`, `ClipboardData`, `Color`, `Display`, `EdgeInsets`, `Image`, `Size` and `TextRange` would shadow `dart:ui` / `package:flutter`, and `Checkbox`, `ModifierKey`, `ScrollView`, `ShortcutManager`, `Slider`, `TextField` and `View` would be ambiguous. To name one of them, also depend on `nativeapi` and import it with a prefix:

```dart
import 'package:nativeapi/nativeapi.dart' as na;

final List<na.Display> displays = DisplayManager.instance.getAll();
```

## License

[MIT](LICENSE)
