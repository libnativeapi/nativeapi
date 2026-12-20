// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, deliverEvent } from "./runtime.ts";

export const ControlSize = {
  Regular: 0,
  Mini: 1,
  Small: 2,
  Large: 3,
  ExtraLarge: 4,
} as const;
export type ControlSize = (typeof ControlSize)[keyof typeof ControlSize];

export interface SystemFontInfo {
  familyName: string;
  size: number;
  weight: number;
  italic: boolean;
}

export interface ControlSizingMetrics {
  controlSize: ControlSize;
  isNativeTier: boolean;
  fontSize: number;
  standardHeight: number;
  minHeight: number;
}

export interface SystemTypographySnapshot {
  valid: boolean;
  bodyFont: SystemFontInfo;
  labelFont: SystemFontInfo;
  monospaceFont: SystemFontInfo;
  textScaleFactor: number;
  displayScaleFactor: number;
}

export type SystemTypographyEvent =
  | { type: "changed"; snapshot: SystemTypographySnapshot };

export class SystemTypography {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_system_typography_is_supported();
  }

  static getSnapshot(): SystemTypographySnapshot {
    return native.native_system_typography_get_snapshot();
  }

  static getBodyFont(): SystemFontInfo {
    return native.native_system_typography_get_body_font();
  }

  static getControlSizing(size: ControlSize): ControlSizingMetrics {
    return native.native_system_typography_get_control_sizing(size);
  }

  static getSupportedControlSizes(): ControlSize[] {
    return native.native_system_typography_get_supported_control_sizes();
  }

  static refresh(): boolean {
    return native.native_system_typography_refresh();
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  static addListener(listener: (event: SystemTypographyEvent) => void | Promise<void>): number {
    return native.native_system_typography_add_listener((event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as SystemTypographyEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  static removeListener(listenerId: number): boolean {
    return native.native_system_typography_remove_listener(listenerId);
  }
}
