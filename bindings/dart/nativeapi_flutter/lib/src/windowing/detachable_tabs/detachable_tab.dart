// ignore_for_file: invalid_use_of_internal_member, implementation_imports

import 'package:flutter/src/widgets/_window.dart' as fw;
import 'package:flutter/widgets.dart';
import 'package:nativeapi/nativeapi.dart' as na;

/// One detachable tab carrying arbitrary caller-defined [data].
///
/// Its page is always built under [pageKey], so the page keeps its `State`
/// when reparented into whichever window the tab ends up in.
class DetachableTab<T> {
  DetachableTab({
    required this.data,
    GlobalKey? pageKey,
    String? debugLabel,
  }) : pageKey =
           pageKey ?? GlobalKey(debugLabel: debugLabel ?? 'DetachableTab');

  /// Arbitrary caller state associated with this tab.
  final T data;

  /// Stable [GlobalKey] used to reparent this tab's page subtree across
  /// windows without rebuilding its `State`.
  final GlobalKey pageKey;
}

/// A window hosting a tab strip and the pages of its [tabs].
class DetachableTabWindow<T> {
  DetachableTabWindow({
    required this.controller,
    required this.tabs,
    required this.activeTab,
    this.nativeWindow,
  });

  final fw.WindowController controller;
  final List<DetachableTab<T>> tabs;
  DetachableTab<T> activeTab;
  na.Window? nativeWindow;

  /// Attached to the tab strip so its screen rect can be computed.
  final GlobalKey stripKey = GlobalKey(debugLabel: 'TabStrip');

  int get viewId => controller.rootView.viewId;
}
