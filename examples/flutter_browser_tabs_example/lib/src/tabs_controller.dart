import 'dart:ui' show VoidCallback;

import 'package:nativeapi_flutter/detachable_tabs.dart';

/// Demo-specific state carried by each [BrowserTab].
class BrowserTabData {
  const BrowserTabData({
    required this.id,
    required this.title,
    required this.hue,
  });

  final int id;
  final String title;

  /// Which of the theme's colour ramps marks this tab (see `tabColor`), so
  /// the marker follows the theme instead of carrying a colour of its own.
  final int hue;
}

typedef BrowserTab = DetachableTab<BrowserTabData>;
typedef BrowserWindow = DetachableTabWindow<BrowserTabData>;
typedef TabsController = DetachableTabsController<BrowserTabData>;

/// Creates a [TabsController] configured with the demo's tab factory and
/// window title.
TabsController createBrowserTabsController({
  required VoidCallback onLastWindowClosed,
}) {
  var nextTabId = 1;
  return TabsController(
    onLastWindowClosed: onLastWindowClosed,
    windowTitle: 'Browser',
    tabFactory: () {
      final id = nextTabId++;
      return BrowserTab(
        data: BrowserTabData(id: id, title: 'Tab $id', hue: id - 1),
        debugLabel: 'BrowserTab($id)',
      );
    },
  );
}
