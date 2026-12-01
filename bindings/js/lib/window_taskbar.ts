// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, wrapHandle, deliverEvent } from "./runtime.ts";
import { Image } from "./image.ts";

export type TaskbarThumbnailButtonId = number;

export const TaskbarProgressState = {
  None: 0,
  Indeterminate: 1,
  Normal: 2,
  Paused: 3,
  Error: 4,
} as const;
export type TaskbarProgressState = (typeof TaskbarProgressState)[keyof typeof TaskbarProgressState];

export const TaskbarFlashTarget = {
  All: 0,
  Caption: 1,
  Taskbar: 2,
} as const;
export type TaskbarFlashTarget = (typeof TaskbarFlashTarget)[keyof typeof TaskbarFlashTarget];

export interface TaskbarFlashOptions {
  target: TaskbarFlashTarget;
  count: number;
  timeoutMs: number;
  stopOnForeground: boolean;
}

export type TaskbarEvent =
  | { type: "thumbnailButtonClicked"; buttonId: TaskbarThumbnailButtonId };

/** A native TaskbarThumbnailButton, held through an owned handle. */
export class TaskbarThumbnailButton extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_taskbar_thumbnail_button_free : undefined);
  }

  static create(icon: Image | null = null, tooltip: string = ""): TaskbarThumbnailButton | null {
    const handle: bigint = native.native_taskbar_thumbnail_button_create(icon?.nativeHandle ?? 0n, tooltip);
    return handle ? new TaskbarThumbnailButton(handle) : null;
  }

  get id(): TaskbarThumbnailButtonId {
    return native.native_taskbar_thumbnail_button_get_id(this.nativeHandle);
  }

  setIcon(icon: Image | null): void {
    native.native_taskbar_thumbnail_button_set_icon(this.nativeHandle, icon?.nativeHandle ?? 0n);
  }

  get icon(): Image | null {
    return wrapHandle(Image, native.native_taskbar_thumbnail_button_get_icon(this.nativeHandle));
  }

  setTooltip(tooltip: string): void {
    native.native_taskbar_thumbnail_button_set_tooltip(this.nativeHandle, tooltip);
  }

  get tooltip(): string {
    return native.native_taskbar_thumbnail_button_get_tooltip(this.nativeHandle);
  }

  setEnabled(isEnabled: boolean): void {
    native.native_taskbar_thumbnail_button_set_enabled(this.nativeHandle, isEnabled);
  }

  get isEnabled(): boolean {
    return native.native_taskbar_thumbnail_button_is_enabled(this.nativeHandle);
  }

  setVisible(isVisible: boolean): void {
    native.native_taskbar_thumbnail_button_set_visible(this.nativeHandle, isVisible);
  }

  get isVisible(): boolean {
    return native.native_taskbar_thumbnail_button_is_visible(this.nativeHandle);
  }

  setInteractive(isInteractive: boolean): void {
    native.native_taskbar_thumbnail_button_set_interactive(this.nativeHandle, isInteractive);
  }

  get isInteractive(): boolean {
    return native.native_taskbar_thumbnail_button_is_interactive(this.nativeHandle);
  }

  setHasBackground(hasBackground: boolean): void {
    native.native_taskbar_thumbnail_button_set_has_background(this.nativeHandle, hasBackground);
  }

  get hasBackground(): boolean {
    return native.native_taskbar_thumbnail_button_has_background(this.nativeHandle);
  }

  setDismissOnClick(isDismissOnClick: boolean): void {
    native.native_taskbar_thumbnail_button_set_dismiss_on_click(this.nativeHandle, isDismissOnClick);
  }

  get isDismissOnClick(): boolean {
    return native.native_taskbar_thumbnail_button_is_dismiss_on_click(this.nativeHandle);
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  addListener(listener: (event: TaskbarEvent) => void | Promise<void>): number {
    return native.native_taskbar_thumbnail_button_add_listener(this.nativeHandle, (event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as TaskbarEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  removeListener(listenerId: number): boolean {
    return native.native_taskbar_thumbnail_button_remove_listener(this.nativeHandle, listenerId);
  }
}

/** A native WindowTaskbar, held through an owned handle. */
export class WindowTaskbar extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_window_taskbar_free : undefined);
  }

  static isSupported(): boolean {
    return native.native_window_taskbar_is_supported();
  }

  static getMaxThumbnailButtonCount(): number {
    return native.native_window_taskbar_get_max_thumbnail_button_count();
  }

  setProgressState(state: TaskbarProgressState): boolean {
    return native.native_window_taskbar_set_progress_state(this.nativeHandle, state);
  }

  get progressState(): TaskbarProgressState {
    return native.native_window_taskbar_get_progress_state(this.nativeHandle);
  }

  setProgressValue(progress: number): boolean {
    return native.native_window_taskbar_set_progress_value(this.nativeHandle, progress);
  }

  get progressValue(): number {
    return native.native_window_taskbar_get_progress_value(this.nativeHandle);
  }

  setOverlayIcon(icon: Image | null, description: string): boolean {
    return native.native_window_taskbar_set_overlay_icon(this.nativeHandle, icon?.nativeHandle ?? 0n, description);
  }

  get overlayIcon(): Image | null {
    return wrapHandle(Image, native.native_window_taskbar_get_overlay_icon(this.nativeHandle));
  }

  get overlayIconDescription(): string {
    return native.native_window_taskbar_get_overlay_icon_description(this.nativeHandle);
  }

  setThumbnail(thumbnail: Image | null): boolean {
    return native.native_window_taskbar_set_thumbnail(this.nativeHandle, thumbnail?.nativeHandle ?? 0n);
  }

  get thumbnail(): Image | null {
    return wrapHandle(Image, native.native_window_taskbar_get_thumbnail(this.nativeHandle));
  }

  resetThumbnail(): boolean {
    return native.native_window_taskbar_reset_thumbnail(this.nativeHandle);
  }

  addThumbnailButton(button: TaskbarThumbnailButton | null): boolean {
    return native.native_window_taskbar_add_thumbnail_button(this.nativeHandle, button?.nativeHandle ?? 0n);
  }

  insertThumbnailButton(index: number, button: TaskbarThumbnailButton | null): boolean {
    return native.native_window_taskbar_insert_thumbnail_button(this.nativeHandle, index, button?.nativeHandle ?? 0n);
  }

  removeThumbnailButton(button: TaskbarThumbnailButton | null): boolean {
    return native.native_window_taskbar_remove_thumbnail_button(this.nativeHandle, button?.nativeHandle ?? 0n);
  }

  removeThumbnailButtonById(buttonId: TaskbarThumbnailButtonId): boolean {
    return native.native_window_taskbar_remove_thumbnail_button_by_id(this.nativeHandle, buttonId);
  }

  removeThumbnailButtonAt(index: number): boolean {
    return native.native_window_taskbar_remove_thumbnail_button_at(this.nativeHandle, index);
  }

  clearThumbnailButtons(): void {
    native.native_window_taskbar_clear_thumbnail_buttons(this.nativeHandle);
  }

  get thumbnailButtonCount(): number {
    return native.native_window_taskbar_get_thumbnail_button_count(this.nativeHandle);
  }

  getThumbnailButtonAt(index: number): TaskbarThumbnailButton | null {
    return wrapHandle(TaskbarThumbnailButton, native.native_window_taskbar_get_thumbnail_button_at(this.nativeHandle, index));
  }

  getThumbnailButtonById(buttonId: TaskbarThumbnailButtonId): TaskbarThumbnailButton | null {
    return wrapHandle(TaskbarThumbnailButton, native.native_window_taskbar_get_thumbnail_button_by_id(this.nativeHandle, buttonId));
  }

  get allThumbnailButtons(): TaskbarThumbnailButton[] {
    return (native.native_window_taskbar_get_all_thumbnail_buttons(this.nativeHandle) as bigint[]).map((handle) => new TaskbarThumbnailButton(handle));
  }

  startFlashing(options: TaskbarFlashOptions): boolean {
    return native.native_window_taskbar_start_flashing(this.nativeHandle, options);
  }

  stopFlashing(): boolean {
    return native.native_window_taskbar_stop_flashing(this.nativeHandle);
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  addListener(listener: (event: TaskbarEvent) => void | Promise<void>): number {
    return native.native_window_taskbar_add_listener(this.nativeHandle, (event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as TaskbarEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  removeListener(listenerId: number): boolean {
    return native.native_window_taskbar_remove_listener(this.nativeHandle, listenerId);
  }
}
