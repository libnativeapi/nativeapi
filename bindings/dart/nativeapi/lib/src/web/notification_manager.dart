// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';

import 'support.dart';
import 'unsupported.dart';

/// Start menu shortcut handling for unpackaged Windows apps.
enum NotificationShortcutPolicy {
  /// Create a missing shortcut or update its application ID.
  requireCreate(0),

  /// Require a matching shortcut without modifying it.
  requireNoCreate(1),

  /// Use the supplied application ID without checking the shortcut.
  ignore(2);

  /// Creates a [NotificationShortcutPolicy] with its native integer [value].
  const NotificationShortcutPolicy(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [NotificationShortcutPolicy] matching [value], falling back to [NotificationShortcutPolicy.requireCreate].
  static NotificationShortcutPolicy fromValue(int value) => switch (value) {
    0 => NotificationShortcutPolicy.requireCreate,
    1 => NotificationShortcutPolicy.requireNoCreate,
    2 => NotificationShortcutPolicy.ignore,
    _ => NotificationShortcutPolicy.requireCreate,
  };
}

/// Reason reported by the desktop notification service.
enum NotificationCloseReason {
  /// Programmatic removal or no specific reason supplied.
  unknown(0),

  /// The user dismissed the notification.
  userCanceled(1),

  /// The notification expired.
  timedOut(2);

  /// Creates a [NotificationCloseReason] with its native integer [value].
  const NotificationCloseReason(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [NotificationCloseReason] matching [value], falling back to [NotificationCloseReason.unknown].
  static NotificationCloseReason fromValue(int value) => switch (value) {
    0 => NotificationCloseReason.unknown,
    1 => NotificationCloseReason.userCanceled,
    2 => NotificationCloseReason.timedOut,
    _ => NotificationCloseReason.unknown,
  };
}

/// Base event for system notifications.
sealed class NotificationEvent {
  /// Creates a [NotificationEvent].
  const NotificationEvent();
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
  bool isSupported() => unsupported();

  /// Registers activation delivery with the host identity.
  ///
  /// Returns: False on registration failure or OpenHarmony authorization denial.
  bool initialize() => unsupported();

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
  ) => unsupported();

  /// Releases registration before stopping the UI loop. Delivered notifications remain.
  void shutdown() => unsupported();

  /// Shows a notification with an optional button. An empty label omits it.
  ///
  /// - `tag`: Replacement key. WinUI 3 accepts 1-16 ASCII letters, digits, underscores or hyphens. OpenHarmony requires 1-192 UTF-8 bytes without NUL and nonempty title/message.
  ///
  /// Returns: False on synchronous failure. macOS reports delivery asynchronously.
  bool show(String title, String message, String tag, String buttonLabel) =>
      unsupported();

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
  ) => unsupported();

  /// Removes a notification by tag.
  ///
  /// Returns: False on native failure.
  bool remove(String tag) => unsupported();

  /// Returns the most recent synchronous failure message. C callers release the returned string with free_c_str().
  String? getLastError() => unsupported();

  /// Registers [callback] for every `NotificationEvent` this `NotificationManager` emits.
  ListenerId addListener(FutureOr<void> Function(NotificationEvent) callback) =>
      unsupported();

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) => unsupported();
}
