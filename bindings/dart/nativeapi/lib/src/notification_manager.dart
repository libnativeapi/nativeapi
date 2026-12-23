// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// Raw C enum conversion for [NotificationShortcutPolicy].
extension NotificationShortcutPolicyNativeRaw on NotificationShortcutPolicy {
  /// The corresponding raw C enum value.
  c.native_notification_shortcut_policy_t get raw =>
      c.native_notification_shortcut_policy_t.fromValue(value);
}

/// Raw C enum conversion for [NotificationCloseReason].
extension NotificationCloseReasonNativeRaw on NotificationCloseReason {
  /// The corresponding raw C enum value.
  c.native_notification_close_reason_t get raw =>
      c.native_notification_close_reason_t.fromValue(value);
}

/// Base event for system notifications.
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
        argument: NativeFfi.fromCString(raw.data.activated.argument),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_notification_event_type_t
            .NATIVE_NOTIFICATION_EVENT_TYPE_SHOWN
            .value) {
      return NotificationShownEvent(
        tag: NativeFfi.fromCString(raw.data.shown.tag),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_notification_event_type_t
            .NATIVE_NOTIFICATION_EVENT_TYPE_CLOSED
            .value) {
      return NotificationClosedEvent(
        tag: NativeFfi.fromCString(raw.data.closed.tag),
        reason: NotificationCloseReason.fromValue(raw.data.closed.reasonAsInt),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_notification_event_type_t
            .NATIVE_NOTIFICATION_EVENT_TYPE_FAILED
            .value) {
      return NotificationFailedEvent(
        tag: NativeFfi.fromCString(raw.data.failed.tag),
        message: NativeFfi.fromCString(raw.data.failed.message),
      );
    }
    return null;
  }
}

/// A click on the notification or an action button.
final class NotificationActivatedEvent extends NotificationEvent {
  /// Creates a [NotificationActivatedEvent].
  const NotificationActivatedEvent({required this.argument});

  /// Returns URL query parameters tag and action (open or button). Buttons after the first include a zero-based index. A missing index means zero.
  final String? argument;
}

/// The desktop service accepted a notification. Settings may suppress its banner.
final class NotificationShownEvent extends NotificationEvent {
  /// Creates a [NotificationShownEvent].
  const NotificationShownEvent({required this.tag});

  final String? tag;
}

/// A notification was removed or the service reported a dismissal.
final class NotificationClosedEvent extends NotificationEvent {
  /// Creates a [NotificationClosedEvent].
  const NotificationClosedEvent({required this.tag, required this.reason});

  final String? tag;
  final NotificationCloseReason reason;
}

/// Asynchronous authorization or delivery failed.
final class NotificationFailedEvent extends NotificationEvent {
  /// Creates a [NotificationFailedEvent].
  const NotificationFailedEvent({required this.tag, required this.message});

  final String? tag;
  final String? message;
}

/// Posts system notifications. Subscribe before initialization for activation events. Desktop calls belong on the UI thread. Events use the main dispatcher.
///
/// ```cpp
/// auto& manager = nativeapi::NotificationManager::GetInstance();
/// if (manager.InitializeForApp("Editor", nativeapi::NotificationShortcutPolicy::RequireCreate))
///   manager.ShowLocal("export", "Export finished", "", "Report.pdf", false, {"Open"});
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ UserNotifications in an application bundle. First show requests permission.
/// - Windows: ✅ Windows 10+ toasts. Initialize also supports Windows App SDK cold activation in WinUI 3 builds on the main STA.
/// - Linux: ✅ org.freedesktop.Notifications on the session bus with a GLib main loop.
/// - Android: ❌ Not implemented in this native layer.
/// - iOS: ❌ Not implemented.
/// - OpenHarmony: ⚠️ Initialize, Show and Remove use notificationManager and WantAgent after host context attachment. Forward onCreate/onNewWant through the private OHOS bridge. Calls require a worker and the running ArkTS UI loop. Only activation events are supported.
class NotificationManager {
  const NotificationManager._();

  /// The shared instance backed by the native singleton.
  static const NotificationManager instance = NotificationManager._();

  /// Returns: False if the platform backend is unavailable. Does not check user permission.
  bool isSupported() {
    return c.native_notification_manager_is_supported();
  }

