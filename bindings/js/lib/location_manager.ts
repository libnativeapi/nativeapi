// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, wrapHandle, deliverEvent } from "./runtime.ts";

export type LocationRequestId = number;

export const LocationAccuracy = {
  Reduced: 0,
  HundredMeters: 1,
  TenMeters: 2,
  Best: 3,
  BestForNavigation: 4,
} as const;
export type LocationAccuracy = (typeof LocationAccuracy)[keyof typeof LocationAccuracy];

export const LocationStatus = {
  Ok: 0,
  Cancelled: 1,
  PermissionDenied: 2,
  ServiceDisabled: 3,
  Timeout: 4,
  NetworkError: 5,
  Failed: 6,
  Unsupported: 7,
} as const;
export type LocationStatus = (typeof LocationStatus)[keyof typeof LocationStatus];

export interface LocationOptions {
  accuracy: LocationAccuracy;
  distanceFilterMeters: number;
  intervalMs: number;
  timeoutMs: number;
  allowBackground: boolean;
}

export interface Location {
  latitude: number;
  longitude: number;
  altitude: number;
  horizontalAccuracy: number;
  verticalAccuracy: number;
  speedMps: number;
  courseDegrees: number;
  timestampMs: number;
  isMock: boolean;
}

export interface LocationQueryResult {
  status: LocationStatus;
  location: Location;
  errorMessage: string;
}

export type LocationEvent =
  | { type: "updated"; location: Location }
  | { type: "failed"; status: LocationStatus; message: string | null };

/** A native GeoPlace, held through an owned handle. */
export class GeoPlace extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_geo_place_free : undefined);
  }

  get name(): string {
    return native.native_geo_place_get_name(this.nativeHandle);
  }

  get formattedAddress(): string {
    return native.native_geo_place_get_formatted_address(this.nativeHandle);
  }

  get country(): string {
    return native.native_geo_place_get_country(this.nativeHandle);
  }

  get countryCode(): string {
    return native.native_geo_place_get_country_code(this.nativeHandle);
  }

  get administrativeArea(): string {
    return native.native_geo_place_get_administrative_area(this.nativeHandle);
  }

  get locality(): string {
    return native.native_geo_place_get_locality(this.nativeHandle);
  }

  get subLocality(): string {
    return native.native_geo_place_get_sub_locality(this.nativeHandle);
  }

  get thoroughfare(): string {
    return native.native_geo_place_get_thoroughfare(this.nativeHandle);
  }

  get postalCode(): string {
    return native.native_geo_place_get_postal_code(this.nativeHandle);
  }

  get latitude(): number {
    return native.native_geo_place_get_latitude(this.nativeHandle);
  }

  get longitude(): number {
    return native.native_geo_place_get_longitude(this.nativeHandle);
  }
}

/** A native GeocodeSession, held through an owned handle. */
export class GeocodeSession extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_geocode_session_free : undefined);
  }

  get status(): LocationStatus {
    return native.native_geocode_session_get_status(this.nativeHandle);
  }

  get errorMessage(): string {
    return native.native_geocode_session_get_error_message(this.nativeHandle);
  }

  get places(): GeoPlace[] {
    return (native.native_geocode_session_get_places(this.nativeHandle) as bigint[]).map((handle) => new GeoPlace(handle));
  }
}

export class LocationManager {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_location_manager_is_supported();
  }

  static isGeocodingSupported(): boolean {
    return native.native_location_manager_is_geocoding_supported();
  }

  static isLocationServiceEnabled(): boolean {
    return native.native_location_manager_is_location_service_enabled();
  }

  static requestSingleLocation(options: LocationOptions, callback: (arg0: LocationQueryResult) => void): LocationRequestId {
    return native.native_location_manager_request_single_location(options, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [({ ...arg0, location: arg0.location })] as const, (values) => callback(...values)));
  }

  static cancelSingleLocation(requestId: LocationRequestId): boolean {
    return native.native_location_manager_cancel_single_location(requestId);
  }

  static isSingleLocationPending(requestId: LocationRequestId): boolean {
    return native.native_location_manager_is_single_location_pending(requestId);
  }

  static startUpdating(options: LocationOptions): boolean {
    return native.native_location_manager_start_updating(options);
  }

  static stopUpdating(): void {
    native.native_location_manager_stop_updating();
  }

  static isUpdating(): boolean {
    return native.native_location_manager_is_updating();
  }

  static reverseGeocode(latitude: number, longitude: number, locale: string, callback: (arg0: GeocodeSession | null) => void): void {
    native.native_location_manager_reverse_geocode(latitude, longitude, locale, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [(arg0 ? wrapHandle(GeocodeSession, native.retainHandle(arg0)) : null)] as const, (values) => callback(...values)));
  }

  static geocodeAddress(address: string, locale: string, callback: (arg0: GeocodeSession | null) => void): void {
    native.native_location_manager_geocode_address(address, locale, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [(arg0 ? wrapHandle(GeocodeSession, native.retainHandle(arg0)) : null)] as const, (values) => callback(...values)));
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  static addListener(listener: (event: LocationEvent) => void | Promise<void>): number {
    return native.native_location_manager_add_listener((event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as LocationEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  static removeListener(listenerId: number): boolean {
    return native.native_location_manager_remove_listener(listenerId);
  }
}
