// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, wrapHandle } from "./runtime.ts";
import { type Point, type Size } from "./geometry.ts";
import { View } from "./view.ts";

/** A native ScrollView, held through an owned handle. */
export class ScrollView extends View {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned);
  }

  static override create(): ScrollView | null {
    const handle: bigint = native.native_scroll_view_create();
    return handle ? new ScrollView(handle) : null;
  }

  get contentView(): View | null {
    return wrapHandle(View, native.native_scroll_view_get_content_view(this.nativeHandle));
  }

  setContentSize(size: Size): void {
    native.native_scroll_view_set_content_size(this.nativeHandle, size);
  }

  get contentSize(): Size {
    return native.native_scroll_view_get_content_size(this.nativeHandle);
  }

  setScrollAxes(horizontal: boolean, vertical: boolean): void {
    native.native_scroll_view_set_scroll_axes(this.nativeHandle, horizontal, vertical);
  }

  get isHorizontalScrollEnabled(): boolean {
    return native.native_scroll_view_is_horizontal_scroll_enabled(this.nativeHandle);
  }

  get isVerticalScrollEnabled(): boolean {
    return native.native_scroll_view_is_vertical_scroll_enabled(this.nativeHandle);
  }

  setShowsScrollIndicators(show: boolean): void {
    native.native_scroll_view_set_shows_scroll_indicators(this.nativeHandle, show);
  }

  get showsScrollIndicators(): boolean {
    return native.native_scroll_view_get_shows_scroll_indicators(this.nativeHandle);
  }

  setScrollOffset(offset: Point, animated: boolean): void {
    native.native_scroll_view_set_scroll_offset(this.nativeHandle, offset, animated);
  }

  get scrollOffset(): Point {
    return native.native_scroll_view_get_scroll_offset(this.nativeHandle);
  }

  setScrolledHandler(handler: ((arg0: number, arg1: number) => void) | null): void {
    native.native_scroll_view_set_scrolled_handler(this.nativeHandle, handler);
  }
}
