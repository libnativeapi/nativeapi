// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/geometry.dart';
import 'view.dart';

import 'shared_types.dart';
import 'callbacks.dart';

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
  static ScrollView? create() {
    final handle = c.native_scroll_view_create();
    if (handle == 0) return null;
    return ScrollView.fromHandle(handle);
  }

  /// Gets the internal content canvas view that hosts scrolled children.
  ///
  /// Its frame is managed by SetContentSize(). Add child views to this canvas rather than directly to the ScrollView viewport.
  ///
  /// Returns: The owned content canvas view.
  View? get contentView {
    final handle = c.native_scroll_view_get_content_view(nativeHandle);
    if (handle == 0) return null;
    return View.fromHandle(handle);
  }

  /// Sets the logical size of the internal scrollable content canvas.
  ///
  /// - `value`: Content width and height in logical points (clamped &gt;= 0).
  set contentSize(Size value) {
    final valuePointer = value.allocNative();
    c.native_scroll_view_set_content_size(nativeHandle, valuePointer.ref);
    Size.freeNative(valuePointer);
  }

  /// Gets the logical size of the internal scrollable content canvas.
  ///
  /// Returns: Content size in logical points.
  Size get contentSize {
    final raw = c.native_scroll_view_get_content_size(nativeHandle);
    return Size.fromNative(raw);
  }

  /// Enables or disables horizontal and vertical scrolling independently.
  ///
  /// - `horizontal`: true to allow horizontal scrolling.
  /// - `vertical`: true to allow vertical scrolling.
  void setScrollAxes(bool horizontal, bool vertical) {
    c.native_scroll_view_set_scroll_axes(nativeHandle, horizontal, vertical);
  }

  /// Checks if horizontal scrolling is enabled.
  ///
  /// Returns: true if horizontal scrolling is enabled.
  bool get isHorizontalScrollEnabled {
    return c.native_scroll_view_is_horizontal_scroll_enabled(nativeHandle);
  }

  /// Checks if vertical scrolling is enabled.
  ///
  /// Returns: true if vertical scrolling is enabled.
  bool get isVerticalScrollEnabled {
    return c.native_scroll_view_is_vertical_scroll_enabled(nativeHandle);
  }

  /// Sets whether scrollbars / scroll indicators are visible.
  ///
  /// - `value`: true to show indicators on enabled axes, false to hide them.
  set showsScrollIndicators(bool value) {
    c.native_scroll_view_set_shows_scroll_indicators(nativeHandle, value);
  }

  /// Gets whether scroll indicators are configured to be shown.
  ///
  /// Returns: true if indicators are shown.
  bool get showsScrollIndicators {
    return c.native_scroll_view_get_shows_scroll_indicators(nativeHandle);
  }

  /// Programmatically scrolls to a logical offset from top-left.
  ///
  /// - `offset`: Desired scroll offset in logical points (clamped to scrollable bounds).
  /// - `animated`: true to animate the scroll transition where supported.
  void setScrollOffset(Point offset, bool animated) {
    final offsetPointer = offset.allocNative();
    c.native_scroll_view_set_scroll_offset(
      nativeHandle,
      offsetPointer.ref,
      animated,
    );
    Point.freeNative(offsetPointer);
  }

  /// Gets the current scroll offset from the content canvas top-left.
  ///
  /// Returns: Current scroll offset in logical points.
  Point get scrollOffset {
    final raw = c.native_scroll_view_get_scroll_offset(nativeHandle);
    return Point.fromNative(raw);
  }

  /// Sets a callback invoked when the scroll offset changes.
  ///
  /// Passing std::nullopt (when no ScrollViewScrolledEvent listeners are registered) detaches the native scroll observer for zero per-frame overhead.
  ///
  /// - `handler`: Callback receiving (offset_x, offset_y), or std::nullopt to clear.
  void setScrolledHandler(void Function(double, double)? handler) {
    final handlerCallable = handler == null
        ? null
        : ffi.NativeCallable<
            ffi.Void Function(ffi.Double, ffi.Double, ffi.Pointer<ffi.Void>)
          >.listener((double arg0, double arg1, ffi.Pointer<ffi.Void> _) {
            handler(arg0, arg1);
          });
    c.native_scroll_view_set_scrolled_handler(
      nativeHandle,
      handlerCallable?.nativeFunction.cast() ?? ffi.nullptr,
      NativeCallbacks.userData(handlerCallable),
      NativeCallbacks.release,
    );
  }
}
