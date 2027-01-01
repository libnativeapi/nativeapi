// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';

/// Raw C enum conversion for [HapticImpactStyle].
extension HapticImpactStyleNativeRaw on HapticImpactStyle {
  /// The corresponding raw C enum value.
  c.native_haptic_impact_style_t get raw =>
      c.native_haptic_impact_style_t.fromValue(value);
}

/// Raw C enum conversion for [HapticNotificationType].
extension HapticNotificationTypeNativeRaw on HapticNotificationType {
  /// The corresponding raw C enum value.
  c.native_haptic_notification_type_t get raw =>
      c.native_haptic_notification_type_t.fromValue(value);
}

/// Triggers graded semantic haptic feedback and custom linear-actuator vibrations.
///
/// Provides cross-platform access to native haptic engines: UIKit feedback generators and CoreHaptics on iOS, NSHapticFeedbackManager on macOS Force Touch trackpads, Vibrator / VibrationEffect (with zero-permission View fallback) on Android, and Sensor Service Kit vibrator / @ohos.vibrator presets on OpenHarmony.
///
/// Calls are safe from any thread; platform backends marshal UI-bound calls to the host main thread when required.
///
/// ```cpp
/// auto& haptics = Haptics::GetInstance();
/// if (Haptics::IsSupported()) {
///   haptics.Prepare();
///   haptics.Impact(HapticImpactStyle::Medium);
///   haptics.SelectionChanged();
///   haptics.Notify(HapticNotificationType::Success);
/// }
/// if (Haptics::IsCustomVibrationSupported()) {
///   haptics.Vibrate(120, 0.75);
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ⚠️ Semantic only - NSHapticFeedbackManager on Force Touch trackpads; custom vibration is unsupported
/// - Windows: ❌ Not applicable - IsSupported() returns false
/// - Linux: ❌ Not applicable - IsSupported() returns false
/// - Android: ✅ Fully supported - Dual-channel adaptive: VibrationEffect / VibrationAttributes when android.permission.VIBRATE is declared, otherwise zero-permission DecorView haptic feedback for semantic methods
/// - iOS: ✅ Fully supported - Cached UIFeedbackGenerators and CoreHaptics (with AudioToolbox fallback on older devices)
/// - OpenHarmony: ✅ Fully supported - Preset effects via @ohos.vibrator and custom duration via OH_Vibrator_PlayVibration (requires ohos.permission.VIBRATE)
class Haptics {
  const Haptics._();

  /// The shared instance backed by the native singleton.
  static const Haptics instance = Haptics._();

  /// Checks if semantic haptic feedback is supported on the current platform/device.
  ///
  /// Returns: true if semantic haptics can be triggered; false on unsupported platforms or when the platform runtime/hardware is unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Returns true (AppKit NSHapticFeedbackManager)
  /// - Windows: ❌ Not applicable - Always returns false
  /// - Linux: ❌ Not applicable - Always returns false
  /// - Android: ✅ Fully supported - Returns true when Android runtime is initialized and either vibrator hardware or an active Activity is available
  /// - iOS: ✅ Fully supported - Returns true
  /// - OpenHarmony: ✅ Fully supported - Returns true when vibrator capability is available
  bool isSupported() {
    return c.native_haptics_is_supported();
  }

  /// Checks if custom-duration continuous vibration via Vibrate() is supported.
  ///
  /// Returns: true if Vibrate() can drive the actuator; false on platforms without custom vibration support or when required host permissions are absent.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not applicable - Always returns false
  /// - Windows: ❌ Not applicable - Always returns false
  /// - Linux: ❌ Not applicable - Always returns false
  /// - Android: ✅ Fully supported - Returns true when android.permission.VIBRATE is granted and vibrator hardware is present
  /// - iOS: ✅ Fully supported - Returns true (CoreHaptics / AudioToolbox fallback)
  /// - OpenHarmony: ✅ Fully supported - Returns true when vibrator capability is available
  bool isCustomVibrationSupported() {
    return c.native_haptics_is_custom_vibration_supported();
  }

  /// Wakes the Taptic Engine / linear actuator ahead of an imminent gesture threshold.
  ///
  /// Calling this shortly before Impact(), Notify(), or SelectionChanged() minimizes latency on hardware with a warm-up period. Safe no-op on platforms that do not require preparation.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not applicable - No-op
  /// - Windows: ❌ Not applicable - No-op
  /// - Linux: ❌ Not applicable - No-op
  /// - Android: ❌ Not applicable - No-op
  /// - iOS: ✅ Fully supported - Calls prepare on cached UIFeedbackGenerators and warms CHHapticEngine when available
  /// - OpenHarmony: ❌ Not applicable - No-op
  void prepare() {
    c.native_haptics_prepare();
  }

