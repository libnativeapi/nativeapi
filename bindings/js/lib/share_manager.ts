// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, deliverEvent } from "./runtime.ts";
import { type Rectangle } from "./geometry.ts";
import { Image } from "./image.ts";
import { Window } from "./window.ts";

export const ShareStatus = {
  None: 0,
  Completed: 1,
  Canceled: 2,
  Failed: 3,
  Unsupported: 4,
} as const;
export type ShareStatus = (typeof ShareStatus)[keyof typeof ShareStatus];

export interface ShareContent {
  text?: string | null;
  url?: string | null;
  title?: string | null;
  image?: Image | null;
  filePaths?: string[];
  mimeType: string;
  parentWindow?: Window | null;
}

export interface ShareResult {
  status: ShareStatus;
  chosenTarget: string;
  errorMessage: string;
}

export class ShareManager {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_share_manager_is_supported();
  }

  static share(content: ShareContent, callback: (arg0: ShareResult) => void): void {
    native.native_share_manager_share(({ ...content, image: content.image?.nativeHandle ?? 0n, parentWindow: content.parentWindow?.nativeHandle ?? 0n }), (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [arg0] as const, (values) => callback(...values)));
  }

  static shareAnchored(content: ShareContent, anchorRect: Rectangle, callback: (arg0: ShareResult) => void): void {
    native.native_share_manager_share_anchored(({ ...content, image: content.image?.nativeHandle ?? 0n, parentWindow: content.parentWindow?.nativeHandle ?? 0n }), anchorRect, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [arg0] as const, (values) => callback(...values)));
  }
}
