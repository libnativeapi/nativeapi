// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, deliverEvent } from "./runtime.ts";
import { Color } from "./color.ts";
import { Brightness, Window, type WindowId } from "./window.ts";

export const SystemColorRole = {
  PrimaryText: 0,
  SecondaryText: 1,
  DisabledText: 2,
  WindowBackground: 3,
  ControlBackground: 4,
  Separator: 5,
  Accent: 6,
  SelectedBackground: 7,
  SelectedText: 8,
  UnfocusedSelectedBackground: 9,
  UnfocusedSelectedText: 10,
  FocusRing: 11,
} as const;
export type SystemColorRole = (typeof SystemColorRole)[keyof typeof SystemColorRole];

export const SystemColorSpace = {
  Unknown: 0,
  Srgb: 1,
} as const;
export type SystemColorSpace = (typeof SystemColorSpace)[keyof typeof SystemColorSpace];

export const SystemColorSource = {
  Missing: 0,
  Native: 1,
  HighContrast: 2,
  Derived: 3,
  SystemFallback: 4,
} as const;
export type SystemColorSource = (typeof SystemColorSource)[keyof typeof SystemColorSource];

export const SystemColorBackend = {
  Auto: 0,
  Native: 1,
  WinUi3: 2,
} as const;
export type SystemColorBackend = (typeof SystemColorBackend)[keyof typeof SystemColorBackend];

export const SystemColorChangeReason = {
  Unknown: 0,
  Theme: 1,
  AccentColor: 2,
  HighContrast: 3,
  WindowActivation: 4,
  WindowAppearance: 5,
} as const;
export type SystemColorChangeReason = (typeof SystemColorChangeReason)[keyof typeof SystemColorChangeReason];

export interface SystemColorEntry {
  available: boolean;
  color: Color;
  source: SystemColorSource;
}

export interface SystemColorsSnapshot {
  valid: boolean;
  windowId: WindowId;
  backend: SystemColorBackend;
  colorSpace: SystemColorSpace;
  effectiveBrightness: Brightness;
  highContrast: boolean;
  windowActive: boolean;
  perWindowAppearanceSupported: boolean;
  primaryText: SystemColorEntry;
  secondaryText: SystemColorEntry;
  disabledText: SystemColorEntry;
  windowBackground: SystemColorEntry;
  controlBackground: SystemColorEntry;
  separator: SystemColorEntry;
  accent: SystemColorEntry;
  selectedBackground: SystemColorEntry;
  selectedText: SystemColorEntry;
  unfocusedSelectedBackground: SystemColorEntry;
  unfocusedSelectedText: SystemColorEntry;
  focusRing: SystemColorEntry;
}

export const SystemColorsSnapshot = {
  getColor(systemColorsSnapshot: SystemColorsSnapshot, role: SystemColorRole): SystemColorEntry {
    return native.native_system_colors_snapshot_get_color(systemColorsSnapshot, role);
  },
};

export type SystemColorsEvent =
  | { type: "changed"; windowId: WindowId; changeReason: SystemColorChangeReason; snapshot: SystemColorsSnapshot };

export class SystemColors {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_system_colors_is_supported();
  }

  static isBackendSupported(backend: SystemColorBackend): boolean {
    return native.native_system_colors_is_backend_supported(backend);
  }

  static isPerWindowAppearanceSupported(backend: SystemColorBackend): boolean {
    return native.native_system_colors_is_per_window_appearance_supported(backend);
  }

  static getSystemSnapshot(backend: SystemColorBackend): SystemColorsSnapshot {
    return native.native_system_colors_get_system_snapshot(backend);
  }

  static getWindowSnapshot(window: Window | null, backend: SystemColorBackend): SystemColorsSnapshot {
    return native.native_system_colors_get_window_snapshot(window?.nativeHandle ?? 0n, backend);
  }

  static getSystemColor(role: SystemColorRole, backend: SystemColorBackend): SystemColorEntry {
    return native.native_system_colors_get_system_color(role, backend);
  }

  static getWindowColor(window: Window | null, role: SystemColorRole, backend: SystemColorBackend): SystemColorEntry {
    return native.native_system_colors_get_window_color(window?.nativeHandle ?? 0n, role, backend);
  }

  static observeWindow(window: Window | null, backend: SystemColorBackend): boolean {
    return native.native_system_colors_observe_window(window?.nativeHandle ?? 0n, backend);
  }

  static unobserveWindow(windowId: WindowId): boolean {
    return native.native_system_colors_unobserve_window(windowId);
  }

  static isObservingWindow(windowId: WindowId): boolean {
    return native.native_system_colors_is_observing_window(windowId);
  }

  static refresh(): boolean {
    return native.native_system_colors_refresh();
  }

  static refreshWindow(window: Window | null, backend: SystemColorBackend): boolean {
    return native.native_system_colors_refresh_window(window?.nativeHandle ?? 0n, backend);
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  static addListener(listener: (event: SystemColorsEvent) => void | Promise<void>): number {
    return native.native_system_colors_add_listener((event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as SystemColorsEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  static removeListener(listenerId: number): boolean {
    return native.native_system_colors_remove_listener(listenerId);
  }
}
