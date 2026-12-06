// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'unsupported.dart';

enum UrlOpenErrorCode {
  none(0),
  invalidUrlEmpty(1),
  invalidUrlMissingScheme(2),
  invalidUrlUnsupportedScheme(3),
  unsupportedPlatform(4),
  invocationFailed(5);

  /// Creates a [UrlOpenErrorCode] with its native integer [value].
  const UrlOpenErrorCode(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [UrlOpenErrorCode] matching [value], falling back to [UrlOpenErrorCode.none].
  static UrlOpenErrorCode fromValue(int value) => switch (value) {
    0 => UrlOpenErrorCode.none,
    1 => UrlOpenErrorCode.invalidUrlEmpty,
    2 => UrlOpenErrorCode.invalidUrlMissingScheme,
    3 => UrlOpenErrorCode.invalidUrlUnsupportedScheme,
    4 => UrlOpenErrorCode.unsupportedPlatform,
    5 => UrlOpenErrorCode.invocationFailed,
    _ => UrlOpenErrorCode.none,
  };
}

class UrlOpenResult {
  /// Creates a [UrlOpenResult] value.
  const UrlOpenResult({
    required this.success,
    required this.errorCode,
    required this.errorMessage,
  });

  final bool success;
  final UrlOpenErrorCode errorCode;
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UrlOpenResult &&
          other.success == success &&
          other.errorCode == errorCode &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(success, errorCode, errorMessage);

  @override
  String toString() =>
      'UrlOpenResult(success: $success, errorCode: $errorCode, errorMessage: $errorMessage)';
}

/// Opens HTTP/HTTPS links with the system's registered handler.
///
/// **Note:** Platform availability:
/// - macOS: ✅ NSWorkspace URL dispatch.
/// - Windows: ✅ ShellExecute URL dispatch.
/// - Linux: ✅ GIO desktop URI dispatch.
/// - Android: ❌ Not implemented in this native layer.
/// - iOS: ✅ UIApplication URL dispatch.
/// - OpenHarmony: ✅ Public UIAbilityContext dispatch after host/context attachment.
class UrlOpener {
  const UrlOpener._();

  /// The shared instance backed by the native singleton.
  static const UrlOpener instance = UrlOpener._();

  bool isSupported() => unsupported();

  /// Checks the link's scheme and platform handler. OpenHarmony queries the public bundle manager; declare http/https in the host module's querySchemes. A missing declaration, invalid link or unavailable handler returns false.
  bool canOpen(String url) => unsupported();

  /// Requests system URL dispatch. OpenHarmony requires a worker while the ArkTS UI thread processes the actual SDK completion callback. UI-thread calls fail explicitly. SDK foreground/permission rules apply; launch failure is returned as kInvocationFailed with its SDK diagnostic. Success acknowledges system dispatch, not network loading of the destination page.
  UrlOpenResult open(String url) => unsupported();
}
