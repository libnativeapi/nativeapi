// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, wrapHandle, deliverEvent } from "./runtime.ts";

export const Permission = {
  Unknown: 0,
  Camera: 1,
  Microphone: 2,
  PhotosRead: 3,
  PhotosAdd: 4,
  AudioMediaRead: 5,
  LocationWhenInUse: 6,
  LocationAlways: 7,
  LocationCoarse: 8,
  Notifications: 9,
  Bluetooth: 10,
  Contacts: 11,
  Calendar: 12,
  Reminders: 13,
  Sensors: 14,
  PasteboardRead: 15,
} as const;
export type Permission = (typeof Permission)[keyof typeof Permission];

export const PermissionStatus = {
  NotDetermined: 0,
  Granted: 1,
  Limited: 2,
  Denied: 3,
  PermanentlyDenied: 4,
  Restricted: 5,
} as const;
export type PermissionStatus = (typeof PermissionStatus)[keyof typeof PermissionStatus];

export interface PermissionRequestItem {
  permission: Permission;
}

export interface PermissionResult {
  permission: Permission;
  status: PermissionStatus;
  errorMessage: string;
}

/** A native PermissionBatchResult, held through an owned handle. */
export class PermissionBatchResult extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_permission_batch_result_free : undefined);
  }

  get permissions(): Permission[] {
    return native.native_permission_batch_result_get_permissions(this.nativeHandle);
  }

  get statuses(): PermissionStatus[] {
    return native.native_permission_batch_result_get_statuses(this.nativeHandle);
  }

  getStatusFor(permission: Permission): PermissionStatus {
    return native.native_permission_batch_result_get_status_for(this.nativeHandle, permission);
  }

  get isAllGranted(): boolean {
    return native.native_permission_batch_result_is_all_granted(this.nativeHandle);
  }

  get errorMessage(): string {
    return native.native_permission_batch_result_get_error_message(this.nativeHandle);
  }
}

export class PermissionManager {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_permission_manager_is_supported();
  }

  static isPermissionSupported(permission: Permission): boolean {
    return native.native_permission_manager_is_permission_supported(permission);
  }

  static getStatus(permission: Permission): PermissionStatus {
    return native.native_permission_manager_get_status(permission);
  }

  static isRationaleRecommended(permission: Permission): boolean {
    return native.native_permission_manager_is_rationale_recommended(permission);
  }

  static request(permission: Permission, callback: (arg0: PermissionResult) => void): void {
    native.native_permission_manager_request(permission, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [arg0] as const, (values) => callback(...values)));
  }

  static requestMultiple(items: PermissionRequestItem[], callback: (arg0: PermissionBatchResult | null) => void): void {
    native.native_permission_manager_request_multiple(items, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [(arg0 ? wrapHandle(PermissionBatchResult, native.retainHandle(arg0)) : null)] as const, (values) => callback(...values)));
  }

  static openAppSettingsAsync(callback: (arg0: boolean) => void): void {
    native.native_permission_manager_open_app_settings_async(callback);
  }
}
