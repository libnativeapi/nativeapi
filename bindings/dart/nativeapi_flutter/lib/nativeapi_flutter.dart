/// Flutter integration for nativeapi.
///
/// Re-exports `package:nativeapi` and adds the Flutter side: widgets, loading
/// an image from a Flutter asset, and conversions between nativeapi's value
/// types and `dart:ui`'s (`Offset`, `Size`, `Rect`, `Color`, `Brightness`).
///
/// A few nativeapi names are not re-exported because Flutter already uses
/// them: `Clipboard`, `ClipboardData`, `Brightness`, `Color`, `Display`, `EdgeInsets`, `Image`, `Size`,
/// `TextRange` and `Timer` would silently shadow `dart:async` / `dart:ui` / `package:flutter`, and `Checkbox`,
/// `ModifierKey`, `ScrollView`, `ShortcutManager`, `Slider`, `View` and `TextField`
/// would be ambiguous with Flutter's.
/// Values of those types still work through this library (the conversions
/// below, `ImageAsset.fromAsset`); to name one — the native `View` family in
/// particular — import `package:nativeapi/nativeapi.dart` with a prefix:
///
/// ```dart
/// import 'package:nativeapi/nativeapi.dart' as na;
///
/// window.setMinimumSize(const na.Size(width: 400, height: 300));
/// final field = na.TextField.create('');
/// window.contentView?.addSubview(field);
/// ```
///
/// Flutter's engine already runs its event loop. The experimental plain-Dart
/// `runNativeApp` helper belongs to `package:nativeapi/standalone.dart` and is
/// not imported by this library.
library;

export 'package:nativeapi/nativeapi.dart'
    hide
        AppInfo,
        Brightness,
        Checkbox,
        Clipboard,
        ClipboardData,
        Color,
        Display,
        EdgeInsets,
        Image,
        ModifierKey,
        ScrollView,
        ShortcutManager,
        Size,
        Slider,
        TextField,
        TextRange,
        Timer,
        View;

export 'src/app_info.dart' show AppInfo;
export 'src/conversions.dart';
export 'src/widgets/context_menu_region.dart';
export 'src/widgets/drag_out_area.dart';
export 'src/widgets/drag_to_move_area.dart';
export 'src/widgets/drag_to_resize_area.dart';
export 'src/widgets/drop_region.dart';
export 'src/widgets/image_asset.dart';
export 'src/widgets/maximize_button_area.dart';
export 'src/widgets/region_selection_overlay.dart';
