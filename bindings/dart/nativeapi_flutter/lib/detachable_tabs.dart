/// Reusable Chrome-style detachable tab drag/layout controller and tab model
/// built on Flutter's experimental multi-window API and nativeapi's
/// `WindowDragSession`.
///
/// Kept as a separate opt-in library alongside `package:nativeapi_flutter/windowing.dart`
/// because it imports Flutter's internal windowing libraries.
library;

export 'src/windowing/detachable_tabs/detachable_tab.dart';
export 'src/windowing/detachable_tabs/detachable_tabs_controller.dart';
export 'src/windowing/detachable_tabs/native_drag_detector.dart';
export 'src/windowing/detachable_tabs/tab_layout.dart';
