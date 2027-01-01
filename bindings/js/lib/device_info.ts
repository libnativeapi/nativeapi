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

export const DesktopEnvironment = {
  Unknown: 0,
  Gnome: 1,
  Kde: 2,
  Ubuntu: 3,
  Hyprland: 4,
  Omarchy: 5,
  Xfce: 6,
  Cinnamon: 7,
  Mate: 8,
  Lxqt: 9,
  Unity: 10,
} as const;
export type DesktopEnvironment = (typeof DesktopEnvironment)[keyof typeof DesktopEnvironment];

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

  static getDesktopEnvironment(): DesktopEnvironment {
    return native.native_device_info_get_desktop_environment();
  }

  static resolveDesktopEnvironment(environment: string[], osName: string): DesktopEnvironment {
    return native.native_device_info_resolve_desktop_environment(environment, osName);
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
