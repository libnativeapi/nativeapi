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

/// Raw C enum conversion for [SensorType].
extension SensorTypeNativeRaw on SensorType {
  /// The corresponding raw C enum value.
  c.native_sensor_type_t get raw => c.native_sensor_type_t.fromValue(value);
}

/// Raw C enum conversion for [SensorSamplingRate].
extension SensorSamplingRateNativeRaw on SensorSamplingRate {
  /// The corresponding raw C enum value.
  c.native_sensor_sampling_rate_t get raw =>
      c.native_sensor_sampling_rate_t.fromValue(value);
}

/// Base class for all hardware sensor reading events emitted by SensorManager.
sealed class SensorEvent {
  /// Creates a [SensorEvent].
  const SensorEvent();

  /// Returns the sensor type that produced this event.
  SensorType get sensorType;

  /// Returns the monotonic hardware timestamp in nanoseconds.
  int get sensorTimestampNs;

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static SensorEvent? fromNative(c.native_sensor_event_t raw) {
    if (raw.typeAsInt ==
        c.native_sensor_event_type_t.NATIVE_SENSOR_EVENT_TYPE_VECTOR.value) {
      return SensorVectorEvent(
        sensorType: SensorType.fromValue(raw.sensor_typeAsInt),
        sensorTimestampNs: raw.sensor_timestamp_ns,
        x: raw.data.vector.x,
        y: raw.data.vector.y,
        z: raw.data.vector.z,
      );
    }
    if (raw.typeAsInt ==
        c.native_sensor_event_type_t.NATIVE_SENSOR_EVENT_TYPE_PROXIMITY.value) {
      return SensorProximityEvent(
        sensorType: SensorType.fromValue(raw.sensor_typeAsInt),
        sensorTimestampNs: raw.sensor_timestamp_ns,
        isNear: raw.data.proximity.is_near,
        distanceCm: raw.data.proximity.distance_cm,
      );
    }
    if (raw.typeAsInt ==
        c.native_sensor_event_type_t.NATIVE_SENSOR_EVENT_TYPE_SCALAR.value) {
      return SensorScalarEvent(
        sensorType: SensorType.fromValue(raw.sensor_typeAsInt),
        sensorTimestampNs: raw.sensor_timestamp_ns,
        value: raw.data.scalar.value,
      );
    }
    return null;
  }
}

/// 3-axis vector reading for Accelerometer, UserAccelerometer, Gyroscope, or Magnetometer.
///
/// All platforms normalize units consistently before dispatch:
/// - Accelerometer / UserAccelerometer: SI m/s^2 (flat face-up Z ≈ +9.80665 m/s^2)
/// - Gyroscope: rad/s
/// - Magnetometer: microtesla (uT)
final class SensorVectorEvent extends SensorEvent {
  /// Creates a [SensorVectorEvent].
  const SensorVectorEvent({
    required this.sensorType,
    required this.sensorTimestampNs,
    required this.x,
    required this.y,
    required this.z,
  });

  @override
  final SensorType sensorType;
  @override
  final int sensorTimestampNs;

  /// Returns the X-axis component in normalized units.
  final double x;

  /// Returns the Y-axis component in normalized units.
  final double y;

  /// Returns the Z-axis component in normalized units.
  final double z;
}

/// Proximity reading emitted when an object (such as the user's ear) approaches or leaves.
final class SensorProximityEvent extends SensorEvent {
  /// Creates a [SensorProximityEvent].
  const SensorProximityEvent({
    required this.sensorType,
    required this.sensorTimestampNs,
    required this.isNear,
    required this.distanceCm,
  });

  @override
  final SensorType sensorType;
  @override
  final int sensorTimestampNs;

  /// Checks if an object is currently near the sensor.
  final bool isNear;

  /// Returns measured distance in centimeters, or -1.0 when boolean-only.
  final double distanceCm;
}

/// Single-value scalar reading for AmbientLight (lux), Barometer (hPa), or StepCounter (steps).
final class SensorScalarEvent extends SensorEvent {
  /// Creates a [SensorScalarEvent].
  const SensorScalarEvent({
    required this.sensorType,
    required this.sensorTimestampNs,
    required this.value,
  });

  @override
  final SensorType sensorType;
  @override
  final int sensorTimestampNs;

  /// Returns the scalar measurement in normalized units.
  final double value;
}

