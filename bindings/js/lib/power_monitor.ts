// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, deliverEvent } from "./runtime.ts";

export const BatteryState = {
  Unknown: 0,
  Unplugged: 1,
  Charging: 2,
  Full: 3,
  NoBattery: 4,
} as const;
export type BatteryState = (typeof BatteryState)[keyof typeof BatteryState];

export const ThermalState = {
  Unknown: 0,
  Nominal: 1,
  Fair: 2,
  Serious: 3,
  Critical: 4,
} as const;
export type ThermalState = (typeof ThermalState)[keyof typeof ThermalState];

export type PowerEvent =
  | { type: "batteryChanged"; batteryLevel: number; batteryState: BatteryState }
  | { type: "saveModeChanged"; isPowerSaveMode: boolean }
  | { type: "thermalStateChanged"; thermalState: ThermalState }
  | { type: "systemSuspended" }
  | { type: "systemResumed" };

export class PowerMonitor {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_power_monitor_is_supported();
  }

  static getBatteryLevel(): number {
    return native.native_power_monitor_get_battery_level();
  }

  static getBatteryState(): BatteryState {
    return native.native_power_monitor_get_battery_state();
  }

  static isPowerSaveMode(): boolean {
    return native.native_power_monitor_is_power_save_mode();
  }

  static getThermalState(): ThermalState {
    return native.native_power_monitor_get_thermal_state();
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  static addListener(listener: (event: PowerEvent) => void | Promise<void>): number {
    return native.native_power_monitor_add_listener((event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as PowerEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  static removeListener(listenerId: number): boolean {
    return native.native_power_monitor_remove_listener(listenerId);
  }
}
