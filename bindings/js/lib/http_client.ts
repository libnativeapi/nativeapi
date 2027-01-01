// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, deliverEvent } from "./runtime.ts";

export type HttpClientId = number;

export const HttpMethod = {
  Get: 0,
  Head: 1,
} as const;
export type HttpMethod = (typeof HttpMethod)[keyof typeof HttpMethod];

export const HttpErrorCode = {
  None: 0,
  Cancelled: 1,
  Timeout: 2,
  ConnectionFailed: 3,
  InvalidUrl: 4,
  ResponseTooLarge: 5,
  IoError: 6,
  Unsupported: 7,
} as const;
export type HttpErrorCode = (typeof HttpErrorCode)[keyof typeof HttpErrorCode];

export interface HttpRequestOptions {
  method: HttpMethod;
  headers: Record<string, string>;
  rangeStart: number;
  rangeEnd: number;
  timeoutMs: number;
  maxResponseBytes: number;
}

export interface HttpResponse {
  statusCode: number;
  headers: Record<string, string>;
  body: Uint8Array;
  contentLength: number;
  bytesReceived: number;
  error: HttpErrorCode;
  errorMessage: string;
}

export type HttpClientEvent =
  | { type: "progress"; clientId: HttpClientId; bytesReceived: number; contentLength: number }
  | { type: "response"; clientId: HttpClientId; statusCode: number; headers: Record<string, string>; body: Uint8Array; contentLength: number; bytesReceived: number; error: HttpErrorCode; errorMessage: string | null; response: HttpResponse };

/** A native HttpClient, held through an owned handle. */
export class HttpClient extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_http_client_free : undefined);
  }

  static create(): HttpClient | null {
    const handle: bigint = native.native_http_client_create();
    return handle ? new HttpClient(handle) : null;
  }

  static isSupported(): boolean {
    return native.native_http_client_is_supported();
  }

  get id(): HttpClientId {
    return native.native_http_client_get_id(this.nativeHandle);
  }

  start(url: string, options: HttpRequestOptions): boolean {
    return native.native_http_client_start(this.nativeHandle, url, options);
  }

  cancel(): void {
    native.native_http_client_cancel(this.nativeHandle);
  }

  get isActive(): boolean {
    return native.native_http_client_is_active(this.nativeHandle);
  }

  get url(): string {
    return native.native_http_client_get_url(this.nativeHandle);
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  addListener(listener: (event: HttpClientEvent) => void | Promise<void>): number {
    return native.native_http_client_add_listener(this.nativeHandle, (event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as HttpClientEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  removeListener(listenerId: number): boolean {
    return native.native_http_client_remove_listener(this.nativeHandle, listenerId);
  }
}
