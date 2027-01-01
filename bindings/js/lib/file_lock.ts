// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject } from "./runtime.ts";

export type FileLockId = number;

/** A native FileLock, held through an owned handle. */
export class FileLock extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_file_lock_free : undefined);
  }

  static create(path: string): FileLock | null {
    const handle: bigint = native.native_file_lock_create(path);
    return handle ? new FileLock(handle) : null;
  }

  static isSupported(): boolean {
    return native.native_file_lock_is_supported();
  }

  get id(): FileLockId {
    return native.native_file_lock_get_id(this.nativeHandle);
  }

  get path(): string {
    return native.native_file_lock_get_path(this.nativeHandle);
  }

  lock(): boolean {
    return native.native_file_lock_lock(this.nativeHandle);
  }

  tryLock(): boolean {
    return native.native_file_lock_try_lock(this.nativeHandle);
  }

  unlock(): boolean {
    return native.native_file_lock_unlock(this.nativeHandle);
  }

  get isLocked(): boolean {
    return native.native_file_lock_is_locked(this.nativeHandle);
  }
}