  /// Registers activation delivery with the host identity.
  ///
  /// Returns: False on registration failure or OpenHarmony authorization denial.
  bool initialize() {
    return c.native_notification_manager_initialize();
  }

  /// Sets up desktop notifications for the current process.
  ///
  /// - `appName`: Display name and Windows application ID.
  /// - `shortcutPolicy`: How to handle the per-user Start menu shortcut.
  ///
  /// Returns: False on unsupported platforms or setup failure.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Uses the bundle identity. Both arguments are ignored.
  /// - Windows: ✅ Uses Windows.UI.Notifications with in-process activation.
  /// - Linux: ✅ Uses app_name. Ignores shortcut_policy.
  /// - Android: ❌ Returns false.
  /// - iOS: ❌ Returns false.
  /// - OpenHarmony: ❌ Use Initialize instead.
  bool initializeForApp(
    String appName,
    NotificationShortcutPolicy shortcutPolicy,
  ) {
    final appNameNative = appName.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_notification_manager_initialize_for_app(
      appNameNative,
      shortcutPolicy.raw,
    );
    pkg_ffi.calloc.free(appNameNative);
    return result;
  }

  /// Releases registration before stopping the UI loop. Delivered notifications remain.
  void shutdown() {
    c.native_notification_manager_shutdown();
  }

  /// Shows a notification with an optional button. An empty label omits it.
  ///
  /// - `tag`: Replacement key. WinUI 3 accepts 1-16 ASCII letters, digits, underscores or hyphens. OpenHarmony requires 1-192 UTF-8 bytes without NUL and nonempty title/message.
  ///
  /// Returns: False on synchronous failure. macOS reports delivery asynchronously.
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

  /// Posts or replaces a desktop notification after InitializeForApp.
  ///
  /// - `tag`: Nonempty UTF-8 replacement key, also used by Remove and events.
  /// - `isSilent`: Requests suppression of the notification sound.
  /// - `actions`: Button labels in zero-based activation order.
  ///
  /// Returns: False on immediate failure. Observe shown and failed events for delivery.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Up to four actions. Dismissal callbacks depend on the system.
  /// - Windows: ✅ Up to five actions. Use InitializeForApp for the desktop toast backend.
  /// - Linux: ⚠️ Subtitle precedes the body. Actions and sound depend on the server.
  /// - Android: ❌ Returns false.
  /// - iOS: ❌ Returns false.
  /// - OpenHarmony: ❌ Use Show instead.
  bool showLocal(
    String tag,
    String title,
    String subtitle,
    String message,
    bool isSilent,
    List<String> actions,
  ) {
    final tagNative = tag.toNativeUtf8().cast<ffi.Char>();
    final titleNative = title.toNativeUtf8().cast<ffi.Char>();
    final subtitleNative = subtitle.toNativeUtf8().cast<ffi.Char>();
    final messageNative = message.toNativeUtf8().cast<ffi.Char>();
    final actionsItems = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(actions.length);
    for (var i = 0; i < actions.length; i++) {
      actionsItems[i] = actions[i].toNativeUtf8().cast<ffi.Char>();
    }
    final actionsList = pkg_ffi.calloc<c.native_string_list_t>();
    actionsList.ref.items = actionsItems;
    actionsList.ref.count = actions.length;
    final result = c.native_notification_manager_show_local(
      tagNative,
      titleNative,
      subtitleNative,
      messageNative,
      isSilent,
      actionsList.ref,
    );
    pkg_ffi.calloc.free(tagNative);
    pkg_ffi.calloc.free(titleNative);
    pkg_ffi.calloc.free(subtitleNative);
    pkg_ffi.calloc.free(messageNative);
    for (var i = 0; i < actions.length; i++) {
      pkg_ffi.calloc.free(actionsItems[i]);
    }
    pkg_ffi.calloc.free(actionsItems);
    pkg_ffi.calloc.free(actionsList);
    return result;
  }

  /// Removes a notification by tag.
  ///
  /// Returns: False on native failure.
  bool remove(String tag) {
    final tagNative = tag.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_notification_manager_remove(tagNative);
    pkg_ffi.calloc.free(tagNative);
    return result;
  }

  /// Returns the most recent synchronous failure message. C callers release the returned string with free_c_str().
  String? getLastError() {
    final resultPointer = c.native_notification_manager_get_last_error();
    return NativeFfi.consumeCString(resultPointer);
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
