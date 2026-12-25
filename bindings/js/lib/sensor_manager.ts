// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, deliverEvent } from "./runtime.ts";

export const SensorType = {
  Unknown: 0,
  Accelerometer: 1,
  UserAccelerometer: 2,
  Gyroscope: 3,
  Magnetometer: 4,
  Proximity: 5,
  AmbientLight: 6,
  Barometer: 7,
  StepCounter: 8,
} as const;
export type SensorType = (typeof SensorType)[keyof typeof SensorType];

export const SensorSamplingRate = {
  Normal: 0,
  Ui: 1,
  Game: 2,
  Fastest: 3,
} as const;
export type SensorSamplingRate = (typeof SensorSamplingRate)[keyof typeof SensorSamplingRate];

export type SensorEvent =
  | { type: "vector"; sensorType: SensorType; sensorTimestampNs: number; x: number; y: number; z: number }
  | { type: "proximity"; sensorType: SensorType; sensorTimestampNs: number; isNear: boolean; distanceCm: number }
  | { type: "scalar"; sensorType: SensorType; sensorTimestampNs: number; value: number };

export class SensorManager {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_sensor_manager_is_supported();
  }

  static isSensorAvailable(type: SensorType): boolean {
    return native.native_sensor_manager_is_sensor_available(type);
  }

  static startSensor(type: SensorType, rate: SensorSamplingRate): boolean {
    return native.native_sensor_manager_start_sensor(type, rate);
  }

  static stopSensor(type: SensorType): boolean {
    return native.native_sensor_manager_stop_sensor(type);
  }

  static stopAllSensors(): void {
    native.native_sensor_manager_stop_all_sensors();
  }

  static isSensorActive(type: SensorType): boolean {
    return native.native_sensor_manager_is_sensor_active(type);
  }

  static setProximityScreenOffEnabled(isEnabled: boolean): boolean {
    return native.native_sensor_manager_set_proximity_screen_off_enabled(isEnabled);
  }

  static isProximityScreenOffEnabled(): boolean {
    return native.native_sensor_manager_is_proximity_screen_off_enabled();
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  static addListener(listener: (event: SensorEvent) => void | Promise<void>): number {
    return native.native_sensor_manager_add_listener((event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as SensorEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  static removeListener(listenerId: number): boolean {
    return native.native_sensor_manager_remove_listener(listenerId);
  }
}
