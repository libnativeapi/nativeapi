// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'support.dart';

import 'callbacks.dart';

/// One `NotificationEvent`, in its concrete form.
sealed class NotificationEvent {
  /// Creates a [NotificationEvent].
  const NotificationEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static NotificationEvent? fromNative(c.native_notification_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_notification_event_type_t
            .NATIVE_NOTIFICATION_EVENT_TYPE_ACTIVATED
            .value) {
      return NotificationActivatedEvent(
        argument: raw.data.activated.argument == ffi.nullptr
            ? null
            : raw.data.activated.argument.cast<pkg_ffi.Utf8>().toDartString(),
      );
    }
    return null;
  }
}

/// A [NotificationEvent] variant.
final class NotificationActivatedEvent extends NotificationEvent {
  /// Creates a [NotificationActivatedEvent].
  const NotificationActivatedEvent({required this.argument});

  final String? argument;
}

/// System notifications. Subscribe before Initialize(), including cold launches. Activation events are delivered on the main dispatcher. Capability does not imply that notification settings allow delivery or that banners will appear.
///
/// **Note:** Platform availability:
/// - macOS: ❌ Not implemented.
/// - Windows: ✅ Windows App SDK with NATIVEAPI_ENABLE_WINUI3; main STA calls.
/// - Linux: ❌ Not implemented.
/// - Android: ❌ Not implemented in this native layer.
/// - iOS: ❌ Not implemented.
/// - OpenHarmony: ✅ Public notificationManager and WantAgent APIs after host initialization/context attachment. Forward onCreate/onNewWant through the private OHOS bridge. Initialize/Show/Remove require a worker and the running ArkTS UI loop. Initialize requests user authorization when necessary.
class NotificationManager {
  const NotificationManager._();

  /// The shared instance backed by the native singleton.
  static const NotificationManager instance = NotificationManager._();

  bool isSupported() {
    return c.native_notification_manager_is_supported();
  }

  /// Registers activation delivery. Call at application startup, after subscribing. OpenHarmony waits for actual authorization completion; denial returns false.
  bool initialize() {
    return c.native_notification_manager_initialize();
  }

  /// Release registration before stopping the UI loop. Delivered notifications remain.
  void shutdown() {
    c.native_notification_manager_shutdown();
  }

  /// Uses tag to replace an existing notification. Activation argument is tag=&lt;encoded tag&gt;&action=open or action=button. The optional button uses the latter. OpenHarmony tags contain 1-192 UTF-8 bytes without NUL; title/message must be nonempty. SDK display-length limits apply. True means accepted by the OS; notification settings may suppress the banner.
  bool show(String title, String message, String tag, String buttonLabel) {
    final titleNative = title.toNativeUtf8().cast<ffi.Char>();
    final messageNative = message.toNativeUtf8().cast<ffi.Char>();
    final tagNative = tag.toNativeUtf8().cast<ffi.Char>();
    final buttonLabelNative = buttonLabel.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_notification_manager_show(
      titleNative,
      messageNative,
      tagNative,
      buttonLabelNative,
    );
    pkg_ffi.calloc.free(titleNative);
    pkg_ffi.calloc.free(messageNative);
    pkg_ffi.calloc.free(tagNative);
    pkg_ffi.calloc.free(buttonLabelNative);
    return result;
  }

  bool remove(String tag) {
    final tagNative = tag.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_notification_manager_remove(tagNative);
    pkg_ffi.calloc.free(tagNative);
    return result;
  }

  String? getLastError() {
    final resultPointer = c.native_notification_manager_get_last_error();
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Registers [callback] for every `NotificationEvent` this `NotificationManager` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(NotificationEvent) callback) {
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
                  : NotificationEvent.fromNative(
                      event.cast<c.native_notification_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_notification_manager_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_notification_manager_remove_listener(listenerId);
}