/// Unified cross-platform hardware sensor manager and ear-proximity screen-off controller.
///
/// Streams normalized hardware sensor readings from iOS CoreMotion / UIDevice, Android NDK ASensorManager / PowerManager, OpenHarmony C NDK `<sensors/oh_sensor.h>` / `@ohos.runningLock`, and Windows WinRT `Windows.Devices.Sensors`.
///
/// Features enforced in the C++ core layer:
/// - Physical unit normalization across all platforms (including Apple/Windows G -&gt; m/s^2 and Apple kPa -&gt; hPa, with consistent face-up +Z gravity convention).
/// - Hard 100 Hz (10 ms) dispatch throttling cap for continuous sensors.
/// - Automatic hardware pause when Application enters Background and automatic resume when Application returns to Active.
///
/// ```cpp
/// auto& sm = nativeapi::SensorManager::GetInstance();
/// if (nativeapi::SensorManager::IsSupported() &&
///     sm.IsSensorAvailable(nativeapi::SensorType::Accelerometer)) {
///   sm.AddListener<nativeapi::SensorVectorEvent>([](const nativeapi::SensorVectorEvent& e) {
///     (void)e.GetZ();
///   });
///   sm.StartSensor(nativeapi::SensorType::Accelerometer, nativeapi::SensorSamplingRate::Game);
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ❌ Not supported - Returns false for IsSupported() and all sensor queries
/// - Windows: ⚠️ Partial - WinRT Windows.Devices.Sensors (Accelerometer, UserAccelerometer, Gyroscope, Magnetometer, AmbientLight, Barometer, StepCounter); proximity screen-off is unsupported
/// - Linux: ❌ Not supported - Returns false for IsSupported() and all sensor queries
/// - Android: ✅ Fully supported - NDK ASensorManager (&lt;android/sensor.h&gt;) and PowerManager PROXIMITY_SCREEN_OFF_WAKE_LOCK
/// - iOS: ✅ Fully supported - CoreMotion (CMMotionManager, CMAltimeter, CMPedometer) and UIDevice proximity monitoring; AmbientLight is unavailable on iOS
/// - OpenHarmony: ✅ Fully supported - C NDK &lt;sensors/oh_sensor.h&gt; and @ohos.runningLock PROXIMITY_SCREEN_CONTROL
class SensorManager {
  const SensorManager._();

  /// The shared instance backed by the native singleton.
  static const SensorManager instance = SensorManager._();

  /// Checks whether hardware sensor access is supported on this platform.
  ///
  /// Returns: true on iOS, Android, OpenHarmony, and Windows; false on macOS, Linux, and WASI.
  bool isSupported() {
    return c.native_sensor_manager_is_supported();
  }

  /// Checks whether the requested sensor hardware is present and accessible.
  ///
  /// - `type`: Sensor type to probe.
  ///
  /// Returns: true if `type` is supported and available on this device; false otherwise.
  bool isSensorAvailable(SensorType type) {
    return c.native_sensor_manager_is_sensor_available(type.raw);
  }

  /// Starts sampling the specified sensor at the requested rate tier.
  ///
  /// Calling StartSensor() on an already-active sensor updates its sampling rate. If the application is currently in the Background lifecycle phase, the sensor subscription is recorded and hardware sampling begins automatically upon returning to the Active phase.
  ///
  /// - `type`: Sensor type to start.
  /// - `rate`: Desired sampling rate tier (default: SensorSamplingRate::Ui).
  ///
  /// Returns: true if the sensor was started (or scheduled for foreground resume); false if unsupported, unavailable, or rejected by platform permissions/policy.
  bool startSensor(SensorType type, SensorSamplingRate rate) {
    return c.native_sensor_manager_start_sensor(type.raw, rate.raw);
  }

  /// Stops sampling the specified sensor.
  ///
  /// - `type`: Sensor type to stop.
  ///
  /// Returns: true if `type` was active and has been stopped; false if it was not active.
  bool stopSensor(SensorType type) {
    return c.native_sensor_manager_stop_sensor(type.raw);
  }

  /// Stops all currently active sensors and clears pending background resumes.
  void stopAllSensors() {
    c.native_sensor_manager_stop_all_sensors();
  }

  /// Checks whether the specified sensor is currently active (started and not stopped).
  ///
  /// - `type`: Sensor type to query.
  ///
  /// Returns: true if `type` has an active subscription (including while auto-paused in background); false otherwise.
  bool isSensorActive(SensorType type) {
    return c.native_sensor_manager_is_sensor_active(type.raw);
  }

  /// Enables or disables automatic ear-proximity screen-off behavior.
  ///
  /// Intended for voice-message playback and VoIP calls so holding the phone to the user's ear turns off the display and prevents accidental cheek touches.
  ///
  /// - `isEnabled`: True to enable proximity screen-off; false to disable and release locks.
  ///
  /// Returns: true if the requested state was applied; false if unsupported or lock acquisition failed.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not applicable - Always returns false
  /// - Windows: ❌ Not applicable - Always returns false
  /// - Linux: ❌ Not applicable - Always returns false
  /// - Android: ✅ Fully supported - Holds PowerManager.PROXIMITY_SCREEN_OFF_WAKE_LOCK (requires WAKE_LOCK permission)
  /// - iOS: ✅ Fully supported - Enables UIDevice.currentDevice.proximityMonitoringEnabled
  /// - OpenHarmony: ✅ Fully supported - Holds @ohos.runningLock RunningLockType.PROXIMITY_SCREEN_CONTROL (requires ohos.permission.RUNNING_LOCK)
  bool setProximityScreenOffEnabled(bool isEnabled) {
    return c.native_sensor_manager_set_proximity_screen_off_enabled(isEnabled);
  }

  /// Checks whether automatic ear-proximity screen-off is currently enabled.
  ///
  /// Returns: true if proximity screen-off is enabled; false otherwise.
  ///
  /// **See also:** SetProximityScreenOffEnabled() for platform availability.
  bool isProximityScreenOffEnabled() {
    return c.native_sensor_manager_is_proximity_screen_off_enabled();
  }

  /// Registers [callback] for every `SensorEvent` this `SensorManager` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(SensorEvent) callback) {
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
                  : SensorEvent.fromNative(
                      event.cast<c.native_sensor_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_sensor_manager_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_sensor_manager_remove_listener(listenerId);
}
