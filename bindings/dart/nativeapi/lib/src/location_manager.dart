// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// Raw C enum conversion for [LocationAccuracy].
extension LocationAccuracyNativeRaw on LocationAccuracy {
  /// The corresponding raw C enum value.
  c.native_location_accuracy_t get raw =>
      c.native_location_accuracy_t.fromValue(value);
}

/// Raw C enum conversion for [LocationStatus].
extension LocationStatusNativeRaw on LocationStatus {
  /// The corresponding raw C enum value.
  c.native_location_status_t get raw =>
      c.native_location_status_t.fromValue(value);
}

/// Configuration options for single-shot and continuous location requests.
class LocationOptions {
  /// Creates a [LocationOptions] value.
  const LocationOptions({
    required this.accuracy,
    required this.distanceFilterMeters,
    required this.intervalMs,
    required this.timeoutMs,
    required this.allowBackground,
  });

  /// Desired accuracy tier.
  final LocationAccuracy accuracy;

  /// Minimum horizontal displacement in meters between continuous updates.
  final double distanceFilterMeters;

  /// Desired update interval in milliseconds for continuous updates.
  final int intervalMs;

  /// Maximum time in milliseconds to wait for a single-shot location fix.
  final int timeoutMs;

  /// Whether continuous updates should continue in the background when permitted by host configuration (e.g. iOS UIBackgroundModes=location, Android foreground service, OpenHarmony LOCATION continuous task).
  final bool allowBackground;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocationOptions &&
          other.accuracy == accuracy &&
          other.distanceFilterMeters == distanceFilterMeters &&
          other.intervalMs == intervalMs &&
          other.timeoutMs == timeoutMs &&
          other.allowBackground == allowBackground);

  @override
  int get hashCode => Object.hash(
    accuracy,
    distanceFilterMeters,
    intervalMs,
    timeoutMs,
    allowBackground,
  );

  @override
  String toString() =>
      'LocationOptions(accuracy: $accuracy, distanceFilterMeters: $distanceFilterMeters, intervalMs: $intervalMs, timeoutMs: $timeoutMs, allowBackground: $allowBackground)';

  /// Reads a [LocationOptions] from its native C form.
  factory LocationOptions.fromNative(c.native_location_options_t raw) =>
      LocationOptions(
        accuracy: LocationAccuracy.fromValue(raw.accuracyAsInt),
        distanceFilterMeters: raw.distance_filter_meters,
        intervalMs: raw.interval_ms,
        timeoutMs: raw.timeout_ms,
        allowBackground: raw.allow_background,
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_location_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_location_options_t>();
    pointer.ref.accuracyAsInt = accuracy.value;
    pointer.ref.distance_filter_meters = distanceFilterMeters;
    pointer.ref.interval_ms = intervalMs;
    pointer.ref.timeout_ms = timeoutMs;
    pointer.ref.allow_background = allowBackground;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_location_options_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Pure POD WGS-84 coordinate fix safe to embed inside Event subclasses.
///
/// Coordinates are always passed through in raw WGS-84 as returned by the OS without applying regional datum offsets. Unavailable optional measurements use -1.0 sentinel values.
class Location {
  /// Creates a [Location] value.
  const Location({
    required this.latitude,
    required this.longitude,
    required this.altitude,
    required this.horizontalAccuracy,
    required this.verticalAccuracy,
    required this.speedMps,
    required this.courseDegrees,
    required this.timestampMs,
    required this.isMock,
  });

  /// WGS-84 latitude in degrees, in the range \[-90.0, 90.0\].
  final double latitude;

  /// WGS-84 longitude in degrees, in the range \[-180.0, 180.0\].
  final double longitude;

  /// Altitude in meters above sea level (WGS-84 ellipsoid/geoid per platform).
  final double altitude;

  /// Horizontal accuracy radius in meters, or -1.0 if unavailable.
  final double horizontalAccuracy;

  /// Vertical accuracy radius in meters, or -1.0 if unavailable.
  final double verticalAccuracy;

  /// Instantaneous ground speed in meters per second, or -1.0 if unavailable.
  final double speedMps;

  /// Direction of travel in degrees clockwise from true north \[0, 360), or -1.0 if unavailable.
  final double courseDegrees;

  /// Fix acquisition timestamp in milliseconds since Unix epoch (UTC).
  final int timestampMs;

  /// True when the OS reports the fix was simulated or produced by a mock provider.
  final bool isMock;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Location &&
          other.latitude == latitude &&
          other.longitude == longitude &&
          other.altitude == altitude &&
          other.horizontalAccuracy == horizontalAccuracy &&
          other.verticalAccuracy == verticalAccuracy &&
          other.speedMps == speedMps &&
          other.courseDegrees == courseDegrees &&
          other.timestampMs == timestampMs &&
          other.isMock == isMock);

  @override
  int get hashCode => Object.hash(
    latitude,
    longitude,
    altitude,
    horizontalAccuracy,
    verticalAccuracy,
    speedMps,
    courseDegrees,
    timestampMs,
    isMock,
  );

  @override
  String toString() =>
      'Location(latitude: $latitude, longitude: $longitude, altitude: $altitude, horizontalAccuracy: $horizontalAccuracy, verticalAccuracy: $verticalAccuracy, speedMps: $speedMps, courseDegrees: $courseDegrees, timestampMs: $timestampMs, isMock: $isMock)';

  /// Reads a [Location] from its native C form.
  factory Location.fromNative(c.native_location_t raw) => Location(
    latitude: raw.latitude,
    longitude: raw.longitude,
    altitude: raw.altitude,
    horizontalAccuracy: raw.horizontal_accuracy,
    verticalAccuracy: raw.vertical_accuracy,
    speedMps: raw.speed_mps,
    courseDegrees: raw.course_degrees,
    timestampMs: raw.timestamp_ms,
    isMock: raw.is_mock,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_location_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_location_t>();
    pointer.ref.latitude = latitude;
    pointer.ref.longitude = longitude;
    pointer.ref.altitude = altitude;
    pointer.ref.horizontal_accuracy = horizontalAccuracy;
    pointer.ref.vertical_accuracy = verticalAccuracy;
    pointer.ref.speed_mps = speedMps;
    pointer.ref.course_degrees = courseDegrees;
    pointer.ref.timestamp_ms = timestampMs;
    pointer.ref.is_mock = isMock;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_location_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Result payload delivered to RequestSingleLocation() callbacks.
class LocationQueryResult {
  /// Creates a [LocationQueryResult] value.
  const LocationQueryResult({
    required this.status,
    required this.location,
    required this.errorMessage,
  });

  /// Settlement status for the single-shot location request.
  final LocationStatus status;

  /// Obtained WGS-84 location fix when status is LocationStatus::Ok.
  final Location location;

  /// Optional diagnostic error message; empty when status is LocationStatus::Ok.
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocationQueryResult &&
          other.status == status &&
          other.location == location &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(status, location, errorMessage);

  @override
  String toString() =>
      'LocationQueryResult(status: $status, location: $location, errorMessage: $errorMessage)';

  /// Reads a [LocationQueryResult] from its native C form.
  factory LocationQueryResult.fromNative(
    c.native_location_query_result_t raw,
  ) => LocationQueryResult(
    status: LocationStatus.fromValue(raw.statusAsInt),
    location: Location.fromNative(raw.location),
    errorMessage: NativeFfi.fromCString(raw.error_message),
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_location_query_result_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_location_query_result_t>();
    pointer.ref.statusAsInt = status.value;
    final locationPointer = location.allocNative();
    pointer.ref.location = locationPointer.ref;
    pkg_ffi.calloc.free(locationPointer);
    pointer.ref.error_message = errorMessage == null
        ? ffi.nullptr
        : errorMessage!.toNativeUtf8().cast<ffi.Char>();
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_location_query_result_t> pointer,
  ) {
    if (pointer.ref.error_message != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.error_message);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base event for continuous location updates and errors.
sealed class LocationEvent {
  /// Creates a [LocationEvent].
  const LocationEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static LocationEvent? fromNative(c.native_location_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_location_event_type_t
            .NATIVE_LOCATION_EVENT_TYPE_UPDATED
            .value) {
      return LocationUpdatedEvent(
        location: Location.fromNative(raw.data.updated.location),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_location_event_type_t
            .NATIVE_LOCATION_EVENT_TYPE_FAILED
            .value) {
      return LocationFailedEvent(
        status: LocationStatus.fromValue(raw.data.failed.statusAsInt),
        message: NativeFfi.fromCString(raw.data.failed.message),
      );
    }
    return null;
  }
}

/// Emitted when a new WGS-84 coordinate fix arrives during continuous updates.
final class LocationUpdatedEvent extends LocationEvent {
  /// Creates a [LocationUpdatedEvent].
  const LocationUpdatedEvent({required this.location});

  /// Returns the newly acquired WGS-84 Location fix.
  final Location location;
}

/// Emitted when continuous location monitoring encounters a non-transient error.
final class LocationFailedEvent extends LocationEvent {
  /// Creates a [LocationFailedEvent].
  const LocationFailedEvent({required this.status, required this.message});

  /// Returns the normalized failure status.
  final LocationStatus status;

  /// Returns the diagnostic failure message.
  final String? message;
}

/// Geocoded structured address (IdTypeTag = 53).
///
/// Immutable handle object returned inside a GeocodeSession. Represents a single placemark resolved from either ReverseGeocode() or GeocodeAddress().
class GeoPlace extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  GeoPlace.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_geo_place_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  GeoPlace.borrowed(super.nativeHandle) : super.borrowed();

  /// Returns the human-readable placemark name, or empty string if unavailable.
  String? get name {
    final resultPointer = c.native_geo_place_get_name(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the full formatted address string, or empty string if unavailable.
  String? get formattedAddress {
    final resultPointer = c.native_geo_place_get_formatted_address(
      nativeHandle,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the country or region name, or empty string if unavailable.
  String? get country {
    final resultPointer = c.native_geo_place_get_country(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the ISO country code (e.g. "CN", "US"), or empty string if unavailable.
  String? get countryCode {
    final resultPointer = c.native_geo_place_get_country_code(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the province, state, or administrative area, or empty string if unavailable.
  String? get administrativeArea {
    final resultPointer = c.native_geo_place_get_administrative_area(
      nativeHandle,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the city or locality name, or empty string if unavailable.
  String? get locality {
    final resultPointer = c.native_geo_place_get_locality(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the district or sub-locality name, or empty string if unavailable.
  String? get subLocality {
    final resultPointer = c.native_geo_place_get_sub_locality(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the street or thoroughfare name, or empty string if unavailable.
  String? get thoroughfare {
    final resultPointer = c.native_geo_place_get_thoroughfare(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the postal or ZIP code, or empty string if unavailable.
  String? get postalCode {
    final resultPointer = c.native_geo_place_get_postal_code(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the WGS-84 latitude of this place in degrees.
  double get latitude {
    return c.native_geo_place_get_latitude(nativeHandle);
  }

  /// Returns the WGS-84 longitude of this place in degrees.
  double get longitude {
    return c.native_geo_place_get_longitude(nativeHandle);
  }
}

/// Immutable snapshot of a forward or reverse geocode query (IdTypeTag = 54).
///
/// Delivered asynchronously to ReverseGeocode() and GeocodeAddress() callbacks.
class GeocodeSession extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  GeocodeSession.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_geocode_session_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  GeocodeSession.borrowed(super.nativeHandle) : super.borrowed();

  /// Returns the outcome status of the geocode query.
  LocationStatus get status {
    final raw = c.native_geocode_session_get_status(nativeHandle);
    return LocationStatus.fromValue(raw.value);
  }

  /// Returns the diagnostic error message, or empty string on success.
  String? get errorMessage {
    final resultPointer = c.native_geocode_session_get_error_message(
      nativeHandle,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the list of matched GeoPlace objects (empty when no match or failed).
  List<GeoPlace> get places {
    final list = c.native_geocode_session_get_places(nativeHandle);
    final items = <GeoPlace>[];
    if (list.geo_places != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final handle = list.geo_places[i];
        if (handle != 0) items.add(GeoPlace.fromHandle(handle));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_geo_place_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_geo_place_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }
}

/// Unified cross-platform single-shot/continuous location and geocoding manager.
///
/// Wraps native OS location providers without requiring Google Play Services: CoreLocation + CLGeocoder on iOS/macOS, AOSP android.location.LocationManager
/// + android.location.Geocoder on Android, @ohos.geoLocationManager on OpenHarmony, WinRT Geolocator + MapLocationFinder on Windows, and GeoClue2 D-Bus on Linux.
///
/// All returned coordinates are raw WGS-84. Asynchronous callbacks and emitted events are delivered on the platform main thread via RunOnMainThread().
///
/// ```cpp
/// auto& loc = nativeapi::LocationManager::GetInstance();
/// if (nativeapi::LocationManager::IsSupported() && loc.IsLocationServiceEnabled()) {
///   nativeapi::LocationOptions opts;
///   opts.accuracy = nativeapi::LocationAccuracy::HundredMeters;
///   opts.timeout_ms = 10000;
///   auto req_id = loc.RequestSingleLocation(opts, [](const nativeapi::LocationQueryResult& res) {
///     if (res.status == nativeapi::LocationStatus::Ok) {
///       nativeapi::LocationManager::GetInstance().ReverseGeocode(
///           res.location.latitude, res.location.longitude, "",
///           [](std::shared_ptr<nativeapi::GeocodeSession> session) {
///             if (session && session->GetStatus() == nativeapi::LocationStatus::Ok) {
///               auto places = session->GetPlaces();
///             }
///           });
///     }
///   });
///   (void)req_id;
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - CoreLocation CLLocationManager and CLGeocoder
/// - Windows: ✅ Fully supported - WinRT Geolocator and MapLocationFinder (when available)
/// - Linux: ⚠️ Partial - GeoClue2 D-Bus for location when service is running; geocoding returns Unsupported
/// - Android: ✅ Fully supported - Zero-GMS AOSP LocationManager (FUSED_PROVIDER API 31+ / GPS+NETWORK fallback) and Geocoder
/// - iOS: ✅ Fully supported - CoreLocation CLLocationManager (including reduced accuracy and mock detection) and CLGeocoder
/// - OpenHarmony: ✅ Fully supported - @ohos.geoLocationManager with automatic coarse-permission downgrade and geocoding
class LocationManager {
  const LocationManager._();

  /// The shared instance backed by the native singleton.
  static const LocationManager instance = LocationManager._();

  /// Checks whether native location services are supported on this platform.
  ///
  /// Returns: true when a native location backend is available; false on WASI or Linux systems without GeoClue2.
  bool isSupported() {
    return c.native_location_manager_is_supported();
  }

  /// Checks whether forward and reverse geocoding are available on this device.
  ///
  /// Returns: true when native geocoding is present; false on Linux, WASI, or Android devices where Geocoder.isPresent() is false.
  bool isGeocodingSupported() {
    return c.native_location_manager_is_geocoding_supported();
  }

  /// Checks whether system-wide location services are currently enabled.
  ///
  /// Returns: true if OS location services are turned on; false if disabled or unsupported.
  bool isLocationServiceEnabled() {
    return c.native_location_manager_is_location_service_enabled();
  }

  /// Requests a single WGS-84 location fix asynchronously.
  ///
  /// The `callback` is invoked at most once on the main thread via RunOnMainThread(). If `options`.timeout_ms elapses before a fix arrives, the request settles with LocationStatus::Timeout.
  ///
  /// - `options`: Accuracy, timeout, and provider options.
  /// - `callback`: Completion callback receiving the LocationQueryResult.
  ///
  /// Returns: Non-zero LocationRequestId for tracking or cancellation, or 0 if no pending request could be scheduled (e.g. unsupported platform).
  LocationRequestId requestSingleLocation(
    LocationOptions options,
    void Function(LocationQueryResult) callback,
  ) {
    final optionsPointer = options.allocNative();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> arg0,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            if (arg0 == ffi.nullptr) return;
            callback(
              LocationQueryResult.fromNative(
                arg0.cast<c.native_location_query_result_t>().ref,
              ),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    final result = c.native_location_manager_request_single_location(
      optionsPointer.ref,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    LocationOptions.freeNative(optionsPointer);
    return result;
  }

  /// Cancels an in-flight single-shot location request.
  ///
  /// If `request_id` is still pending, stops native acquisition immediately and invokes its callback once with LocationStatus::Cancelled.
  ///
  /// - `requestId`: Identifier returned by RequestSingleLocation().
  ///
  /// Returns: true if the request was pending and cancelled; false if unknown or already settled.
  bool cancelSingleLocation(LocationRequestId requestId) {
    return c.native_location_manager_cancel_single_location(requestId);
  }

  /// Checks whether a single-shot location request is still pending.
  ///
  /// - `requestId`: Identifier returned by RequestSingleLocation().
  ///
  /// Returns: true while the request has neither settled nor been cancelled; false otherwise.
  bool isSingleLocationPending(LocationRequestId requestId) {
    return c.native_location_manager_is_single_location_pending(requestId);
  }

  /// Starts continuous location updates, emitting LocationUpdatedEvent and LocationFailedEvent.
  ///
  /// Calling StartUpdating() while already updating reconfigures updates with the new `options`.
  ///
  /// - `options`: Accuracy, distance filter, interval, and background options.
  ///
  /// Returns: true if continuous monitoring started; false if unsupported, disabled, or denied.
  bool startUpdating(LocationOptions options) {
    final optionsPointer = options.allocNative();
    final result = c.native_location_manager_start_updating(optionsPointer.ref);
    LocationOptions.freeNative(optionsPointer);
    return result;
  }

  /// Stops continuous location updates and releases active native location listeners.
  void stopUpdating() {
    c.native_location_manager_stop_updating();
  }

  /// Checks whether continuous location updates are currently active.
  ///
  /// Returns: true if StartUpdating() is active and StopUpdating() has not been called; false otherwise.
  bool isUpdating() {
    return c.native_location_manager_is_updating();
  }

  /// Converts a WGS-84 coordinate pair into structured GeoPlace addresses asynchronously.
  ///
  /// The `callback` is invoked once on the main thread with a non-null GeocodeSession.
  ///
  /// - `latitude`: WGS-84 latitude in degrees \[-90.0, 90.0\].
  /// - `longitude`: WGS-84 longitude in degrees \[-180.0, 180.0\].
  /// - `locale`: Optional BCP-47 locale tag (e.g. "zh-CN", "en-US"); empty uses system locale.
  /// - `callback`: Completion callback receiving the immutable GeocodeSession.
  void reverseGeocode(
    double latitude,
    double longitude,
    String locale,
    void Function(GeocodeSession?) callback,
  ) {
    final localeNative = locale.toNativeUtf8().cast<ffi.Char>();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Uint64, ffi.Uint64, ffi.Pointer<ffi.Void>)
        >.listener((int arg0, int delivery, ffi.Pointer<ffi.Void> _) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(NativeFfi.retainOwned(arg0, GeocodeSession.fromHandle));
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_location_manager_reverse_geocode(
      latitude,
      longitude,
      localeNative,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(localeNative);
  }

  /// Converts a free-form address string into WGS-84 GeoPlace matches asynchronously.
  ///
  /// The `callback` is invoked once on the main thread with a non-null GeocodeSession.
  ///
  /// - `address`: Non-empty address or place query string.
  /// - `locale`: Optional BCP-47 locale tag (e.g. "zh-CN", "en-US"); empty uses system locale.
  /// - `callback`: Completion callback receiving the immutable GeocodeSession.
  void geocodeAddress(
    String address,
    String locale,
    void Function(GeocodeSession?) callback,
  ) {
    final addressNative = address.toNativeUtf8().cast<ffi.Char>();
    final localeNative = locale.toNativeUtf8().cast<ffi.Char>();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Uint64, ffi.Uint64, ffi.Pointer<ffi.Void>)
        >.listener((int arg0, int delivery, ffi.Pointer<ffi.Void> _) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(NativeFfi.retainOwned(arg0, GeocodeSession.fromHandle));
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_location_manager_geocode_address(
      addressNative,
      localeNative,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(addressNative);
    pkg_ffi.calloc.free(localeNative);
  }

  /// Registers [callback] for every `LocationEvent` this `LocationManager` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(LocationEvent) callback) {
    final callable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> event,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          unawaited(
            NativeCallbacks.deliverEvent(
              delivery,
              () => event == ffi.nullptr
                  ? null
                  : LocationEvent.fromNative(
                      event.cast<c.native_location_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_location_manager_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_location_manager_remove_listener(listenerId);
}
