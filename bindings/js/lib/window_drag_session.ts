// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, deliverEvent } from "./runtime.ts";
import { type Point, type Rectangle, type Size } from "./geometry.ts";
import { ResizeEdge, Window, type WindowId } from "./window.ts";

export type WindowDragEvent =
  | { type: "moved"; windowId: WindowId; cursorPosition: Point }
  | { type: "ended"; windowId: WindowId; cursorPosition: Point }
  | { type: "cancelled"; windowId: WindowId; cursorPosition: Point };

/** A native WindowDragSession, held through an owned handle. */
export class WindowDragSession extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_window_drag_session_free : undefined);
  }

  static create(): WindowDragSession | null {
    const handle: bigint = native.native_window_drag_session_create();
    return handle ? new WindowDragSession(handle) : null;
  }

  static isRecommendedForCapturedGesture(): boolean {
    return native.native_window_drag_session_is_recommended_for_captured_gesture();
  }

  static getResizeHandleBounds(size: Size, thickness: number, edge: ResizeEdge): Rectangle {
    return native.native_window_drag_session_get_resize_handle_bounds(size, thickness, edge);
  }

  static hasReachedDragThreshold(displacement: Point): boolean {
    return native.native_window_drag_session_has_reached_drag_threshold(displacement);
  }

  start(window: Window | null, anchor: Point): boolean {
    return native.native_window_drag_session_start(this.nativeHandle, window?.nativeHandle ?? 0n, anchor);
  }

  cancel(): void {
    native.native_window_drag_session_cancel(this.nativeHandle);
  }

  get isActive(): boolean {
    return native.native_window_drag_session_is_active(this.nativeHandle);
  }

  get windowId(): WindowId {
    return native.native_window_drag_session_get_window_id(this.nativeHandle);
  }

  get anchor(): Point {
    return native.native_window_drag_session_get_anchor(this.nativeHandle);
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  addListener(listener: (event: WindowDragEvent) => void | Promise<void>): number {
    return native.native_window_drag_session_add_listener(this.nativeHandle, (event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as WindowDragEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  removeListener(listenerId: number): boolean {
    return native.native_window_drag_session_remove_listener(this.nativeHandle, listenerId);
  }
}
