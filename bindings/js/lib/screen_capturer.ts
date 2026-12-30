// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, wrapHandle, deliverEvent } from "./runtime.ts";
import { CaptureSource, CaptureSourceType } from "./capture_source.ts";
import { type Rectangle, type Size } from "./geometry.ts";
import { Image } from "./image.ts";
import { View, ViewBackend } from "./view.ts";
import { Window } from "./window.ts";

export type ViewCaptureRequestId = number;

export const ViewCaptureMethod = {
  Auto: 0,
  DirectSnapshot: 1,
  WindowCrop: 2,
} as const;
export type ViewCaptureMethod = (typeof ViewCaptureMethod)[keyof typeof ViewCaptureMethod];

export const ViewCapturePixelFormat = {
  Unknown: 0,
  Bgra8Premultiplied: 1,
  Bgra8Straight: 2,
  Rgba8Premultiplied: 3,
  Rgba8Straight: 4,
} as const;
export type ViewCapturePixelFormat = (typeof ViewCapturePixelFormat)[keyof typeof ViewCapturePixelFormat];

export const ViewCaptureColorSpace = {
  Unknown: 0,
  Srgb: 1,
} as const;
export type ViewCaptureColorSpace = (typeof ViewCaptureColorSpace)[keyof typeof ViewCaptureColorSpace];

export const ViewCaptureOcclusionBehavior = {
  Unknown: 0,
  Excluded: 1,
  MayOcclude: 2,
} as const;
export type ViewCaptureOcclusionBehavior = (typeof ViewCaptureOcclusionBehavior)[keyof typeof ViewCaptureOcclusionBehavior];

export const ViewCaptureStatus = {
  None: 0,
  Succeeded: 1,
  NotMounted: 2,
  Hidden: 3,
  EmptyRegion: 4,
  InvalidRegion: 5,
  PermissionDenied: 6,
  WindowDestroyed: 7,
  Cancelled: 8,
  Unsupported: 9,
  Failed: 10,
} as const;
export type ViewCaptureStatus = (typeof ViewCaptureStatus)[keyof typeof ViewCaptureStatus];

export interface ViewCaptureOptions {
  method: ViewCaptureMethod;
  windowSource?: CaptureSource | null;
  clipToAncestors: boolean;
  preserveTransparency: boolean;
  includeCursor: boolean;
  regionEnabled: boolean;
  region: Rectangle;
}

export interface ViewCaptureResult {
  status: ViewCaptureStatus;
  method: ViewCaptureMethod;
  viewBackend: ViewBackend;
  image?: Image | null;
  pixelSize: Size;
  scaleFactor: number;
  pixelFormat: ViewCapturePixelFormat;
  colorSpace: ViewCaptureColorSpace;
  occlusionBehavior: ViewCaptureOcclusionBehavior;
  logicalBounds: Rectangle;
  pixelBounds: Rectangle;
  preservesTransparency: boolean;
  errorMessage: string;
}

export interface CaptureSourceSelectionOptions {
  allowDisplays: boolean;
  allowWindows: boolean;
  parentWindow?: Window | null;
}

export interface ScreenCaptureOptions {
  includeCursor: boolean;
  excludeOwnWindows: boolean;
  cropEnabled: boolean;
  crop: Rectangle;
}

export class ScreenCapturer {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_screen_capturer_is_supported();
  }

  static hasPermission(): boolean {
    return native.native_screen_capturer_has_permission();
  }

  static requestPermission(): boolean {
    return native.native_screen_capturer_request_permission();
  }

  static openPermissionSettings(): boolean {
    return native.native_screen_capturer_open_permission_settings();
  }

  static isSourceSelectionSupported(): boolean {
    return native.native_screen_capturer_is_source_selection_supported();
  }

  static isDirectCaptureSupported(type: CaptureSourceType): boolean {
    return native.native_screen_capturer_is_direct_capture_supported(type);
  }

  static selectSource(options: CaptureSourceSelectionOptions, callback: (arg0: boolean, arg1: CaptureSource | null) => void): void {
    native.native_screen_capturer_select_source(({ ...options, parentWindow: options.parentWindow?.nativeHandle ?? 0n }), (arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, (arg1 ? wrapHandle(CaptureSource, native.retainHandle(arg1)) : null)] as const, (values) => callback(...values)));
  }

  static capture(source: CaptureSource | null, options: ScreenCaptureOptions, callback: (arg0: boolean, arg1: Image | null) => void): void {
    native.native_screen_capturer_capture(source?.nativeHandle ?? 0n, ({ ...options, crop: options.crop }), (arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, (arg1 ? wrapHandle(Image, native.retainHandle(arg1)) : null)] as const, (values) => callback(...values)));
  }

  static isViewCaptureSupported(method: ViewCaptureMethod): boolean {
    return native.native_screen_capturer_is_view_capture_supported(method);
  }

  static isViewCaptureSupportedForBackend(backend: ViewBackend, method: ViewCaptureMethod): boolean {
    return native.native_screen_capturer_is_view_capture_supported_for_backend(backend, method);
  }

  static captureView(view: View | null, options: ViewCaptureOptions, callback: (arg0: ViewCaptureResult) => void): ViewCaptureRequestId {
    return native.native_screen_capturer_capture_view(view?.nativeHandle ?? 0n, ({ ...options, windowSource: options.windowSource?.nativeHandle ?? 0n, region: options.region }), (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [({ ...arg0, image: (arg0.image ? wrapHandle(Image, native.retainHandle(arg0.image)) : null), pixelSize: arg0.pixelSize, logicalBounds: arg0.logicalBounds, pixelBounds: arg0.pixelBounds })] as const, (values) => callback(...values)));
  }

  static cancelViewCapture(requestId: ViewCaptureRequestId): boolean {
    return native.native_screen_capturer_cancel_view_capture(requestId);
  }

  static isViewCapturePending(requestId: ViewCaptureRequestId): boolean {
    return native.native_screen_capturer_is_view_capture_pending(requestId);
  }
}
