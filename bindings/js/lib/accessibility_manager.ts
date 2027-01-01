// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, deliverEvent } from "./runtime.ts";

export const AccessibilityPreferenceState = {
  Unavailable: 0,
  Disabled: 1,
  Enabled: 2,
} as const;
export type AccessibilityPreferenceState = (typeof AccessibilityPreferenceState)[keyof typeof AccessibilityPreferenceState];

export const AccessibilityAnnouncementPriority = {
  Normal: 0,
  High: 1,
} as const;
export type AccessibilityAnnouncementPriority = (typeof AccessibilityAnnouncementPriority)[keyof typeof AccessibilityAnnouncementPriority];

export interface AccessibilityDisplayPreferences {
  increaseContrast: AccessibilityPreferenceState;
  reduceTransparency: AccessibilityPreferenceState;
  reduceMotion: AccessibilityPreferenceState;
  hasTextScale: boolean;
  textScale: number;
}

export type AccessibilityEvent =
  | { type: "displayPreferencesChanged"; preferences: AccessibilityDisplayPreferences };

export class AccessibilityManager {
  private constructor() {}

  static enable(): void {
    native.native_accessibility_manager_enable();
  }

  static isEnabled(): boolean {
    return native.native_accessibility_manager_is_enabled();
  }

  static openPermissionSettings(): boolean {
    return native.native_accessibility_manager_open_permission_settings();
  }

  static isDisplayPreferencesSupported(): boolean {
    return native.native_accessibility_manager_is_display_preferences_supported();
  }

  static getDisplayPreferences(): AccessibilityDisplayPreferences {
    return native.native_accessibility_manager_get_display_preferences();
  }

  static isAnnouncementSupported(): boolean {
    return native.native_accessibility_manager_is_announcement_supported();
  }

  static announce(message: string, priority: AccessibilityAnnouncementPriority): boolean {
    return native.native_accessibility_manager_announce(message, priority);
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  static addListener(listener: (event: AccessibilityEvent) => void | Promise<void>): number {
    return native.native_accessibility_manager_add_listener((event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as AccessibilityEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  static removeListener(listenerId: number): boolean {
    return native.native_accessibility_manager_remove_listener(listenerId);
  }
}
