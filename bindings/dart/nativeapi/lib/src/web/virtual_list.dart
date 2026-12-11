// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'view.dart';
import 'unsupported.dart';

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
  static VirtualList? create() => unsupported();

  /// Sets the total number of items in the list.
  ///
  /// Negative counts are clamped to 0.
  ///
  /// - `value`: Total logical item count.
  set itemCount(int value) => unsupported();

  /// Returns the total number of items in the list.
  ///
  /// Returns: Total logical item count (`>= 0`).
  int get itemCount => unsupported();

  /// Sets the scroll orientation of the list.
  ///
  /// - `value`: True for vertical scrolling (top-to-bottom), false for horizontal.
  set isVertical(bool value) => unsupported();

  /// Checks whether the list scrolls vertically.
  ///
  /// Returns: True when vertical, false when horizontal.
  bool get isVertical => unsupported();

  /// Sets the spacing between adjacent items in logical points.
  ///
  /// Negative values are clamped to 0.
  ///
  /// - `value`: Inter-item spacing in logical points.
  @override
  set spacing(double value) => unsupported();

  /// Returns the spacing between adjacent items in logical points.
  ///
  /// Returns: Inter-item spacing in logical points (`>= 0`).
  @override
  double get spacing => unsupported();

  /// Sets the estimated main-axis extent for unmeasured items.
  ///
  /// Non-positive values fall back to a safe positive default (44.0 logical points).
  ///
  /// - `value`: Estimated item height (vertical) or width (horizontal) in logical points.
  set estimatedItemExtent(double value) => unsupported();

  /// Returns the estimated main-axis extent for unmeasured items.
  ///
  /// Returns: Estimated item extent in logical points (`> 0`).
  double get estimatedItemExtent => unsupported();

  /// Attaches or replaces the View hosted inside `slot_id`.
  ///
  /// Passing `nullptr` detaches any existing content view from the slot.
  ///
  /// - `slotId`: Identifier of a live slot previously provided by a bind notification.
  /// - `contentView`: View to display inside the slot, or `nullptr` to detach.
  void setSlotContentView(int slotId, View? contentView) => unsupported();

  /// Updates the measured main-axis extent of the item bound to `slot_id`.
  ///
  /// Non-positive values are ignored.
  ///
  /// - `slotId`: Identifier of the slot whose extent was measured.
  /// - `extent`: Measured item height (vertical) or width (horizontal) in logical points.
  void setSlotExtent(int slotId, double extent) => unsupported();

  /// Scrolls the viewport so that the item at `index` is brought into view.
  ///
  /// Out-of-range indices are clamped to `[0, GetItemCount() - 1]`.
  ///
  /// - `index`: Zero-based item index to scroll to.
  /// - `animated`: True to animate the scroll transition where supported.
  void scrollToIndex(int index, bool animated) => unsupported();

  /// Forces all visible slots to rebind against current data and refreshes layout.
  void reloadData() => unsupported();

  /// Sets or clears the handler invoked when a slot is bound to a row index.
  ///
  /// - `handler`: Callback receiving `(slot_id, row_index)`, or `std::nullopt` to clear.
  void setBindSlotHandler(void Function(int, int)? handler) => unsupported();

  /// Sets or clears the handler invoked when a slot is recycled off-screen.
  ///
  /// - `handler`: Callback receiving `(slot_id)`, or `std::nullopt` to clear.
  void setRecycleSlotHandler(void Function(int)? handler) => unsupported();

  /// Sets or clears the handler invoked when a slot is permanently torn down.
  ///
  /// - `handler`: Callback receiving `(slot_id)`, or `std::nullopt` to clear.
  void setTeardownSlotHandler(void Function(int)? handler) => unsupported();
}
