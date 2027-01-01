// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, deliverEvent } from "./runtime.ts";
import { Image } from "./image.ts";

export const MediaSaveStatus = {
  Ok: 0,
  Cancelled: 1,
  PermissionDenied: 2,
  IoError: 3,
  Unsupported: 4,
} as const;
export type MediaSaveStatus = (typeof MediaSaveStatus)[keyof typeof MediaSaveStatus];

export interface MediaSaveResult {
  status: MediaSaveStatus;
  assetUri: string;
  errorMessage: string;
}

export class MediaLibrary {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_media_library_is_supported();
  }

  static saveImage(image: Image | null, albumName: string, callback: (arg0: MediaSaveResult) => void): void {
    native.native_media_library_save_image(image?.nativeHandle ?? 0n, albumName, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [arg0] as const, (values) => callback(...values)));
  }

  static saveImageFile(filePath: string, albumName: string, callback: (arg0: MediaSaveResult) => void): void {
    native.native_media_library_save_image_file(filePath, albumName, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [arg0] as const, (values) => callback(...values)));
  }

  static saveVideoFile(filePath: string, albumName: string, callback: (arg0: MediaSaveResult) => void): void {
    native.native_media_library_save_video_file(filePath, albumName, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [arg0] as const, (values) => callback(...values)));
  }
}
