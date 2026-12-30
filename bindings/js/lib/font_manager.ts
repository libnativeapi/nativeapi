// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, deliverEvent } from "./runtime.ts";

export const FontMatchStatus = {
  Unavailable: 0,
  Resolved: 1,
} as const;
export type FontMatchStatus = (typeof FontMatchStatus)[keyof typeof FontMatchStatus];

export const FontFallbackGranularity = {
  Unavailable: 0,
  Family: 1,
  Face: 2,
  GlyphRun: 3,
} as const;
export type FontFallbackGranularity = (typeof FontFallbackGranularity)[keyof typeof FontFallbackGranularity];

export const FontWeightMatchingMode = {
  Unavailable: 0,
  DiscreteFaces: 1,
  VariableAxis: 2,
} as const;
export type FontWeightMatchingMode = (typeof FontWeightMatchingMode)[keyof typeof FontWeightMatchingMode];

export interface FontFamilyInfo {
  name: string;
  displayName: string;
  isMonospace: boolean;
  isAvailable: boolean;
}

export interface FontMatchOptions {
  fontFamily: string;
  fontSize: number;
  fontWeight: number;
  italic: boolean;
  sampleText: string;
}

export interface FontMatchResult {
  status: FontMatchStatus;
  isAvailable: boolean;
  backend: string;
  requestedFamily: string;
  resolvedFamily: string;
  resolvedFace: string;
  postscriptName: string;
  fontSize: number;
  requestedWeight: number;
  resolvedWeight: number;
  requestedItalic: boolean;
  resolvedItalic: boolean;
  isVariableFont: boolean;
  isSyntheticBold: boolean;
  isSyntheticItalic: boolean;
  isFamilyFallback: boolean;
  isWeightApproximated: boolean;
  isGlyphFallback: boolean;
  isFallback: boolean;
  fallbackGranularity: FontFallbackGranularity;
  glyphFallbackFamilies?: string[];
}

export interface FontFaceInfo {
  isAvailable: boolean;
  familyName: string;
  faceName: string;
  postscriptName: string;
  weight: number;
  italic: boolean;
  isVariable: boolean;
  minWeight: number;
  maxWeight: number;
}

export interface FontFamilyCapabilities {
  isAvailable: boolean;
  backend: string;
  requestedFamily: string;
  resolvedFamily: string;
  weightMatchingMode: FontWeightMatchingMode;
  isVariableWeight: boolean;
  minWeight: number;
  maxWeight: number;
  supportsItalic: boolean;
  fallbackGranularity: FontFallbackGranularity;
  faceCount: number;
  faceNames?: string[];
}

export type FontManagerEvent =
  | { type: "fontListChanged"; addedFamilies: string[]; removedFamilies: string[] };

export class FontManager {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_font_manager_is_supported();
  }

  static isFontMatchingSupported(): boolean {
    return native.native_font_manager_is_font_matching_supported();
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

  static resolveFont(options: FontMatchOptions): FontMatchResult {
    return native.native_font_manager_resolve_font(options);
  }

  static getFamilyCapabilities(familyName: string): FontFamilyCapabilities {
    return native.native_font_manager_get_family_capabilities(familyName);
  }

  static getFamilyFaceAt(familyName: string, index: number): FontFaceInfo {
    return native.native_font_manager_get_family_face_at(familyName, index);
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
