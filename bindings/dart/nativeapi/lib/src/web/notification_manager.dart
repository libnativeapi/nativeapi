// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';

import 'support.dart';
import 'unsupported.dart';

/// One `NotificationEvent`, in its concrete form.
sealed class NotificationEvent {
  /// Creates a [NotificationEvent].
  const NotificationEvent();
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

  bool isSupported() => unsupported();

  /// Registers activation delivery. Call at application startup, after subscribing. OpenHarmony waits for actual authorization completion; denial returns false.
  bool initialize() => unsupported();

  /// Release registration before stopping the UI loop. Delivered notifications remain.
  void shutdown() => unsupported();

  /// Uses tag to replace an existing notification. Activation argument is tag=&lt;encoded tag&gt;&action=open or action=button. The optional button uses the latter. OpenHarmony tags contain 1-192 UTF-8 bytes without NUL; title/message must be nonempty. SDK display-length limits apply. True means accepted by the OS; notification settings may suppress the banner.
  bool show(String title, String message, String tag, String buttonLabel) =>
      unsupported();

  bool remove(String tag) => unsupported();

  String? getLastError() => unsupported();

  /// Registers [callback] for every `NotificationEvent` this `NotificationManager` emits.
  ListenerId addListener(FutureOr<void> Function(NotificationEvent) callback) =>
      unsupported();

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) => unsupported();
}
