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

/// Raw C enum conversion for [NotificationPermissionStatus].
extension NotificationPermissionStatusNativeRaw
    on NotificationPermissionStatus {
  /// The corresponding raw C enum value.
  c.native_notification_permission_status_t get raw =>
      c.native_notification_permission_status_t.fromValue(value);
}

/// Raw C enum conversion for [NotificationImportance].
extension NotificationImportanceNativeRaw on NotificationImportance {
  /// The corresponding raw C enum value.
  c.native_notification_importance_t get raw =>
      c.native_notification_importance_t.fromValue(value);
}

/// Options for requesting notification authorization.
class NotificationPermissionOptions {
  /// Creates a [NotificationPermissionOptions] value.
  const NotificationPermissionOptions({
    required this.allowAlert,
    required this.allowSound,
    required this.allowBadge,
    required this.allowProvisional,
  });

  /// Request permission to display visual alerts or banners.
  final bool allowAlert;

  /// Request permission to play notification sounds.
  final bool allowSound;

  /// Request permission to update the application icon badge.
  final bool allowBadge;

  /// Request quiet provisional delivery where supported (iOS).
  final bool allowProvisional;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationPermissionOptions &&
          other.allowAlert == allowAlert &&
          other.allowSound == allowSound &&
          other.allowBadge == allowBadge &&
          other.allowProvisional == allowProvisional);

  @override
  int get hashCode =>
      Object.hash(allowAlert, allowSound, allowBadge, allowProvisional);

  @override
  String toString() =>
      'NotificationPermissionOptions(allowAlert: $allowAlert, allowSound: $allowSound, allowBadge: $allowBadge, allowProvisional: $allowProvisional)';

  /// Reads a [NotificationPermissionOptions] from its native C form.
  factory NotificationPermissionOptions.fromNative(
    c.native_notification_permission_options_t raw,
  ) => NotificationPermissionOptions(
    allowAlert: raw.allow_alert,
    allowSound: raw.allow_sound,
    allowBadge: raw.allow_badge,
    allowProvisional: raw.allow_provisional,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_notification_permission_options_t> allocNative() {
    final pointer = pkg_ffi
        .calloc<c.native_notification_permission_options_t>();
    pointer.ref.allow_alert = allowAlert;
    pointer.ref.allow_sound = allowSound;
    pointer.ref.allow_badge = allowBadge;
    pointer.ref.allow_provisional = allowProvisional;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_notification_permission_options_t> pointer,
  ) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Result of a notification permission query or request. Value wrapper required by codegen (avoids bare scalar Enum callback C++ type mismatch).
class NotificationPermissionResult {
  /// Creates a [NotificationPermissionResult] value.
  const NotificationPermissionResult({required this.status});

  /// Resolved notification authorization status.
  final NotificationPermissionStatus status;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationPermissionResult && other.status == status);

  @override
  int get hashCode => status.hashCode;

  @override
  String toString() => 'NotificationPermissionResult(status: $status)';

  /// Reads a [NotificationPermissionResult] from its native C form.
  factory NotificationPermissionResult.fromNative(
    c.native_notification_permission_result_t raw,
  ) => NotificationPermissionResult(
    status: NotificationPermissionStatus.fromValue(raw.statusAsInt),
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_notification_permission_result_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_notification_permission_result_t>();
    pointer.ref.statusAsInt = status.value;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_notification_permission_result_t> pointer,
  ) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Configuration for a notification channel (Android) or slot (OpenHarmony).
class NotificationChannel {
  /// Creates a [NotificationChannel] value.
  const NotificationChannel({
    required this.id,
    required this.name,
    required this.description,
    required this.importance,
    required this.enableSound,
    required this.enableVibration,
    required this.showBadge,
  });

  /// Stable non-empty UTF-8 channel identifier.
  final String? id;

  /// Non-empty user-visible channel display name.
  final String? name;

  /// Optional user-visible channel description.
  final String? description;

  /// Importance level for notifications posted to this channel.
  final NotificationImportance importance;

  /// Whether notifications on this channel play sound by default.
  final bool enableSound;

  /// Whether notifications on this channel trigger vibration where supported.
  final bool enableVibration;

  /// Whether notifications on this channel can display application icon badges.
  final bool showBadge;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationChannel &&
          other.id == id &&
          other.name == name &&
          other.description == description &&
          other.importance == importance &&
          other.enableSound == enableSound &&
          other.enableVibration == enableVibration &&
          other.showBadge == showBadge);

  @override
  int get hashCode => Object.hash(
    id,
    name,
    description,
    importance,
    enableSound,
    enableVibration,
    showBadge,
  );

  @override
  String toString() =>
      'NotificationChannel(id: $id, name: $name, description: $description, importance: $importance, enableSound: $enableSound, enableVibration: $enableVibration, showBadge: $showBadge)';

  /// Reads a [NotificationChannel] from its native C form.
  factory NotificationChannel.fromNative(c.native_notification_channel_t raw) =>
      NotificationChannel(
        id: NativeFfi.fromCString(raw.id),
        name: NativeFfi.fromCString(raw.name),
        description: NativeFfi.fromCString(raw.description),
        importance: NotificationImportance.fromValue(raw.importanceAsInt),
        enableSound: raw.enable_sound,
        enableVibration: raw.enable_vibration,
        showBadge: raw.show_badge,
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_notification_channel_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_notification_channel_t>();
    pointer.ref.id = id == null
        ? ffi.nullptr
        : id!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.name = name == null
        ? ffi.nullptr
        : name!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.description = description == null
        ? ffi.nullptr
        : description!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.importanceAsInt = importance.value;
    pointer.ref.enable_sound = enableSound;
    pointer.ref.enable_vibration = enableVibration;
    pointer.ref.show_badge = showBadge;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_notification_channel_t> pointer) {
    if (pointer.ref.id != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.id);
    }
    if (pointer.ref.name != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.name);
    }
    if (pointer.ref.description != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.description);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Structured local notification request.
