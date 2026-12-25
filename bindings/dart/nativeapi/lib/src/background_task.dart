// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';

/// Manages short-lived process suspension-deferral leases when an application transitions to the background or performs critical flush work.
///
/// Mobile operating systems typically freeze backgrounded processes within seconds. BackgroundTaskManager requests a transient OS lease (typically 30s on iOS and up to 180s on Android/OpenHarmony) so the application can finish in-flight database flushes, draft saves, or network ACKs before suspension.
///
/// This module strictly provides transient, zero- or normal-permission in-process leases and is not intended for indefinite background services.
///
/// Platform implementations:
/// - iOS: UIApplication beginBackgroundTaskWithName:expirationHandler: / endBackgroundTask: / backgroundTimeRemaining (with automatic watchdog-safe release after expiration).
/// - OpenHarmony: @ohos.resourceschedule.backgroundTaskManager requestSuspendDelay / getRemainingDelayTime / cancelSuspendDelay (with automatic release after expiration).
/// - Android: Main-looper timeout lease (up to 180,000 ms) paired with a timeout-bounded PowerManager.PARTIAL_WAKE_LOCK when WAKE_LOCK permission is declared in the host manifest.
/// - macOS: NSProcessInfo beginActivityWithOptions:reason: / endActivity: disabling App Nap and sudden/automatic termination.
/// - Windows: PowerCreateRequest / PowerSetRequest(PowerRequestExecutionRequired) to defer Modern Standby suspension.
/// - Linux: systemd-logind D-Bus org.freedesktop.login1.Manager.Inhibit("sleep") delay lock with safe degradation when D-Bus is unavailable.
/// - WASI: Unsupported (IsSupported() returns false).
///
/// Typical usage:
///
/// ```cpp
/// using namespace nativeapi;
///
/// if (BackgroundTaskManager::IsSupported()) {
///   auto& manager = BackgroundTaskManager::GetInstance();
///   BackgroundTaskId task_id = manager.BeginTask("Flush pending database writes", []() {
///     // Abort or checkpoint remaining work before OS suspension.
///   });
///   if (task_id != 0) {
///     int64_t remaining_ms = manager.GetRemainingTimeMs(task_id);
///     (void)remaining_ms;
///     // Perform short cleanup work...
///     manager.EndTask(task_id);
///   }
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - holds an NSProcessInfo background activity assertion
/// - Windows: ✅ Fully supported - holds a Win32 PowerRequestExecutionRequired request
/// - Linux: ⚠️ Supported with fallback - holds a logind sleep delay inhibitor fd when D-Bus is available, otherwise tracks an in-process lease safely
/// - Android: ✅ Fully supported - 180,000 ms main-looper lease with optional PARTIAL_WAKE_LOCK
/// - iOS: ✅ Fully supported - UIApplication background task with watchdog-safe auto-end
/// - OpenHarmony: ✅ Fully supported - backgroundTaskManager suspend delay lease
class BackgroundTaskManager {
  const BackgroundTaskManager._();

  /// The shared instance backed by the native singleton.
  static const BackgroundTaskManager instance = BackgroundTaskManager._();

  /// Checks whether transient background task leases are supported on the current platform and runtime environment.
  ///
  /// Returns: true if background task leases can be requested; false on unsupported platforms (such as WASI) or before mobile host runtime initialization (Android / OpenHarmony).
  bool isSupported() {
    return c.native_background_task_manager_is_supported();
  }

  /// Requests transient background execution time before the OS suspends the process.
  ///
  /// Callers should invoke EndTask(task_id) as soon as the work finishes. If the OS lease is about to expire first, `on_expiration` is invoked on the main/UI thread, after which the callback is immediately destroyed and the underlying OS lease is automatically released to prevent watchdog termination.
  ///
  /// Thread-safe: may be called concurrently from any thread.
  ///
  /// - `reason`: Human-readable diagnostic label for OS power/resource logs.
  /// - `onExpiration`: Optional callback invoked on the main thread shortly before expiration.
  ///
  /// Returns: Non-zero BackgroundTaskId on success, or 0 if unsupported, the host runtime is not initialized, or the OS quota is exhausted.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - creates an NSProcessInfo background activity token
  /// - Windows: ✅ Fully supported - creates an execution-required power request
  /// - Linux: ⚠️ Supported with fallback - acquires a logind sleep delay fd when available
  /// - Android: ✅ Fully supported - starts a 180,000 ms lease and optional WakeLock
  /// - iOS: ✅ Fully supported - calls UIApplication beginBackgroundTaskWithName:expirationHandler:
  /// - OpenHarmony: ✅ Fully supported - calls backgroundTaskManager.requestSuspendDelay
  BackgroundTaskId beginTask(String reason, void Function() onExpiration) {
    final reasonNative = reason.toNativeUtf8().cast<ffi.Char>();
    final onExpirationCallable =
        ffi.NativeCallable<ffi.Void Function(ffi.Pointer<ffi.Void>)>.listener((
          ffi.Pointer<ffi.Void> _,
        ) {
          onExpiration();
        });
    final result = c.native_background_task_manager_begin_task(
      reasonNative,
      onExpirationCallable.nativeFunction.cast(),
      NativeCallbacks.userData(onExpirationCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(reasonNative);
    return result;
  }

  /// Ends an active background task lease and releases the underlying OS assertion.
  ///
  /// Thread-safe and idempotent: calling EndTask() more than once for the same `task_id`, or after expiration has already released the lease, safely returns false.
  ///
  /// - `taskId`: Identifier returned by BeginTask().
  ///
  /// Returns: true if an active lease with `task_id` was ended; false if `task_id` is 0, unknown, or already ended/expired.
  bool endTask(BackgroundTaskId taskId) {
    return c.native_background_task_manager_end_task(taskId);
  }

  /// Queries estimated remaining background execution time in milliseconds for an active task lease.
  ///
  /// - `taskId`: Identifier returned by BeginTask().
  ///
  /// Returns: Remaining time in milliseconds (&gt; 0), -1 when unrestricted (foreground on iOS or desktop platforms), or 0 if `task_id` is invalid, ended, or expired.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ⚠️ Always returns -1 for active tasks (desktop execution is unrestricted)
  /// - Windows: ⚠️ Always returns -1 for active tasks (desktop execution is unrestricted)
  /// - Linux: ⚠️ Always returns -1 for active tasks (desktop execution is unrestricted)
  /// - Android: ✅ Returns remaining milliseconds within the 180,000 ms lease window
  /// - iOS: ✅ Maps UIApplication.backgroundTimeRemaining to ms, or -1 when unrestricted
  /// - OpenHarmony: ✅ Queries backgroundTaskManager.getRemainingDelayTime (worker thread) or monotonic-adjusted cached OS delay time with non-blocking refresh (UI thread)
  int getRemainingTimeMs(BackgroundTaskId taskId) {
    return c.native_background_task_manager_get_remaining_time_ms(taskId);
  }
}
