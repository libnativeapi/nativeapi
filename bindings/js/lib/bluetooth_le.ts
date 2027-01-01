// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, wrapHandle, deliverEvent } from "./runtime.ts";

export const BleAdapterState = {
  Unknown: 0,
  Unsupported: 1,
  Unauthorized: 2,
  PoweredOff: 3,
  PoweredOn: 4,
} as const;
export type BleAdapterState = (typeof BleAdapterState)[keyof typeof BleAdapterState];

export const BleConnectionState = {
  Disconnected: 0,
  Connecting: 1,
  Connected: 2,
  Disconnecting: 3,
} as const;
export type BleConnectionState = (typeof BleConnectionState)[keyof typeof BleConnectionState];

export type BlePeripheralEvent =
  | { type: "bleConnectionStateChanged"; state: BleConnectionState }
  | { type: "bleCharacteristicChanged"; serviceUuid: string | null; characteristicUuid: string | null; valueBase64: string | null };

export type BleEvent =
  | { type: "stateChanged"; state: BleAdapterState }
  | { type: "peripheralDiscovered"; peripheral: BlePeripheral | null; rssi: number; serviceUuids: string[] };

/** A native BlePeripheral, held through an owned handle. */
export class BlePeripheral extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_ble_peripheral_free : undefined);
  }

  get identifier(): string {
    return native.native_ble_peripheral_get_identifier(this.nativeHandle);
  }

  get name(): string {
    return native.native_ble_peripheral_get_name(this.nativeHandle);
  }

  get rssi(): number {
    return native.native_ble_peripheral_get_rssi(this.nativeHandle);
  }

  get connectionState(): BleConnectionState {
    return native.native_ble_peripheral_get_connection_state(this.nativeHandle);
  }

  get mtu(): number {
    return native.native_ble_peripheral_get_mtu(this.nativeHandle);
  }

  connect(callback: (arg0: boolean) => void): void {
    native.native_ble_peripheral_connect(this.nativeHandle, callback);
  }

  disconnect(): void {
    native.native_ble_peripheral_disconnect(this.nativeHandle);
  }

  discoverServices(callback: (arg0: boolean, arg1: string[]) => void): void {
    native.native_ble_peripheral_discover_services(this.nativeHandle, (arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, arg1] as const, (values) => callback(...values)));
  }

  discoverServicesAsync(): Promise<string[]> {
    return new Promise((resolve, reject) => this.discoverServices((success, value) => {
      if (success) resolve(value);
      else reject(new Error("nativeapi: operation failed"));
    }));
  }

  discoverCharacteristics(serviceUuid: string, callback: (arg0: boolean, arg1: string[]) => void): void {
    native.native_ble_peripheral_discover_characteristics(this.nativeHandle, serviceUuid, (arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, arg1] as const, (values) => callback(...values)));
  }

  readCharacteristicBase64(serviceUuid: string, characteristicUuid: string, callback: (arg0: boolean, arg1: string | null) => void): void {
    native.native_ble_peripheral_read_characteristic_base64(this.nativeHandle, serviceUuid, characteristicUuid, (arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, arg1] as const, (values) => callback(...values)));
  }

  writeCharacteristicBase64(serviceUuid: string, characteristicUuid: string, valueBase64: string, withResponse: boolean, callback: (arg0: boolean) => void): void {
    native.native_ble_peripheral_write_characteristic_base64(this.nativeHandle, serviceUuid, characteristicUuid, valueBase64, withResponse, callback);
  }

  setCharacteristicNotification(serviceUuid: string, characteristicUuid: string, enabled: boolean, callback: (arg0: boolean) => void): void {
    native.native_ble_peripheral_set_characteristic_notification(this.nativeHandle, serviceUuid, characteristicUuid, enabled, callback);
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  addListener(listener: (event: BlePeripheralEvent) => void | Promise<void>): number {
    return native.native_ble_peripheral_add_listener(this.nativeHandle, (event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as BlePeripheralEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  removeListener(listenerId: number): boolean {
    return native.native_ble_peripheral_remove_listener(this.nativeHandle, listenerId);
  }
}

export class BleCentralManager {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_ble_central_manager_is_supported();
  }

  static getState(): BleAdapterState {
    return native.native_ble_central_manager_get_state();
  }

  static startScan(serviceUuids: string[]): boolean {
    return native.native_ble_central_manager_start_scan(serviceUuids);
  }

  static stopScan(): void {
    native.native_ble_central_manager_stop_scan();
  }

  static isScanning(): boolean {
    return native.native_ble_central_manager_is_scanning();
  }

  static getPeripheral(identifier: string): BlePeripheral | null {
    return wrapHandle(BlePeripheral, native.native_ble_central_manager_get_peripheral(identifier));
  }

  static getConnectedPeripherals(): BlePeripheral[] {
    return (native.native_ble_central_manager_get_connected_peripherals() as bigint[]).map((handle) => new BlePeripheral(handle));
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  static addListener(listener: (event: BleEvent) => void | Promise<void>): number {
    return native.native_ble_central_manager_add_listener((event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        if (typeof event.peripheral === "bigint") {
          event.peripheral = event.peripheral ? new BlePeripheral(event.peripheral, false) : null;
        }
        return event as unknown as BleEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  static removeListener(listenerId: number): boolean {
    return native.native_ble_central_manager_remove_listener(listenerId);
  }
}
