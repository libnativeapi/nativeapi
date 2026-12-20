// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native } from "./runtime.ts";
import { View } from "./view.ts";

export const SeparatorOrientation = {
  Horizontal: 0,
  Vertical: 1,
} as const;
export type SeparatorOrientation = (typeof SeparatorOrientation)[keyof typeof SeparatorOrientation];

/** A native Toggle, held through an owned handle. */
export class Toggle extends View {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned);
  }

  static override create(isChecked: boolean = false): Toggle | null {
    const handle: bigint = native.native_toggle_create(isChecked);
    return handle ? new Toggle(handle) : null;
  }

  setChecked(isChecked: boolean): void {
    native.native_toggle_set_checked(this.nativeHandle, isChecked);
  }

  get isChecked(): boolean {
    return native.native_toggle_is_checked(this.nativeHandle);
  }

  setChangedHandler(handler: ((arg0: boolean) => void) | null): void {
    native.native_toggle_set_changed_handler(this.nativeHandle, handler);
  }
}

/** A native Checkbox, held through an owned handle. */
export class Checkbox extends View {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned);
  }

  static override create(text: string = "", isChecked: boolean = false): Checkbox | null {
    const handle: bigint = native.native_checkbox_create(text, isChecked);
    return handle ? new Checkbox(handle) : null;
  }

  setText(text: string): void {
    native.native_checkbox_set_text(this.nativeHandle, text);
  }

  get text(): string {
    return native.native_checkbox_get_text(this.nativeHandle);
  }

  setChecked(isChecked: boolean): void {
    native.native_checkbox_set_checked(this.nativeHandle, isChecked);
  }

  get isChecked(): boolean {
    return native.native_checkbox_is_checked(this.nativeHandle);
  }

  setChangedHandler(handler: ((arg0: boolean) => void) | null): void {
    native.native_checkbox_set_changed_handler(this.nativeHandle, handler);
  }
}

/** A native Slider, held through an owned handle. */
export class Slider extends View {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned);
  }

  static override create(minValue: number = 0, maxValue: number = 0, value: number = 0): Slider | null {
    const handle: bigint = native.native_slider_create(minValue, maxValue, value);
    return handle ? new Slider(handle) : null;
  }

  setValue(value: number): void {
    native.native_slider_set_value(this.nativeHandle, value);
  }

  get value(): number {
    return native.native_slider_get_value(this.nativeHandle);
  }

  setRange(minValue: number, maxValue: number): void {
    native.native_slider_set_range(this.nativeHandle, minValue, maxValue);
  }

  get minimumValue(): number {
    return native.native_slider_get_minimum_value(this.nativeHandle);
  }

  get maximumValue(): number {
    return native.native_slider_get_maximum_value(this.nativeHandle);
  }

  setStep(step: number): void {
    native.native_slider_set_step(this.nativeHandle, step);
  }

  get step(): number {
    return native.native_slider_get_step(this.nativeHandle);
  }

  setValueChangedHandler(handler: ((arg0: number) => void) | null): void {
    native.native_slider_set_value_changed_handler(this.nativeHandle, handler);
  }
}

/** A native Picker, held through an owned handle. */
export class Picker extends View {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned);
  }

  static override create(): Picker | null {
    const handle: bigint = native.native_picker_create();
    return handle ? new Picker(handle) : null;
  }

  setItems(items: string[]): void {
    native.native_picker_set_items(this.nativeHandle, items);
  }

  get items(): string[] {
    return native.native_picker_get_items(this.nativeHandle);
  }

  setSelectedIndex(index: number): void {
    native.native_picker_set_selected_index(this.nativeHandle, index);
  }

  get selectedIndex(): number {
    return native.native_picker_get_selected_index(this.nativeHandle);
  }

  setSelectionChangedHandler(handler: ((arg0: number) => void) | null): void {
    native.native_picker_set_selection_changed_handler(this.nativeHandle, handler);
  }
}

/** A native ProgressBar, held through an owned handle. */
export class ProgressBar extends View {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned);
  }

  static override create(value: number = 0): ProgressBar | null {
    const handle: bigint = native.native_progress_bar_create(value);
    return handle ? new ProgressBar(handle) : null;
  }

  setValue(value: number): void {
    native.native_progress_bar_set_value(this.nativeHandle, value);
  }

  get value(): number {
    return native.native_progress_bar_get_value(this.nativeHandle);
  }

  setIndeterminate(isIndeterminate: boolean): void {
    native.native_progress_bar_set_indeterminate(this.nativeHandle, isIndeterminate);
  }

  get isIndeterminate(): boolean {
    return native.native_progress_bar_is_indeterminate(this.nativeHandle);
  }
}

/** A native Separator, held through an owned handle. */
export class Separator extends View {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned);
  }

  static override create(orientation: SeparatorOrientation = SeparatorOrientation.Horizontal): Separator | null {
    const handle: bigint = native.native_separator_create(orientation);
    return handle ? new Separator(handle) : null;
  }

  setOrientation(orientation: SeparatorOrientation): void {
    native.native_separator_set_orientation(this.nativeHandle, orientation);
  }

  get orientation(): SeparatorOrientation {
    return native.native_separator_get_orientation(this.nativeHandle);
  }
}