  /// Triggers a semantic impact haptic pulse.
  ///
  /// - `style`: Impact intensity and sharpness preset. Defaults to HapticImpactStyle::Medium.
  ///
  /// Returns: true if the haptic request was dispatched to the platform backend; false if haptics are unsupported or the platform rejected the request.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Maps styles to NSHapticFeedbackPattern Alignment, Generic, and LevelChange
  /// - Windows: ❌ Not applicable - Always returns false
  /// - Linux: ❌ Not applicable - Always returns false
  /// - Android: ✅ Fully supported - Uses VibrationEffect predefined/composition with USAGE_TOUCH when VIBRATE is granted, else DecorView.performHapticFeedback
  /// - iOS: ✅ Fully supported - Cached UIImpactFeedbackGenerator per style
  /// - OpenHarmony: ✅ Fully supported - Maps to haptic.effect.soft/hard/sharp presets with C NDK fallback; returns false when ohos.permission.VIBRATE is missing
  bool impact(HapticImpactStyle style) {
    return c.native_haptics_impact(style.raw);
  }

  /// Triggers a semantic notification haptic pattern indicating an outcome.
  ///
  /// - `type`: Outcome category (Success, Warning, or Error).
  ///
  /// Returns: true if the haptic request was dispatched to the platform backend; false if haptics are unsupported or the platform rejected the request.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Maps to NSHapticFeedbackPattern Alignment, Generic, and LevelChange
  /// - Windows: ❌ Not applicable - Always returns false
  /// - Linux: ❌ Not applicable - Always returns false
  /// - Android: ✅ Fully supported - Uses VibrationEffect Composition / predefined when VIBRATE is granted, else DecorView.performHapticFeedback (CONFIRM / REJECT)
  /// - iOS: ✅ Fully supported - Cached UINotificationFeedbackGenerator
  /// - OpenHarmony: ✅ Fully supported - Maps to haptic.notice.success/warning/fail with C NDK fallback; returns false when ohos.permission.VIBRATE is missing
  bool notify(HapticNotificationType type) {
    return c.native_haptics_notify(type.raw);
  }

  /// Triggers a light selection-tick haptic for picker detents and discrete changes.
  ///
  /// Returns: true if the haptic request was dispatched to the platform backend; false if haptics are unsupported or the platform rejected the request.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSHapticFeedbackPatternAlignment
  /// - Windows: ❌ Not applicable - Always returns false
  /// - Linux: ❌ Not applicable - Always returns false
  /// - Android: ✅ Fully supported - PRIMITIVE_TICK / EFFECT_TICK when VIBRATE is granted, else DecorView.performHapticFeedback(CLOCK_TICK)
  /// - iOS: ✅ Fully supported - Cached UISelectionFeedbackGenerator
  /// - OpenHarmony: ✅ Fully supported - haptic.clock.timer preset with C NDK fallback
  bool selectionChanged() {
    return c.native_haptics_selection_changed();
  }

  /// Plays a custom continuous vibration.
  ///
  /// Values of `duration_ms` less than or equal to 0 are rejected and return false. `intensity` is automatically clamped to the inclusive range \[0.0, 1.0\] (NaN is treated as 0.0).
  ///
  /// - `durationMs`: Positive duration in milliseconds.
  /// - `intensity`: Normalized amplitude in \[0.0, 1.0\]. Defaults to 1.0.
  ///
  /// Returns: true if the custom vibration was started; false if `duration_ms` &lt;= 0, custom vibration is unsupported, required permissions are missing, or playback failed.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not applicable - Always returns false
  /// - Windows: ❌ Not applicable - Always returns false
  /// - Linux: ❌ Not applicable - Always returns false
  /// - Android: ✅ Fully supported - VibrationEffect.createOneShot with amplitude clamped to \[1, 255\] (or DEFAULT_AMPLITUDE without amplitude control); returns false when android.permission.VIBRATE is not granted
  /// - iOS: ✅ Fully supported - CoreHaptics CHHapticEngine continuous event modulating CHHapticEventParameterIDHapticIntensity; falls back to AudioServicesPlaySystemSound(kSystemSoundID_Vibrate) on non-CoreHaptics devices
  /// - OpenHarmony: ⚠️ Partially supported - OH_Vibrator_PlayVibration with VIBRATOR_USAGE_TOUCH (intensity parameter is ignored by the C NDK API); returns false when ohos.permission.VIBRATE is missing
  bool vibrate(int durationMs, double intensity) {
    return c.native_haptics_vibrate(durationMs, intensity);
  }

  /// Stops any ongoing custom vibration started by Vibrate().
  ///
  /// Safe no-op when nothing is vibrating or when unsupported.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not applicable - No-op
  /// - Windows: ❌ Not applicable - No-op
  /// - Linux: ❌ Not applicable - No-op
  /// - Android: ✅ Fully supported - Calls Vibrator.cancel() when VIBRATE is granted
  /// - iOS: ✅ Fully supported - Stops active CoreHaptics pattern player
  /// - OpenHarmony: ✅ Fully supported - Calls OH_Vibrator_Cancel()
  void cancel() {
    c.native_haptics_cancel();
  }
}