class NotificationRequest {
  /// Creates a [NotificationRequest] value.
  const NotificationRequest({
    required this.tag,
    required this.title,
    required this.subtitle,
    required this.body,
    required this.channelId,
    required this.payload,
    this.actions = const [],
    required this.isSilent,
    required this.badgeNumber,
    required this.delayMs,
  });

  /// Non-empty UTF-8 replacement key used for deduplication, removal, and events.
  final String? tag;

  /// Primary notification title.
  final String? title;

  /// Optional secondary title or subtitle.
  final String? subtitle;

  /// Notification body text.
  final String? body;

  /// Target channel identifier registered via RegisterChannel (Android / OpenHarmony).
  final String? channelId;

  /// UTF-8 application payload (e.g. JSON or route URI) echoed back on activation.
  final String? payload;

  /// Action button labels in zero-based activation order.
  final List<String> actions;

  /// Requests suppression of the notification sound.
  final bool isSilent;

  /// Badge count &gt;= 0 to apply, or -1 to leave unchanged.
  final int badgeNumber;

  /// Delivery delay in milliseconds (0 = post immediately).
  final int delayMs;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationRequest &&
          other.tag == tag &&
          other.title == title &&
          other.subtitle == subtitle &&
          other.body == body &&
          other.channelId == channelId &&
          other.payload == payload &&
          _listEquals(other.actions, actions) &&
          other.isSilent == isSilent &&
          other.badgeNumber == badgeNumber &&
          other.delayMs == delayMs);

  @override
  int get hashCode => Object.hash(
    tag,
    title,
    subtitle,
    body,
    channelId,
    payload,
    Object.hashAll(actions),
    isSilent,
    badgeNumber,
    delayMs,
  );

  @override
  String toString() =>
      'NotificationRequest(tag: $tag, title: $title, subtitle: $subtitle, body: $body, channelId: $channelId, payload: $payload, actions: $actions, isSilent: $isSilent, badgeNumber: $badgeNumber, delayMs: $delayMs)';

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// Reads a [NotificationRequest] from its native C form.
  factory NotificationRequest.fromNative(c.native_notification_request_t raw) =>
      NotificationRequest(
        tag: NativeFfi.fromCString(raw.tag),
        title: NativeFfi.fromCString(raw.title),
        subtitle: NativeFfi.fromCString(raw.subtitle),
        body: NativeFfi.fromCString(raw.body),
        channelId: NativeFfi.fromCString(raw.channel_id),
        payload: NativeFfi.fromCString(raw.payload),
        actions: NativeFfi.readStringList(raw.actions),
        isSilent: raw.is_silent,
        badgeNumber: raw.badge_number,
        delayMs: raw.delay_ms,
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_notification_request_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_notification_request_t>();
    pointer.ref.tag = tag == null
        ? ffi.nullptr
        : tag!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.title = title == null
        ? ffi.nullptr
        : title!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.subtitle = subtitle == null
        ? ffi.nullptr
        : subtitle!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.body = body == null
        ? ffi.nullptr
        : body!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.channel_id = channelId == null
        ? ffi.nullptr
        : channelId!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.payload = payload == null
        ? ffi.nullptr
        : payload!.toNativeUtf8().cast<ffi.Char>();
    final actionsItems = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(actions.length);
    for (var i = 0; i < actions.length; ++i) {
      actionsItems[i] = actions[i].toNativeUtf8().cast<ffi.Char>();
    }
    pointer.ref.actions.items = actionsItems;
    pointer.ref.actions.count = actions.length;
    pointer.ref.is_silent = isSilent;
    pointer.ref.badge_number = badgeNumber;
    pointer.ref.delay_ms = delayMs;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_notification_request_t> pointer) {
    if (pointer.ref.tag != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.tag);
    }
    if (pointer.ref.title != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.title);
    }
    if (pointer.ref.subtitle != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.subtitle);
    }
    if (pointer.ref.body != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.body);
    }
    if (pointer.ref.channel_id != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.channel_id);
    }
    if (pointer.ref.payload != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.payload);
    }
    for (var i = 0; i < pointer.ref.actions.count; ++i) {
      pkg_ffi.calloc.free(pointer.ref.actions.items[i]);
    }
    pkg_ffi.calloc.free(pointer.ref.actions.items);
    pkg_ffi.calloc.free(pointer);
  }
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
        tag: NativeFfi.fromCString(raw.data.activated.tag),
        actionIndex: raw.data.activated.action_index,
        payload: NativeFfi.fromCString(raw.data.activated.payload),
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
  const NotificationActivatedEvent({
    required this.argument,
    required this.tag,
    required this.actionIndex,
    required this.payload,
  });

  /// Returns URL query parameters tag and action (open or button). Buttons after the first include a zero-based index. A missing index means zero.
  final String? argument;

  /// Returns the notification tag associated with this activation.
  final String? tag;

  /// Returns -1 for a tap on the notification body, or 0..N-1 for an action button.
  final int actionIndex;

  /// Returns the custom UTF-8 payload supplied when posting the notification.
  final String? payload;
}

