// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, deliverEvent } from "./runtime.ts";

export type TimerId = number;

export type FrameClockId = number;

export type TimerEvent =
  | { type: "tick"; timerId: TimerId };

export type FrameClockEvent =
  | { type: "tick"; frameClockId: FrameClockId; frameCount: number; deltaSeconds: number };

/** A native Timer, held through an owned handle. */
export class Timer extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_timer_free : undefined);
  }

  static create(): Timer | null {
    const handle: bigint = native.native_timer_create();
    return handle ? new Timer(handle) : null;
  }

  static isSupported(): boolean {
    return native.native_timer_is_supported();
  }

  get id(): TimerId {
    return native.native_timer_get_id(this.nativeHandle);
  }

  setInterval(intervalMs: number): void {
    native.native_timer_set_interval(this.nativeHandle, intervalMs);
  }

  get interval(): number {
    return native.native_timer_get_interval(this.nativeHandle);
  }

  setRepeating(isRepeating: boolean): boolean {
    return native.native_timer_set_repeating(this.nativeHandle, isRepeating);
  }

  get isRepeating(): boolean {
    return native.native_timer_is_repeating(this.nativeHandle);
  }

  start(): boolean {
    return native.native_timer_start(this.nativeHandle);
  }

  stop(): boolean {
    return native.native_timer_stop(this.nativeHandle);
  }

  get isActive(): boolean {
    return native.native_timer_is_active(this.nativeHandle);
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  addListener(listener: (event: TimerEvent) => void | Promise<void>): number {
    return native.native_timer_add_listener(this.nativeHandle, (event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as TimerEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  removeListener(listenerId: number): boolean {
    return native.native_timer_remove_listener(this.nativeHandle, listenerId);
  }
}

/** A native FrameClock, held through an owned handle. */
export class FrameClock extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_frame_clock_free : undefined);
  }

  static create(): FrameClock | null {
    const handle: bigint = native.native_frame_clock_create();
    return handle ? new FrameClock(handle) : null;
  }

  static isSupported(): boolean {
    return native.native_frame_clock_is_supported();
  }

  get id(): FrameClockId {
    return native.native_frame_clock_get_id(this.nativeHandle);
  }

  setFrameRate(frameRate: number): boolean {
    return native.native_frame_clock_set_frame_rate(this.nativeHandle, frameRate);
  }

  get frameRate(): number {
    return native.native_frame_clock_get_frame_rate(this.nativeHandle);
  }

  get interval(): number {
    return native.native_frame_clock_get_interval(this.nativeHandle);
  }

  start(): boolean {
    return native.native_frame_clock_start(this.nativeHandle);
  }

  stop(): boolean {
    return native.native_frame_clock_stop(this.nativeHandle);
  }

  get isActive(): boolean {
    return native.native_frame_clock_is_active(this.nativeHandle);
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  addListener(listener: (event: FrameClockEvent) => void | Promise<void>): number {
    return native.native_frame_clock_add_listener(this.nativeHandle, (event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as FrameClockEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  removeListener(listenerId: number): boolean {
    return native.native_frame_clock_remove_listener(this.nativeHandle, listenerId);
  }
}
