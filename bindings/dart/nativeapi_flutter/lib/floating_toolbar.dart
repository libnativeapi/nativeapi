/// Opt-in floating toolbar support for multi-window Flutter desktop apps.
///
/// Provides [FloatingToolbarController], [FloatingToolbarConfig],
/// [computeFloatingToolbarPosition], and [canPlaceFloatingToolbarWindows] for
/// configuring a secondary native window as a frameless floating toolbar that
/// attaches to and follows a parent window.
library;

export 'src/windowing/floating_toolbar/floating_toolbar_config.dart';
export 'src/windowing/floating_toolbar/floating_toolbar_controller.dart';
export 'src/windowing/floating_toolbar/floating_toolbar_placement.dart';
export 'src/windowing/floating_toolbar/floating_toolbar_platform.dart'
    if (dart.library.js_interop) 'src/windowing/floating_toolbar/floating_toolbar_platform_web.dart';
