/// Tear-off panels on top of nativeapi's `WindowDragSession` and Flutter's
/// experimental multi-window API.
///
/// Kept out of `package:nativeapi_flutter/nativeapi_flutter.dart` because it
/// depends on `package:nativeapi_flutter/windowing.dart` and Flutter's
/// internal windowing libraries.
library;

export 'src/windowing/detachable/detach_controller.dart';
export 'src/windowing/detachable/detachable_widgets.dart';
export 'windowing.dart';
