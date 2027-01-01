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

/// Raw C enum conversion for [BatteryState].
extension BatteryStateNativeRaw on BatteryState {
  /// The corresponding raw C enum value.
  c.native_battery_state_t get raw => c.native_battery_state_t.fromValue(value);
}

/// Raw C enum conversion for [ThermalState].
extension ThermalStateNativeRaw on ThermalState {
  /// The corresponding raw C enum value.
  c.native_thermal_state_t get raw => c.native_thermal_state_t.fromValue(value);
}

/// Base class for power, battery, thermal, and system sleep/wake events.
sealed class PowerEvent {
  /// Creates a [PowerEvent].
  const PowerEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static PowerEvent? fromNative(c.native_power_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_power_event_type_t
            .NATIVE_POWER_EVENT_TYPE_BATTERY_CHANGED
            .value) {
      return PowerBatteryChangedEvent(
        batteryLevel: raw.data.battery_changed.battery_level,
        batteryState: BatteryState.fromValue(
          raw.data.battery_changed.battery_stateAsInt,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_power_event_type_t
            .NATIVE_POWER_EVENT_TYPE_SAVE_MODE_CHANGED
            .value) {
      return PowerSaveModeChangedEvent(
        isPowerSaveMode: raw.data.save_mode_changed.is_power_save_mode,
      );
    }
    if (raw.typeAsInt ==
        c
            .native_power_event_type_t
            .NATIVE_POWER_EVENT_TYPE_THERMAL_STATE_CHANGED
            .value) {
      return PowerThermalStateChangedEvent(
        thermalState: ThermalState.fromValue(
          raw.data.thermal_state_changed.thermal_stateAsInt,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_power_event_type_t
            .NATIVE_POWER_EVENT_TYPE_SYSTEM_SUSPENDED
            .value) {
      return SystemSuspendedEvent();
    }
    if (raw.typeAsInt ==
        c
            .native_power_event_type_t
            .NATIVE_POWER_EVENT_TYPE_SYSTEM_RESUMED
            .value) {
      return SystemResumedEvent();
    }
    return null;
  }
}

/// Event emitted when battery level or charging state changes.
final class PowerBatteryChangedEvent extends PowerEvent {
  /// Creates a [PowerBatteryChangedEvent].
  const PowerBatteryChangedEvent({
    required this.batteryLevel,
    required this.batteryState,
  });

  /// Gets the updated battery level percentage.
  ///
  /// Returns: Battery percentage in \[0, 100\], or -1 if unknown / no battery.
  final int batteryLevel;

  /// Gets the updated battery charging state.
  ///
  /// Returns: Current BatteryState value.
  final BatteryState batteryState;
}

/// Event emitted when the system power-save / low-power mode toggles.
final class PowerSaveModeChangedEvent extends PowerEvent {
  /// Creates a [PowerSaveModeChangedEvent].
  const PowerSaveModeChangedEvent({required this.isPowerSaveMode});

  /// Checks whether power-save mode is now active.
  ///
  /// Returns: true if power-save mode is enabled, false otherwise.
  final bool isPowerSaveMode;
}

/// Event emitted when the system thermal state changes.
final class PowerThermalStateChangedEvent extends PowerEvent {
  /// Creates a [PowerThermalStateChangedEvent].
  const PowerThermalStateChangedEvent({required this.thermalState});

  /// Gets the updated system thermal state.
  ///
  /// Returns: Current ThermalState value.
  final ThermalState thermalState;
}

/// Event emitted when the system is about to suspend or sleep.
final class SystemSuspendedEvent extends PowerEvent {
  /// Creates a [SystemSuspendedEvent].
  const SystemSuspendedEvent();
}

/// Event emitted when the system resumes from suspend or sleep.
final class SystemResumedEvent extends PowerEvent {
  /// Creates a [SystemResumedEvent].
  const SystemResumedEvent();
}

/// Singleton monitor for system battery, power-save mode, thermal state, and suspend/resume transitions.
///
/// All queries and event subscriptions operate with zero runtime permissions. Events are delivered on the platform main/UI thread in listener registration order. Subscribing does not emit an initial snapshot event; call the getters directly to read the initial state.
///
/// Platform data sources:
/// - macOS: IOKit Power Sources (`IOPSCopyPowerSourcesInfo`), `NSProcessInfo` (`lowPowerModeEnabled` on macOS 12+, `thermalState`), and `NSWorkspace` sleep/wake notifications.
/// - iOS: `UIDevice` battery monitoring, `NSProcessInfo` (`lowPowerModeEnabled`, `thermalState`), and `UIApplication` background/foreground notifications.
/// - Windows: `GetSystemPowerStatus`, `WM_POWERBROADCAST`, and `RegisterPowerSettingNotification`.
/// - Linux: `org.freedesktop.UPower` (with `/sys/class/power_supply` fallback), `power-profiles-daemon`, and `org.freedesktop.login1` `PrepareForSleep`.
/// - Android: `BatteryManager` / sticky `ACTION_BATTERY_CHANGED`, `PowerManager` (`isPowerSaveMode`, API 29+ `getCurrentThermalStatus`), NDK `AThermalManager` (API 30+), and `android_runtime` lifecycle notifications.
/// - OpenHarmony: `@ohos.batteryInfo`, `@ohos.power`, `@ohos.thermal`, and `@ohos.commonEventManager`.
///
/// Usage example:
///
/// ```cpp
/// PowerMonitor& monitor = PowerMonitor::GetInstance();
/// if (PowerMonitor::IsSupported()) {
///   int level = monitor.GetBatteryLevel();
///   BatteryState state = monitor.GetBatteryState();
///   bool low_power = monitor.IsPowerSaveMode();
///   ThermalState thermal = monitor.GetThermalState();
///   (void)level;
///   (void)state;
///   (void)low_power;
///   (void)thermal;
///   size_t id = monitor.AddListener<PowerSaveModeChangedEvent>(
///       [](const PowerSaveModeChangedEvent& event) {
///         bool enabled = event.GetIsPowerSaveMode();
///         (void)enabled;
///       });
///   monitor.RemoveListener(id);
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Battery via IOKit, thermalState, Low Power Mode (macOS 12+), and sleep/wake notifications
/// - Windows: ⚠️ Partial - Battery, Battery Saver, and sleep/wake via Win32; GetThermalState() returns ThermalState::Unknown
/// - Linux: ⚠️ Conditional - Battery via UPower or sysfs, power-save and thermal degradation via power-profiles-daemon, sleep/wake via logind
/// - Android: ⚠️ Host initialization required - Requires android_runtime initialization; thermal state requires API 29+
/// - iOS: ✅ Fully supported - UIDevice battery monitoring, NSProcessInfo Low Power Mode & thermalState, and UIApplication suspend/resume
/// - OpenHarmony: ⚠️ N-API UI host initialization required - Uses @ohos.batteryInfo, @ohos.power, @ohos.thermal, and @ohos.commonEventManager
class PowerMonitor {
  const PowerMonitor._();

  /// The shared instance backed by the native singleton.
  static const PowerMonitor instance = PowerMonitor._();

  /// Checks whether power monitoring is supported in the current environment.
  ///
  /// Returns: true if power state queries are available on this platform and host; false on unsupported platforms (such as WASI) or before mobile host initialization.
  ///
  /// **See also:** PowerMonitor for platform availability.
  bool isSupported() {
    return c.native_power_monitor_is_supported();
  }

  /// Gets the current battery charge level as a percentage.
  ///
  /// Returns: Battery percentage in \[0, 100\], or -1 if unknown / desktop without battery.
  ///
  /// **See also:** PowerMonitor for platform availability.
  int getBatteryLevel() {
    return c.native_power_monitor_get_battery_level();
  }

  /// Gets the current battery charging and presence state.
  ///
  /// Returns: Current BatteryState, or BatteryState::Unknown if unavailable.
  ///
  /// **See also:** PowerMonitor for platform availability.
  BatteryState getBatteryState() {
    final raw = c.native_power_monitor_get_battery_state();
    return BatteryState.fromValue(raw.value);
  }

  /// Checks whether system power-save / low-power mode is currently enabled.
  ///
  /// Returns: true if power-save mode is active; false if inactive or unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ⚠️ Conditional - Supported on macOS 12.0+ via NSProcessInfo.lowPowerModeEnabled; returns false on macOS 11
  /// - Windows: ✅ Fully supported - Reads SYSTEM_POWER_STATUS.SystemStatusFlag (Battery Saver)
  /// - Linux: ⚠️ Conditional - Reads power-profiles-daemon ActiveProfile == "power-saver"; returns false if unavailable
  /// - Android: ✅ Fully supported - Reads PowerManager.isPowerSaveMode() once android_runtime is initialized
  /// - iOS: ✅ Fully supported - Reads NSProcessInfo.lowPowerModeEnabled
  /// - OpenHarmony: ✅ Fully supported - Checks @ohos.power.getPowerMode() for MODE_POWER_SAVE / MODE_EXTREME_POWER_SAVE
  bool isPowerSaveMode() {
    return c.native_power_monitor_is_power_save_mode();
  }

  /// Gets the current system thermal pressure state.
  ///
  /// Returns: Current ThermalState, or ThermalState::Unknown if unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Reads NSProcessInfo.thermalState
  /// - Windows: ❌ Not applicable - Always returns ThermalState::Unknown
  /// - Linux: ⚠️ Conditional - Maps power-profiles-daemon PerformanceDegraded; returns ThermalState::Unknown if unavailable
  /// - Android: ⚠️ Conditional - Supported on API 29+ via PowerManager.getCurrentThermalStatus(); returns ThermalState::Unknown on API &lt; 29
  /// - iOS: ✅ Fully supported - Reads NSProcessInfo.thermalState
  /// - OpenHarmony: ✅ Fully supported - Reads @ohos.thermal.getLevel() once OHOS runtime is initialized
  ThermalState getThermalState() {
    final raw = c.native_power_monitor_get_thermal_state();
    return ThermalState.fromValue(raw.value);
  }

  /// Registers [callback] for every `PowerEvent` this `PowerMonitor` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(PowerEvent) callback) {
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
                  : PowerEvent.fromNative(
                      event.cast<c.native_power_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_power_monitor_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_power_monitor_remove_listener(listenerId);
}
