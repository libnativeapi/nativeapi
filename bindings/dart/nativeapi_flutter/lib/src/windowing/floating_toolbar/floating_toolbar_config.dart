import 'dart:ui' show Color, Size;

import 'package:nativeapi/nativeapi.dart' as na;

import '../../conversions.dart';

/// Configuration for a floating toolbar native window.
class FloatingToolbarConfig {
  /// Creates a floating toolbar configuration.
  const FloatingToolbarConfig({
    this.contentSize,
    this.gap = 10,
    this.clampToWorkArea = true,
    this.titleBarStyle = na.TitleBarStyle.hidden,
    this.backgroundColor = const Color(0x00000000),
    this.hasShadow = false,
    this.isResizable = false,
    this.isMovable = false,
    this.isVisibleInTaskbar = false,
  });

  /// Logical content size applied to the toolbar window after hiding the title
  /// bar. When `null`, the existing content size is left unchanged.
  final Size? contentSize;

  /// Vertical gap in logical pixels between the bottom of the toolbar and the
  /// top edge of the parent window.
  final double gap;

  /// Whether to clamp the computed toolbar position within the display work
  /// area when available.
  final bool clampToWorkArea;

  /// Title bar style applied to the toolbar window.
  final na.TitleBarStyle titleBarStyle;

  /// Background color applied to the toolbar window.
  final Color backgroundColor;

  /// Whether the native toolbar window casts a system shadow.
  final bool hasShadow;

  /// Whether the user can resize the toolbar window.
  final bool isResizable;

  /// Whether the user can move the toolbar window by dragging its frame.
  final bool isMovable;

  /// Whether the toolbar window appears in the OS taskbar or window switcher.
  final bool isVisibleInTaskbar;
}

/// Applies [config] to [toolbar] so it behaves as a frameless floating toolbar.
void configureFloatingToolbarWindow(
  na.Window toolbar,
  FloatingToolbarConfig config,
) {
  toolbar.titleBarStyle = config.titleBarStyle;
  toolbar.backgroundColor = config.backgroundColor.toNative();
  toolbar.hasShadow = config.hasShadow;
  toolbar.isResizable = config.isResizable;
  toolbar.isMovable = config.isMovable;
  toolbar.isVisibleInTaskbar = config.isVisibleInTaskbar;
  final contentSize = config.contentSize;
  if (contentSize != null) {
    toolbar.contentSize = contentSize.toNative();
  }
}
