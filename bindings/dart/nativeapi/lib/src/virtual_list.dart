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

/// A pull-based, viewport-virtualized scrolling list subclassing View.
///
/// VirtualList maintains only `O(viewport)` live slots regardless of total item count. As the viewport scrolls or resizes, it recycles off-screen slots and notifies the host to bind visible row indices through both C++ `ViewEvent` subclasses (`VirtualListBindSlotEvent`, `VirtualListRecycleSlotEvent`, `VirtualListTeardownSlotEvent`) and cross-language handler callbacks (`SetBindSlotHandler`, `SetRecycleSlotHandler`, `SetTeardownSlotHandler`).
///
/// Every method must be called on the main thread.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - `NSScrollView` viewport manager with recycled slot subviews.
/// - Windows: ✅ Fully supported - Win32 scrollable viewport (and WinUI 3 `ItemsRepeater` when `NATIVEAPI_ENABLE_WINUI3` is enabled).
/// - Linux: ✅ Fully supported - GTK 4 `GtkListView` with `GtkSignalListItemFactory` (GTK 3 scrollable viewport fallback).
/// - Android: ❌ Not applicable - State is recorded; no native virtualized container is created.
/// - iOS: ❌ Not applicable - State is recorded; no native virtualized container is created.
/// - OpenHarmony: ⚠️ Recorded state on an ArkUI container node; native slot recycling is not wired.
class VirtualList extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  VirtualList.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  VirtualList.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a vertical VirtualList with zero items.
  ///
  /// Returns `null` if the native side failed.
  static VirtualList? create() {
    final handle = c.native_virtual_list_create();
    if (handle == 0) return null;
    return VirtualList.fromHandle(handle);
  }

  /// Sets the total number of items in the list.
  ///
  /// Negative counts are clamped to 0.
  ///
  /// - `value`: Total logical item count.
  set itemCount(int value) {
    c.native_virtual_list_set_item_count(nativeHandle, value);
  }

  /// Returns the total number of items in the list.
  ///
  /// Returns: Total logical item count (`>= 0`).
  int get itemCount {
    return c.native_virtual_list_get_item_count(nativeHandle);
  }

  /// Sets the scroll orientation of the list.
  ///
  /// - `value`: True for vertical scrolling (top-to-bottom), false for horizontal.
  set isVertical(bool value) {
    c.native_virtual_list_set_vertical(nativeHandle, value);
  }

  /// Checks whether the list scrolls vertically.
  ///
  /// Returns: True when vertical, false when horizontal.
  bool get isVertical {
    return c.native_virtual_list_is_vertical(nativeHandle);
  }

  /// Sets the spacing between adjacent items in logical points.
  ///
  /// Negative values are clamped to 0.
  ///
  /// - `value`: Inter-item spacing in logical points.
  @override
  set spacing(double value) {
    c.native_virtual_list_set_spacing(nativeHandle, value);
  }

  /// Returns the spacing between adjacent items in logical points.
  ///
  /// Returns: Inter-item spacing in logical points (`>= 0`).
  @override
  double get spacing {
    return c.native_virtual_list_get_spacing(nativeHandle);
  }

  /// Sets the estimated main-axis extent for unmeasured items.
  ///
  /// Non-positive values fall back to a safe positive default (44.0 logical points).
  ///
  /// - `value`: Estimated item height (vertical) or width (horizontal) in logical points.
  set estimatedItemExtent(double value) {
    c.native_virtual_list_set_estimated_item_extent(nativeHandle, value);
  }

  /// Returns the estimated main-axis extent for unmeasured items.
  ///
  /// Returns: Estimated item extent in logical points (`> 0`).
  double get estimatedItemExtent {
    return c.native_virtual_list_get_estimated_item_extent(nativeHandle);
  }

  /// Attaches or replaces the View hosted inside `slot_id`.
  ///
  /// Passing `nullptr` detaches any existing content view from the slot.
  ///
  /// - `slotId`: Identifier of a live slot previously provided by a bind notification.
  /// - `contentView`: View to display inside the slot, or `nullptr` to detach.
  void setSlotContentView(int slotId, View? contentView) {
    c.native_virtual_list_set_slot_content_view(
      nativeHandle,
      slotId,
      contentView?.nativeHandle ?? 0,
    );
  }

  /// Updates the measured main-axis extent of the item bound to `slot_id`.
  ///
  /// Non-positive values are ignored.
  ///
  /// - `slotId`: Identifier of the slot whose extent was measured.
  /// - `extent`: Measured item height (vertical) or width (horizontal) in logical points.
  void setSlotExtent(int slotId, double extent) {
    c.native_virtual_list_set_slot_extent(nativeHandle, slotId, extent);
  }

  /// Returns the current visual frame of an active slot relative to the VirtualList viewport's top-left corner in logical points.
  ///
  /// The returned origin already accounts for the list's current scroll offset. Returns an empty zero rectangle (`{0, 0, 0, 0}`) when `slot_id` is not currently active or has not been laid out yet.
  ///
  /// - `slotId`: Identifier of an active bound slot.
  ///
  /// Returns: Viewport-relative frame in logical points, or `{0, 0, 0, 0}` if unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Derived from live AppKit scroll offset and row layout.
  /// - Windows: ✅ Fully supported - Live WinUI 3 visual transform relative to ScrollViewer (or Win32 viewport frame).
  /// - Linux: ✅ Fully supported - Live GTK 4 widget bounds relative to GtkScrolledWindow (or GTK 3 adjustment-relative frame).
  /// - Android: ❌ Not applicable - Always returns `{0, 0, 0, 0}`.
  /// - iOS: ❌ Not applicable - Always returns `{0, 0, 0, 0}`.
  /// - OpenHarmony: ❌ Not applicable - Always returns `{0, 0, 0, 0}`.
  Rectangle getSlotFrame(int slotId) {
    final raw = c.native_virtual_list_get_slot_frame(nativeHandle, slotId);
    return Rectangle.fromNative(raw);
  }

  /// Gets the current scroll offset from the content top-left in logical points.
  ///
  /// Returns: Current scroll offset (`x >= 0`, `y >= 0`) in logical points.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Live `NSScrollView` document visible rect origin.
  /// - Windows: ✅ Fully supported - Live WinUI 3 `ScrollViewer` offset (or Win32 scroll offset).
  /// - Linux: ✅ Fully supported - Live GTK `GtkScrolledWindow` adjustment values.
  /// - Android: ❌ Not applicable - Returns `{0, 0}`.
  /// - iOS: ❌ Not applicable - Returns `{0, 0}`.
  /// - OpenHarmony: ❌ Not applicable - Returns `{0, 0}`.
  Point get scrollOffset {
    final raw = c.native_virtual_list_get_scroll_offset(nativeHandle);
    return Point.fromNative(raw);
  }

  /// Scrolls the viewport so that the item at `index` is brought into view.
  ///
  /// Out-of-range indices are clamped to `[0, GetItemCount() - 1]`.
  ///
  /// - `index`: Zero-based item index to scroll to.
  /// - `animated`: True to animate the scroll transition where supported.
  void scrollToIndex(int index, bool animated) {
    c.native_virtual_list_scroll_to_index(nativeHandle, index, animated);
  }

  /// Forces all visible slots to rebind against current data and refreshes layout.
  void reloadData() {
    c.native_virtual_list_reload_data(nativeHandle);
  }

  /// Sets or clears the handler invoked when a slot is bound to a row index.
  ///
  /// - `handler`: Callback receiving `(slot_id, row_index)`, or `std::nullopt` to clear.
  void setBindSlotHandler(void Function(int, int)? handler) {
    final handlerCallable = handler == null
        ? null
        : ffi.NativeCallable<
            ffi.Void Function(ffi.LongLong, ffi.Int, ffi.Pointer<ffi.Void>)
          >.listener((int arg0, int arg1, ffi.Pointer<ffi.Void> _) {
            handler(arg0, arg1);
          });
    c.native_virtual_list_set_bind_slot_handler(
      nativeHandle,
      handlerCallable?.nativeFunction.cast() ?? ffi.nullptr,
      NativeCallbacks.userData(handlerCallable),
      NativeCallbacks.release,
    );
  }

  /// Sets or clears the handler invoked when a slot is recycled off-screen.
  ///
  /// - `handler`: Callback receiving `(slot_id)`, or `std::nullopt` to clear.
  void setRecycleSlotHandler(void Function(int)? handler) {
    final handlerCallable = handler == null
        ? null
        : ffi.NativeCallable<
            ffi.Void Function(ffi.LongLong, ffi.Pointer<ffi.Void>)
          >.listener((int arg0, ffi.Pointer<ffi.Void> _) {
            handler(arg0);
          });
    c.native_virtual_list_set_recycle_slot_handler(
      nativeHandle,
      handlerCallable?.nativeFunction.cast() ?? ffi.nullptr,
      NativeCallbacks.userData(handlerCallable),
      NativeCallbacks.release,
    );
  }

  /// Sets or clears the handler invoked when a slot is permanently torn down.
  ///
  /// - `handler`: Callback receiving `(slot_id)`, or `std::nullopt` to clear.
  void setTeardownSlotHandler(void Function(int)? handler) {
    final handlerCallable = handler == null
        ? null
        : ffi.NativeCallable<
            ffi.Void Function(ffi.LongLong, ffi.Pointer<ffi.Void>)
          >.listener((int arg0, ffi.Pointer<ffi.Void> _) {
            handler(arg0);
          });
    c.native_virtual_list_set_teardown_slot_handler(
      nativeHandle,
      handlerCallable?.nativeFunction.cast() ?? ffi.nullptr,
      NativeCallbacks.userData(handlerCallable),
      NativeCallbacks.release,
    );
  }

  /// Sets or clears the handler invoked when the list's scroll offset changes.
  ///
  /// - `handler`: Callback receiving `(offset_x, offset_y)` in logical points, or `std::nullopt` to clear.
  ///
  /// **See also:** GetScrollOffset() for platform availability.
  void setScrolledHandler(void Function(double, double)? handler) {
    final handlerCallable = handler == null
        ? null
        : ffi.NativeCallable<
            ffi.Void Function(ffi.Double, ffi.Double, ffi.Pointer<ffi.Void>)
          >.listener((double arg0, double arg1, ffi.Pointer<ffi.Void> _) {
            handler(arg0, arg1);
          });
    c.native_virtual_list_set_scrolled_handler(
      nativeHandle,
      handlerCallable?.nativeFunction.cast() ?? ffi.nullptr,
      NativeCallbacks.userData(handlerCallable),
      NativeCallbacks.release,
    );
  }
}
