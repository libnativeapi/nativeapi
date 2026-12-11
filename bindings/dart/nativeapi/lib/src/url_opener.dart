// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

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

  /// The corresponding raw C enum value.
  c.native_url_open_error_code_t get raw =>
      c.native_url_open_error_code_t.fromValue(value);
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

  /// Reads a [UrlOpenResult] from its native C form.
  factory UrlOpenResult.fromNative(c.native_url_open_result_t raw) =>
      UrlOpenResult(
        success: raw.success,
        errorCode: UrlOpenErrorCode.fromValue(raw.error_codeAsInt),
        errorMessage: raw.error_message == ffi.nullptr
            ? null
            : raw.error_message.cast<pkg_ffi.Utf8>().toDartString(),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_url_open_result_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_url_open_result_t>();
    pointer.ref.success = success;
    pointer.ref.error_codeAsInt = errorCode.value;
    pointer.ref.error_message = errorMessage == null
        ? ffi.nullptr
        : errorMessage!.toNativeUtf8().cast<ffi.Char>();
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_url_open_result_t> pointer) {
    if (pointer.ref.error_message != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.error_message);
    }
    pkg_ffi.calloc.free(pointer);
  }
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

  bool isSupported() {
    return c.native_url_opener_is_supported();
  }

  /// Checks the link's scheme and platform handler. OpenHarmony queries the public bundle manager; declare http/https in the host module's querySchemes. A missing declaration, invalid link or unavailable handler returns false.
  bool canOpen(String url) {
    final urlNative = url.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_url_opener_can_open(urlNative);
    pkg_ffi.calloc.free(urlNative);
    return result;
  }

  /// Requests system URL dispatch. OpenHarmony requires a worker while the ArkTS UI thread processes the actual SDK completion callback. UI-thread calls fail explicitly. SDK foreground/permission rules apply; launch failure is returned as kInvocationFailed with its SDK diagnostic. Success acknowledges system dispatch, not network loading of the destination page.
  UrlOpenResult open(String url) {
    final urlNative = url.toNativeUtf8().cast<ffi.Char>();
    final raw = c.native_url_opener_open(urlNative);
    pkg_ffi.calloc.free(urlNative);
    final result = UrlOpenResult.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_url_open_result_t>();
    rawPointer.ref = raw;
    c.native_url_open_result_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }
}
