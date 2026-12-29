// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';

/// Raw C enum conversion for [UrlOpenErrorCode].
extension UrlOpenErrorCodeNativeRaw on UrlOpenErrorCode {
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
        errorMessage: NativeFfi.fromCString(raw.error_message),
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

/// Opens URLs with the system's registered handler.
///
/// Supports any syntactically valid RFC 3986 scheme that has a registered OS handler — including http:, https:, mailto:, tel:, sms:, file:, system settings URIs (such as ms-settings: and x-apple.systempreferences:), and custom application URL schemes.
///
/// **Note:** Platform availability:
/// - macOS: ✅ NSWorkspace URL dispatch and handler probing (including file:).
/// - Windows: ✅ ShellExecuteW URL dispatch with COM initialization and AssocQueryStringW / file: handler probing.
/// - Linux: ✅ GIO desktop URI dispatch and scheme / file: handler probing.
/// - Android: ❌ Not implemented in this native layer.
/// - iOS: ✅ UIApplication URL dispatch and canOpenURL probing.
/// - OpenHarmony: ✅ Public UIAbilityContext dispatch after host/context attachment.
/// - WASI: ❌ No system URL handler.
class UrlOpener {
  const UrlOpener._();

  /// The shared instance backed by the native singleton.
  static const UrlOpener instance = UrlOpener._();

  bool isSupported() {
    return c.native_url_opener_is_supported();
  }

  /// Checks the URL's RFC 3986 scheme syntax and whether the OS reports a handler for the URL. Unsupported platforms return false. Desktop systems check the target path for file: URLs. On iOS, declare custom schemes in LSApplicationQueriesSchemes for both CanOpen and the Open preflight. OpenHarmony queries the public bundle manager; declare target schemes in the host module's querySchemes. A missing declaration, invalid link, or unavailable handler returns false.
  bool canOpen(String url) {
    final urlNative = url.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_url_opener_can_open(urlNative);
    pkg_ffi.calloc.free(urlNative);
    return result;
  }

  /// Requests system URL dispatch. On iOS 10+, success means the handler preflight passed and the request was submitted to UIKit. UIKit reports completion asynchronously, so a later failure is logged only. OpenHarmony requires a worker while the ArkTS UI thread processes the SDK completion callback. UI-thread calls fail explicitly. SDK foreground and permission rules apply. Launch failure returns kInvocationFailed with its SDK diagnostic. Success does not guarantee the page has loaded.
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