/// The system notification service accepted a notification. Settings may suppress its banner.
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

/// Posts system notifications across desktop and mobile platforms. Subscribe before initialization to receive cold-launch activation events. Desktop calls belong on the UI thread. Events and async callbacks use the main dispatcher.
///
/// ```cpp
/// auto& manager = nativeapi::NotificationManager::GetInstance();
/// if (manager.Initialize()) {
///   nativeapi::NotificationRequest request;
///   request.tag = "export";
///   request.title = "Export finished";
///   request.body = "Report.pdf";
///   request.actions = {"Open"};
///   manager.PostAsync(request, [](bool ok) {});
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ UserNotifications in an application bundle.
/// - Windows: ✅ Windows 10+ toasts and Windows App SDK notifications.
/// - Linux: ✅ org.freedesktop.Notifications on the session bus with a GLib main loop.
/// - Android: ✅ NotificationManager, NotificationChannel, runtime POST_NOTIFICATIONS permission, AlarmManager delayed delivery, and PendingIntent activation via NativeApiHost.
/// - iOS: ✅ UNUserNotificationCenter with delegate proxy chaining, dynamic action categories, provisional/alert/sound/badge permissions, and time-interval triggers.
/// - OpenHarmony: ✅ @ohos.notificationManager, NotificationSlot, WantAgent activation, and non-blocking Promise-based async APIs after host context attachment.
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
  /// - Android: ⚠️ Delegates to Initialize(). Both arguments are ignored.
  /// - iOS: ⚠️ Delegates to Initialize(). Both arguments are ignored.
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

  /// Queries the current notification authorization status without prompting the user.
  ///
  /// - `callback`: Invoked asynchronously on the main dispatcher with the current status.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Queries UNUserNotificationCenter notification settings.
  /// - Windows: ✅ Queries ToastNotifier / AppNotificationManager setting.
  /// - Linux: ⚠️ Reports Granted when the notification backend is supported.
  /// - Android: ✅ Checks POST_NOTIFICATIONS on API 33+ and areNotificationsEnabled() on all levels.
  /// - iOS: ✅ Queries UNUserNotificationCenter notification settings.
  /// - OpenHarmony: ✅ Non-blocking query via notificationManager.isNotificationEnabled().
  void getPermissionStatusAsync(
    void Function(NotificationPermissionResult) callback,
  ) {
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
              NotificationPermissionResult.fromNative(
                arg0.cast<c.native_notification_permission_result_t>().ref,
              ),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_notification_manager_get_permission_status_async(
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Requests notification authorization from the user asynchronously.
  ///
  /// - `options`: Requested notification capabilities (alert, sound, badge, provisional).
  /// - `callback`: Invoked asynchronously on the main dispatcher with the resulting status.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Requests UNUserNotificationCenter authorization with the specified options.
  /// - Windows: ⚠️ No runtime prompt; reports current permission status.
  /// - Linux: ⚠️ No runtime prompt; reports current permission status.
  /// - Android: ✅ Requests POST_NOTIFICATIONS dynamically on API 33+; reports enabled state on API &lt; 33.
  /// - iOS: ✅ Requests UNUserNotificationCenter authorization with alert/sound/badge/provisional options.
  /// - OpenHarmony: ✅ Non-blocking request via notificationManager.requestEnableNotification(context).
  void requestPermissionAsync(
    NotificationPermissionOptions options,
    void Function(NotificationPermissionResult) callback,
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
              NotificationPermissionResult.fromNative(
                arg0.cast<c.native_notification_permission_result_t>().ref,
              ),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_notification_manager_request_permission_async(
      optionsPointer.ref,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    NotificationPermissionOptions.freeNative(optionsPointer);
  }

  /// Registers or updates a notification channel (Android) or slot (OpenHarmony).
  ///
  /// - `channel`: Channel configuration with a non-empty id and name.
  ///
  /// Returns: False if the channel configuration is invalid or native registration fails.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ⚠️ Validates parameters and returns true (no native channel concept).
  /// - Windows: ⚠️ Validates parameters and returns true (no native channel concept).
  /// - Linux: ⚠️ Validates parameters, records importance for urgency hints, and returns true.
  /// - Android: ✅ Creates a system NotificationChannel on API 26+; records locally on API &lt; 26.
  /// - iOS: ⚠️ Validates parameters and returns true (no native channel concept).
  /// - OpenHarmony: ✅ Records channel mapping and registers NotificationSlot via addSlot().
  bool registerChannel(NotificationChannel channel) {
    final channelPointer = channel.allocNative();
    final result = c.native_notification_manager_register_channel(
      channelPointer.ref,
    );
    NotificationChannel.freeNative(channelPointer);
    return result;
  }

  /// Posts or schedules a structured local notification asynchronously.
  ///
  /// - `request`: Notification content, channel, payload, actions, badge, and optional delay.
  /// - `callback`: Invoked asynchronously on the main dispatcher with true if accepted/scheduled, or false if validation or native submission failed.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Supports up to four actions, payload, badge, and time-interval delay.
  /// - Windows: ✅ Supports up to five actions, payload, and delayed timer scheduling.
  /// - Linux: ✅ Supports actions, payload, urgency from channel, and GLib timeout delay.
  /// - Android: ✅ Supports channels, actions, payload, badge, and AlarmManager delayed scheduling.
  /// - iOS: ✅ Supports up to four actions, payload, badge, and UNTimeIntervalNotificationTrigger.
  /// - OpenHarmony: ✅ Supports slots, WantAgent actions, payload, badge, and delayed scheduling.
  void postAsync(NotificationRequest request, void Function(bool) callback) {
    final requestPointer = request.allocNative();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Bool, ffi.Pointer<ffi.Void>)
        >.listener((bool arg0, ffi.Pointer<ffi.Void> _) {
          callback(arg0);
        });
    c.native_notification_manager_post_async(
      requestPointer.ref,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    NotificationRequest.freeNative(requestPointer);
  }

  /// Shows a notification with an optional button. An empty label omits it.
  ///
  /// - `tag`: Replacement key. WinUI 3 accepts 1-16 ASCII letters, digits, underscores or hyphens. OpenHarmony requires 1-192 UTF-8 bytes without NUL and nonempty title/message.
  ///
  /// Returns: False on synchronous failure. macOS and iOS report delivery asynchronously.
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

  /// Posts or replaces a local notification after Initialize / InitializeForApp.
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
  /// - Android: ✅ Posts through the default notification channel.
  /// - iOS: ✅ Up to four actions via UNUserNotificationCenter.
  /// - OpenHarmony: ✅ Non-blocking post via @ohos.notificationManager.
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

  /// Removes a pending or delivered notification by tag.
  ///
  /// Returns: False on native failure.
  bool remove(String tag) {
    final tagNative = tag.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_notification_manager_remove(tagNative);
    pkg_ffi.calloc.free(tagNative);
    return result;
  }

  /// Removes all pending and delivered notifications posted by this application.
  ///
  /// Returns: False if the manager is not initialized or native removal fails.
  bool removeAll() {
    return c.native_notification_manager_remove_all();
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
