// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, deliverEvent } from "./runtime.ts";

export const NetworkConnectivity = {
  Unknown: 0,
  None: 1,
  Local: 2,
  Validated: 3,
} as const;
export type NetworkConnectivity = (typeof NetworkConnectivity)[keyof typeof NetworkConnectivity];

export const NetworkTransport = {
  None: 0,
  Wifi: 1,
  Cellular: 2,
  Ethernet: 3,
  Vpn: 4,
  Bluetooth: 5,
  Loopback: 6,
  Other: 7,
} as const;
export type NetworkTransport = (typeof NetworkTransport)[keyof typeof NetworkTransport];

export const CellularGeneration = {
  Unknown: 0,
  Gen2G: 1,
  Gen3G: 2,
  Gen4G: 3,
  Gen5G: 4,
} as const;
export type CellularGeneration = (typeof CellularGeneration)[keyof typeof CellularGeneration];

export interface NetworkState {
  connectivity: NetworkConnectivity;
  primaryTransport: NetworkTransport;
  cellularGeneration: CellularGeneration;
  isOnline: boolean;
  isMetered: boolean;
  isConstrained: boolean;
  isVpnActive: boolean;
}

export type NetworkEvent =
  | { type: "changed"; state: NetworkState };

export class NetworkMonitor {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_network_monitor_is_supported();
  }

  static getState(): NetworkState {
    return native.native_network_monitor_get_state();
  }

  static getActiveTransports(): NetworkTransport[] {
    return native.native_network_monitor_get_active_transports();
  }

  static isOnline(): boolean {
    return native.native_network_monitor_is_online();
  }

  static isMetered(): boolean {
    return native.native_network_monitor_is_metered();
  }

  static isConstrained(): boolean {
    return native.native_network_monitor_is_constrained();
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  static addListener(listener: (event: NetworkEvent) => void | Promise<void>): number {
    return native.native_network_monitor_add_listener((event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as NetworkEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  static removeListener(listenerId: number): boolean {
    return native.native_network_monitor_remove_listener(listenerId);
  }
}
