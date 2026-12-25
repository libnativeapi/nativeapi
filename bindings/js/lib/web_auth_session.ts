// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, wrapHandle, deliverEvent } from "./runtime.ts";
import { Window } from "./window.ts";

export const WebAuthStatus = {
  Completed: 0,
  UserCanceled: 1,
  InvalidUrl: 2,
  PresentationContextMissing: 3,
  SessionAlreadyActive: 4,
  BrowserUnavailable: 5,
  Failed: 6,
} as const;
export type WebAuthStatus = (typeof WebAuthStatus)[keyof typeof WebAuthStatus];

export interface WebAuthResult {
  status: WebAuthStatus;
  callbackUrl: string;
  errorMessage: string;
}

/** A native WebAuthSession, held through an owned handle. */
export class WebAuthSession extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_web_auth_session_free : undefined);
  }

  static create(authUrl: string, callbackScheme: string): WebAuthSession | null {
    const handle: bigint = native.native_web_auth_session_create(authUrl, callbackScheme);
    return handle ? new WebAuthSession(handle) : null;
  }

  static isSupported(): boolean {
    return native.native_web_auth_session_is_supported();
  }

  static isEphemeralSupported(): boolean {
    return native.native_web_auth_session_is_ephemeral_supported();
  }

  get authUrl(): string {
    return native.native_web_auth_session_get_auth_url(this.nativeHandle);
  }

  get callbackScheme(): string {
    return native.native_web_auth_session_get_callback_scheme(this.nativeHandle);
  }

  setCallbackHttpsTarget(host: string, path: string): void {
    native.native_web_auth_session_set_callback_https_target(this.nativeHandle, host, path);
  }

  get callbackHttpsHost(): string {
    return native.native_web_auth_session_get_callback_https_host(this.nativeHandle);
  }

  get callbackHttpsPath(): string {
    return native.native_web_auth_session_get_callback_https_path(this.nativeHandle);
  }

  setPrefersEphemeral(isEphemeral: boolean): void {
    native.native_web_auth_session_set_prefers_ephemeral(this.nativeHandle, isEphemeral);
  }

  get isPrefersEphemeral(): boolean {
    return native.native_web_auth_session_is_prefers_ephemeral(this.nativeHandle);
  }

  setParentWindow(window: Window | null): void {
    native.native_web_auth_session_set_parent_window(this.nativeHandle, window?.nativeHandle ?? 0n);
  }

  get parentWindow(): Window | null {
    return wrapHandle(Window, native.native_web_auth_session_get_parent_window(this.nativeHandle));
  }

  get isActive(): boolean {
    return native.native_web_auth_session_is_active(this.nativeHandle);
  }

  start(callback: (arg0: WebAuthResult) => void): boolean {
    return native.native_web_auth_session_start(this.nativeHandle, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [arg0] as const, (values) => callback(...values)));
  }

  cancel(): void {
    native.native_web_auth_session_cancel(this.nativeHandle);
  }
}
