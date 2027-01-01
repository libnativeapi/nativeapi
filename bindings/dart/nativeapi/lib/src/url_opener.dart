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
/// Supports any syntactically valid RFC 3986 scheme that has a registered OS handler — including `http:`, `https:`, `mailto:`, `tel:`, `sms:`, `file:`, system settings URIs (such as `ms-settings:` and `x-apple.systempreferences:`), and custom application URL schemes.
///
/// Prefer OpenAsync() from UI event handlers and cross-platform code: it is safe to call from the UI main thread or any worker thread on every platform and delivers the UrlOpenResult once on the main UI thread without blocking.
///
/// ```cpp
/// UrlOpener::GetInstance().OpenAsync("https://example.com",
///     [](const UrlOpenResult& result) {
///       if (!result.success) {
///         // Inspect result.error_code and result.error_message.
///       }
///     });
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ NSWorkspace URL dispatch and handler probing (including file:).
/// - Windows: ✅ ShellExecuteW URL dispatch with COM initialization and AssocQueryStringW / file: handler probing.
/// - Linux: ✅ GIO desktop URI dispatch and scheme / file: handler probing.
/// - Android: ✅ Intent.ACTION_VIEW dispatch via android_runtime (adds FLAG_ACTIVITY_NEW_TASK when no foreground Activity is attached).
/// - iOS: ✅ UIApplication URL dispatch and canOpenURL probing.
/// - OpenHarmony: ✅ UIAbilityContext.openLink (with startAbility fallback for non-http/https schemes such as mailto:/tel:) after host/context attachment.
/// - WASI: ⚠️ Opt-in browser host (`url-opener-host.js` for `http:`/`https:`/`mailto:`/`tel:`/`sms:`); plain WASI commands report unsupported.
class UrlOpener {
  const UrlOpener._();

  /// The shared instance backed by the native singleton.
  static const UrlOpener instance = UrlOpener._();

  bool isSupported() {
    return c.native_url_opener_is_supported();
  }

  /// Checks whether a URL has a valid RFC 3986 scheme and an available system handler.
  ///
  /// Desktop systems check the target path for `file:` URLs. On Android 11+ (API 30+), target schemes/intents must be declared in the app manifest `<queries>` element for package visibility. On iOS, declare custom schemes in `LSApplicationQueriesSchemes`. OpenHarmony queries the public bundle manager; declare target schemes in `querySchemes` in `module.json5`.
  ///
  /// - `url`: The URL to probe.
  ///
  /// Returns: true if the URL is valid and the platform reports a handler; false for an invalid URL, unavailable handler, or missing manifest visibility.
  bool canOpen(String url) {
    final urlNative = url.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_url_opener_can_open(urlNative);
    pkg_ffi.calloc.free(urlNative);
    return result;
  }

  /// Synchronously requests system URL dispatch.
  ///
  /// OpenHarmony requires a worker thread while the ArkTS UI thread processes the SDK completion callback; UI-thread calls fail explicitly. Prefer OpenAsync() when calling from the UI main thread.
  ///
  /// - `url`: The URL to open.
  ///
  /// Returns: UrlOpenResult describing dispatch success or failure. Success acknowledges system dispatch, not network loading of the destination.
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

  /// Non-blocking URL dispatch safe to invoke from the UI main thread or any worker thread.
  ///
  /// Supports http/https links as well as system schemes declared by the host (mailto:, tel:, sms:, custom schemes). Invokes `callback` (if non-null) exactly once on the main UI thread with the dispatch outcome.
  ///
  /// - `url`: The URL to open.
  /// - `callback`: Completion callback invoked once on the main UI thread with the UrlOpenResult.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSWorkspace dispatch with async RunOnMainThread callback
  /// - Windows: ✅ Fully supported - ShellExecute dispatch with async RunOnMainThread callback
  /// - Linux: ✅ Fully supported - GIO URI dispatch with async RunOnMainThread callback
  /// - Android: ✅ Fully supported - Intent.ACTION_VIEW dispatch on the main Looper (adds FLAG_ACTIVITY_NEW_TASK when no foreground Activity is attached)
  /// - iOS: ✅ Fully supported - -\[UIApplication openURL:options:completionHandler:\] on the main queue with zero blocking or nested run loops
  /// - OpenHarmony: ✅ Fully supported - UIAbilityContext.openLink (mailto:/tel:/sms: fall back to startAbility) via non-blocking Promise callbacks on the ArkTS UI thread; safe to call directly from the UI main thread
  void openAsync(String url, void Function(UrlOpenResult) callback) {
    final urlNative = url.toNativeUtf8().cast<ffi.Char>();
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
              UrlOpenResult.fromNative(
                arg0.cast<c.native_url_open_result_t>().ref,
              ),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_url_opener_open_async(
      urlNative,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(urlNative);
  }
}
