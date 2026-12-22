// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native } from "./runtime.ts";
import { type Point, type Rectangle } from "./geometry.ts";
import { View } from "./view.ts";

/** A native VirtualList, held through an owned handle. */
export class VirtualList extends View {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned);
  }

  static override create(): VirtualList | null {
    const handle: bigint = native.native_virtual_list_create();
    return handle ? new VirtualList(handle) : null;
  }

  setItemCount(count: number): void {
    native.native_virtual_list_set_item_count(this.nativeHandle, count);
  }

  get itemCount(): number {
    return native.native_virtual_list_get_item_count(this.nativeHandle);
  }

  setVertical(isVertical: boolean): void {
    native.native_virtual_list_set_vertical(this.nativeHandle, isVertical);
  }

  get isVertical(): boolean {
    return native.native_virtual_list_is_vertical(this.nativeHandle);
  }

  override setSpacing(spacing: number): void {
    native.native_virtual_list_set_spacing(this.nativeHandle, spacing);
  }

  override get spacing(): number {
    return native.native_virtual_list_get_spacing(this.nativeHandle);
  }

  setEstimatedItemExtent(extent: number): void {
    native.native_virtual_list_set_estimated_item_extent(this.nativeHandle, extent);
  }

  get estimatedItemExtent(): number {
    return native.native_virtual_list_get_estimated_item_extent(this.nativeHandle);
  }

  setSlotContentView(slotId: number, contentView: View | null): void {
    native.native_virtual_list_set_slot_content_view(this.nativeHandle, slotId, contentView?.nativeHandle ?? 0n);
  }

  setSlotExtent(slotId: number, extent: number): void {
    native.native_virtual_list_set_slot_extent(this.nativeHandle, slotId, extent);
  }

  getSlotFrame(slotId: number): Rectangle {
    return native.native_virtual_list_get_slot_frame(this.nativeHandle, slotId);
  }

  get scrollOffset(): Point {
    return native.native_virtual_list_get_scroll_offset(this.nativeHandle);
  }

  scrollToIndex(index: number, animated: boolean): void {
    native.native_virtual_list_scroll_to_index(this.nativeHandle, index, animated);
  }

  reloadData(): void {
    native.native_virtual_list_reload_data(this.nativeHandle);
  }

  setBindSlotHandler(handler: ((arg0: number, arg1: number) => void) | null): void {
    native.native_virtual_list_set_bind_slot_handler(this.nativeHandle, handler);
  }

  setRecycleSlotHandler(handler: ((arg0: number) => void) | null): void {
    native.native_virtual_list_set_recycle_slot_handler(this.nativeHandle, handler);
  }

  setTeardownSlotHandler(handler: ((arg0: number) => void) | null): void {
    native.native_virtual_list_set_teardown_slot_handler(this.nativeHandle, handler);
  }

  setScrolledHandler(handler: ((arg0: number, arg1: number) => void) | null): void {
    native.native_virtual_list_set_scrolled_handler(this.nativeHandle, handler);
  }
}
