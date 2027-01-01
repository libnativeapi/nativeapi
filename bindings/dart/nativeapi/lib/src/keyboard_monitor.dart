// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/keyboard.dart';

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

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
class KeyboardMonitor extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  KeyboardMonitor.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_keyboard_monitor_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  KeyboardMonitor.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a new `KeyboardMonitor`; returns null if the native side failed.
  static KeyboardMonitor? create() {
    final handle = c.native_keyboard_monitor_create();
    if (handle == 0) return null;
    return KeyboardMonitor.fromHandle(handle);
  }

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
  void start() {
    c.native_keyboard_monitor_start(nativeHandle);
  }

  /// Stops keyboard observation for this monitor.
  ///
  /// On OHOS other library monitors remain active, and queued deliveries from this monitor's previous Start() are invalidated.
  ///
  /// **See also:** Start() for platform availability.
  void stop() {
    c.native_keyboard_monitor_stop(nativeHandle);
  }

  /// Checks whether this monitor has an active native registration.
  ///
  /// Returns: False before a successful Start(), after Stop(), or after OHOS host environment cleanup. True does not imply that a listener is installed.
  ///
  /// **See also:** Start() for platform availability.
  bool get isMonitoring {
    return c.native_keyboard_monitor_is_monitoring(nativeHandle);
  }

  /// Registers [callback] for every `KeyboardEvent` this `KeyboardMonitor` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(KeyboardEvent) callback) {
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
                  : KeyboardEvent.fromNative(
                      event.cast<c.native_keyboard_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_keyboard_monitor_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_keyboard_monitor_remove_listener(nativeHandle, listenerId);
}
