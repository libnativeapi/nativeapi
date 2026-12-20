// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, deliverEvent } from "./runtime.ts";

export interface FontFamilyInfo {
  name: string;
  displayName: string;
  isMonospace: boolean;
  isAvailable: boolean;
}

export type FontManagerEvent =
  | { type: "fontListChanged"; addedFamilies: string[]; removedFamilies: string[] };

export class FontManager {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_font_manager_is_supported();
  }

  static getFamilies(): string[] {
    return native.native_font_manager_get_families();
  }

  static getFamilyDisplayNames(): Record<string, string> {
    return native.native_font_manager_get_family_display_names();
  }

  static getFamilyInfo(familyName: string): FontFamilyInfo {
    return native.native_font_manager_get_family_info(familyName);
  }

  static hasFamily(familyName: string): boolean {
    return native.native_font_manager_has_family(familyName);
  }

  static refresh(): boolean {
    return native.native_font_manager_refresh();
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  static addListener(listener: (event: FontManagerEvent) => void | Promise<void>): number {
    return native.native_font_manager_add_listener((event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as FontManagerEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  static removeListener(listenerId: number): boolean {
    return native.native_font_manager_remove_listener(listenerId);
  }
}
