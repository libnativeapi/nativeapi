// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native } from "./runtime.ts";

export class InAppReview {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_in_app_review_is_supported();
  }

  static requestReview(callback: (arg0: boolean) => void): void {
    native.native_in_app_review_request_review(callback);
  }

  static openStoreListing(appId: string, callback: (arg0: boolean) => void): void {
    native.native_in_app_review_open_store_listing(appId, callback);
  }
}
