// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';

import 'foundation/keyboard.dart';
import 'support.dart';
import 'unsupported.dart';

/// Observes native keyboard press and release events.
///
/// Key codes use the platform's native keyboard code space. Register listeners before Start(), and call Stop() when observation is no longer needed.
///
/// ```cpp
/// KeyboardMonitor monitor;
/// monitor.AddListener<KeyPressedEvent>([](const KeyPressedEvent& event) {
///   const auto native_key = event.GetKeycode();
///   (void)native_key;
/// });
/// monitor.Start();
/// ```
class KeyboardMonitor {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  KeyboardMonitor.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  KeyboardMonitor.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Creates a new `KeyboardMonitor`; returns null if the native side failed.
  static KeyboardMonitor? create() => unsupported();

  /// Starts observing keyboard events; repeated calls are idempotent.
  ///
  /// Check IsMonitoring() after this call. Permission or service failures leave the monitor inactive. Adding a listener alone does not call Start().
  ///
  /// **Note:** Platform availability:
  /// - macOS: Requires permission for the native session event tap.
  /// - Windows: Uses a low-level native keyboard hook.
  /// - Linux: Requires an accessible X11 display with XInput2.
  /// - Android: Not implemented; remains inactive.
  /// - iOS: Not implemented; remains inactive.
  /// - OHOS: Requires the initialized UI host and INPUT_MONITORING permission (restricted system grant, eligible for ACL provisioning). Multiple library monitors share the process's one public NDK key-monitor slot; unrelated callers must not register that slot independently. Press/release events, including modifier key codes, arrive on UI. On the tested HarmonyOS 7 emulator, a system-app debug profile is additionally needed; a normal app profile with the ACL alone remains denied. ModifierKeysChangedEvent is not emitted because the NDK event provides no modifier-state snapshot.
  void start() => unsupported();

  /// Stops keyboard observation for this monitor.
  ///
  /// On OHOS other library monitors remain active, and queued deliveries from this monitor's previous Start() are invalidated.
  ///
  /// **See also:** Start() for platform availability.
  void stop() => unsupported();

  /// Checks whether this monitor has an active native registration.
  ///
  /// Returns: False before a successful Start(), after Stop(), or after OHOS host environment cleanup. True does not imply that a listener is installed.
  ///
  /// **See also:** Start() for platform availability.
  bool get isMonitoring => unsupported();

  /// Registers [callback] for every `KeyboardEvent` this `KeyboardMonitor` emits.
  ListenerId addListener(FutureOr<void> Function(KeyboardEvent) callback) =>
      unsupported();

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) => unsupported();
}
