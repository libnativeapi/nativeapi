// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject } from "./runtime.ts";

export const SecureStorageAccessibility = {
  AfterFirstUnlock: 0,
  WhenUnlocked: 1,
  AfterFirstUnlockThisDeviceOnly: 2,
  WhenUnlockedThisDeviceOnly: 3,
} as const;
export type SecureStorageAccessibility = (typeof SecureStorageAccessibility)[keyof typeof SecureStorageAccessibility];

export const SecureStorageStatus = {
  Ok: 0,
  NotFound: 1,
  AccessDenied: 2,
  DeviceLocked: 3,
  InvalidArgument: 4,
  TooLarge: 5,
  IoError: 6,
  Unsupported: 7,
} as const;
export type SecureStorageStatus = (typeof SecureStorageStatus)[keyof typeof SecureStorageStatus];

export interface SecureReadResult {
  status: SecureStorageStatus;
  value: string;
}

/** A native SecureStorage, held through an owned handle. */
export class SecureStorage extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_secure_storage_free : undefined);
  }

  static create(): SecureStorage | null {
    const handle: bigint = native.native_secure_storage_create();
    return handle ? new SecureStorage(handle) : null;
  }

  static createWithScope(scope: string): SecureStorage | null {
    const handle: bigint = native.native_secure_storage_create_with_scope(scope);
    return handle ? new SecureStorage(handle) : null;
  }

  static isSupported(): boolean {
    return native.native_secure_storage_is_supported();
  }

  static isAvailable(): boolean {
    return native.native_secure_storage_is_available();
  }

  setAccessibility(accessibility: SecureStorageAccessibility): void {
    native.native_secure_storage_set_accessibility(this.nativeHandle, accessibility);
  }

  get accessibility(): SecureStorageAccessibility {
    return native.native_secure_storage_get_accessibility(this.nativeHandle);
  }

  setInteractionAllowed(isInteractionAllowed: boolean): void {
    native.native_secure_storage_set_interaction_allowed(this.nativeHandle, isInteractionAllowed);
  }

  get isInteractionAllowed(): boolean {
    return native.native_secure_storage_is_interaction_allowed(this.nativeHandle);
  }

  set(key: string, value: string): boolean {
    return native.native_secure_storage_set(this.nativeHandle, key, value);
  }

  get(key: string, defaultValue: string): string {
    return native.native_secure_storage_get(this.nativeHandle, key, defaultValue);
  }

  remove(key: string): boolean {
    return native.native_secure_storage_remove(this.nativeHandle, key);
  }

  clear(): boolean {
    return native.native_secure_storage_clear(this.nativeHandle);
  }

  contains(key: string): boolean {
    return native.native_secure_storage_contains(this.nativeHandle, key);
  }

  get keys(): string[] {
    return native.native_secure_storage_get_keys(this.nativeHandle);
  }

  get size(): number {
    return native.native_secure_storage_get_size(this.nativeHandle);
  }

  get all(): Record<string, string> {
    return native.native_secure_storage_get_all(this.nativeHandle);
  }

  read(key: string): SecureReadResult {
    return native.native_secure_storage_read(this.nativeHandle, key);
  }

  writeBase64(key: string, base64Data: string): boolean {
    return native.native_secure_storage_write_base64(this.nativeHandle, key, base64Data);
  }

  readBase64(key: string): SecureReadResult {
    return native.native_secure_storage_read_base64(this.nativeHandle, key);
  }

  getKeysWithPrefix(prefix: string): string[] {
    return native.native_secure_storage_get_keys_with_prefix(this.nativeHandle, prefix);
  }

  get scope(): string {
    return native.native_secure_storage_get_scope(this.nativeHandle);
  }
}
