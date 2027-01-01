// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native } from "./runtime.ts";

export const HapticImpactStyle = {
  Medium: 0,
  Light: 1,
  Heavy: 2,
  Soft: 3,
  Rigid: 4,
} as const;
export type HapticImpactStyle = (typeof HapticImpactStyle)[keyof typeof HapticImpactStyle];

export const HapticNotificationType = {
  Success: 0,
  Warning: 1,
  Error: 2,
} as const;
export type HapticNotificationType = (typeof HapticNotificationType)[keyof typeof HapticNotificationType];

export class Haptics {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_haptics_is_supported();
  }

  static isCustomVibrationSupported(): boolean {
    return native.native_haptics_is_custom_vibration_supported();
  }

  static prepare(): void {
    native.native_haptics_prepare();
  }

  static impact(style: HapticImpactStyle): boolean {
    return native.native_haptics_impact(style);
  }

  static notify(type: HapticNotificationType): boolean {
    return native.native_haptics_notify(type);
  }

  static selectionChanged(): boolean {
    return native.native_haptics_selection_changed();
  }

  static vibrate(durationMs: number, intensity: number): boolean {
    return native.native_haptics_vibrate(durationMs, intensity);
  }

  static cancel(): void {
    native.native_haptics_cancel();
  }
}
