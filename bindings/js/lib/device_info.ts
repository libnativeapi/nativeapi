// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native } from "./runtime.ts";

export const DeviceFormFactor = {
  Unknown: 0,
  Desktop: 1,
  Phone: 2,
  Tablet: 3,
  Foldable: 4,
  Wearable: 5,
  Tv: 6,
} as const;
export type DeviceFormFactor = (typeof DeviceFormFactor)[keyof typeof DeviceFormFactor];

export class DeviceInfo {
  private constructor() {}

  static getName(): string {
    return native.native_device_info_get_name();
  }

  static getModel(): string {
    return native.native_device_info_get_model();
  }

  static getManufacturer(): string {
    return native.native_device_info_get_manufacturer();
  }

  static getOsName(): string {
    return native.native_device_info_get_os_name();
  }

  static getOsVersion(): string {
    return native.native_device_info_get_os_version();
  }

  static getOsApiLevel(): number {
    return native.native_device_info_get_os_api_level();
  }

  static getFormFactor(): DeviceFormFactor {
    return native.native_device_info_get_form_factor();
  }

  static isTouchInputDetectionSupported(): boolean {
    return native.native_device_info_is_touch_input_detection_supported();
  }

  static hasTouchInput(): boolean {
    return native.native_device_info_has_touch_input();
  }

  static getKernelVersion(): string {
    return native.native_device_info_get_kernel_version();
  }

  static getArchitecture(): string {
    return native.native_device_info_get_architecture();
  }
}
