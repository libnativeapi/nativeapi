// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'foundation/geometry.dart';
import 'view.dart';
import 'unsupported.dart';

/// Scrollable viewport hosting an explicitly sized content canvas.
///
/// Add scrolled child views to GetContentView() and set the total scrollable extent via SetContentSize(). Non-scrolling axes never expand the parent container. Scroll change notifications are attached lazily only while a listener or SetScrolledHandler() callback is installed.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - AppKit NSScrollView with flipped document view
/// - Windows: ✅ Fully supported - WinUI 3 ScrollViewer + Canvas, or Win32 scroll container
/// - Linux: ✅ Fully supported - GTK GtkScrolledWindow (GTK_POLICY_EXTERNAL on disabled axis, propagate_natural_width/height disabled) + GtkFixed content canvas
/// - Android: ❌ Not applicable - Stores state only
/// - iOS: ❌ Not applicable - Stores state only
/// - OpenHarmony: ❌ Not supported - Stores state only
class ScrollView extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  ScrollView.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  ScrollView.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a vertically scrollable ScrollView with default indicators.
  ///
  /// Returns `null` if the native side failed.
  static ScrollView? create() => unsupported();

  /// Gets the internal content canvas view that hosts scrolled children.
  ///
  /// Its frame is managed by SetContentSize(). Add child views to this canvas rather than directly to the ScrollView viewport.
  ///
  /// Returns: The owned content canvas view.
  View? get contentView => unsupported();

  /// Sets the logical size of the internal scrollable content canvas.
  ///
  /// - `value`: Content width and height in logical points (clamped &gt;= 0).
  set contentSize(Size value) => unsupported();

  /// Gets the logical size of the internal scrollable content canvas.
  ///
  /// Returns: Content size in logical points.
  Size get contentSize => unsupported();

  /// Enables or disables horizontal and vertical scrolling independently.
  ///
  /// - `horizontal`: true to allow horizontal scrolling.
  /// - `vertical`: true to allow vertical scrolling.
  void setScrollAxes(bool horizontal, bool vertical) => unsupported();

  /// Checks if horizontal scrolling is enabled.
  ///
  /// Returns: true if horizontal scrolling is enabled.
  bool get isHorizontalScrollEnabled => unsupported();

  /// Checks if vertical scrolling is enabled.
  ///
  /// Returns: true if vertical scrolling is enabled.
  bool get isVerticalScrollEnabled => unsupported();

  /// Sets whether scrollbars / scroll indicators are visible.
  ///
  /// - `value`: true to show indicators on enabled axes, false to hide them.
  set showsScrollIndicators(bool value) => unsupported();

  /// Gets whether scroll indicators are configured to be shown.
  ///
  /// Returns: true if indicators are shown.
  bool get showsScrollIndicators => unsupported();

  /// Programmatically scrolls to a logical offset from top-left.
  ///
  /// - `offset`: Desired scroll offset in logical points (clamped to scrollable bounds).
  /// - `animated`: true to animate the scroll transition where supported.
  void setScrollOffset(Point offset, bool animated) => unsupported();

  /// Gets the current scroll offset from the content canvas top-left.
  ///
  /// Returns: Current scroll offset in logical points.
  Point get scrollOffset => unsupported();

  /// Sets a callback invoked when the scroll offset changes.
  ///
  /// Passing std::nullopt (when no ScrollViewScrolledEvent listeners are registered) detaches the native scroll observer for zero per-frame overhead.
  ///
  /// - `handler`: Callback receiving (offset_x, offset_y), or std::nullopt to clear.
  void setScrolledHandler(void Function(double, double)? handler) =>
      unsupported();
}
