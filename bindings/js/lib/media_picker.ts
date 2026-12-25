// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, wrapHandle, deliverEvent } from "./runtime.ts";
import { type Size } from "./geometry.ts";
import { Image } from "./image.ts";

export const MediaType = {
  Unknown: 0,
  Image: 1,
  Video: 2,
  LivePhoto: 3,
} as const;
export type MediaType = (typeof MediaType)[keyof typeof MediaType];

export const MediaFilter = {
  Images: 0,
  Videos: 1,
  ImagesAndVideos: 2,
} as const;
export type MediaFilter = (typeof MediaFilter)[keyof typeof MediaFilter];

export const CameraDevice = {
  Rear: 0,
  Front: 1,
} as const;
export type CameraDevice = (typeof CameraDevice)[keyof typeof CameraDevice];

export const MediaPickStatus = {
  Ok: 0,
  Cancelled: 1,
  PermissionDenied: 2,
  Failed: 3,
  Unsupported: 4,
} as const;
export type MediaPickStatus = (typeof MediaPickStatus)[keyof typeof MediaPickStatus];

export interface MediaPickOptions {
  filter: MediaFilter;
  maxSelection: number;
  includeLivePhoto: boolean;
  maxDimensionPx: number;
  imageQuality: number;
}

export interface CameraCaptureOptions {
  captureType: MediaType;
  preferredCamera: CameraDevice;
  maxVideoDurationSeconds: number;
  imageQuality: number;
}

export interface CameraCaptureResult {
  status: MediaPickStatus;
  asset?: MediaAsset | null;
  errorMessage: string;
}

/** A native MediaAsset, held through an owned handle. */
export class MediaAsset extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_media_asset_free : undefined);
  }

  get mediaType(): MediaType {
    return native.native_media_asset_get_media_type(this.nativeHandle);
  }

  get sourceUri(): string {
    return native.native_media_asset_get_source_uri(this.nativeHandle);
  }

  get localPath(): string {
    return native.native_media_asset_get_local_path(this.nativeHandle);
  }

  get fileName(): string {
    return native.native_media_asset_get_file_name(this.nativeHandle);
  }

  get mimeType(): string {
    return native.native_media_asset_get_mime_type(this.nativeHandle);
  }

  get byteSize(): number {
    return native.native_media_asset_get_byte_size(this.nativeHandle);
  }

  get pixelSize(): Size {
    return native.native_media_asset_get_pixel_size(this.nativeHandle);
  }

  get duration(): number {
    return native.native_media_asset_get_duration(this.nativeHandle);
  }

  get pairedVideoLocalPath(): string | null {
    return native.native_media_asset_get_paired_video_local_path(this.nativeHandle);
  }

  loadThumbnail(maxDimensionPx: number, callback: (arg0: boolean, arg1: Image | null) => void): void {
    native.native_media_asset_load_thumbnail(this.nativeHandle, maxDimensionPx, (arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, (arg1 ? wrapHandle(Image, native.retainHandle(arg1)) : null)] as const, (values) => callback(...values)));
  }

  releaseLocalCopy(): boolean {
    return native.native_media_asset_release_local_copy(this.nativeHandle);
  }
}

/** A native MediaPickSession, held through an owned handle. */
export class MediaPickSession extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_media_pick_session_free : undefined);
  }

  get status(): MediaPickStatus {
    return native.native_media_pick_session_get_status(this.nativeHandle);
  }

  get errorMessage(): string {
    return native.native_media_pick_session_get_error_message(this.nativeHandle);
  }

  get assets(): MediaAsset[] {
    return (native.native_media_pick_session_get_assets(this.nativeHandle) as bigint[]).map((handle) => new MediaAsset(handle));
  }
}

export class MediaPicker {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_media_picker_is_supported();
  }

  static isCameraSupported(): boolean {
    return native.native_media_picker_is_camera_supported();
  }

  static pickMedia(options: MediaPickOptions, callback: (arg0: MediaPickSession | null) => void): void {
    native.native_media_picker_pick_media(options, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [(arg0 ? wrapHandle(MediaPickSession, native.retainHandle(arg0)) : null)] as const, (values) => callback(...values)));
  }

  static captureFromCamera(options: CameraCaptureOptions, callback: (arg0: CameraCaptureResult) => void): void {
    native.native_media_picker_capture_from_camera(options, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [({ ...arg0, asset: (arg0.asset ? wrapHandle(MediaAsset, native.retainHandle(arg0.asset)) : null) })] as const, (values) => callback(...values)));
  }
}
