// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';

/// Raw C enum conversion for [BiometricType].
extension BiometricTypeNativeRaw on BiometricType {
  /// The corresponding raw C enum value.
  c.native_biometric_type_t get raw =>
      c.native_biometric_type_t.fromValue(value);
}

/// Raw C enum conversion for [BiometricAvailability].
extension BiometricAvailabilityNativeRaw on BiometricAvailability {
  /// The corresponding raw C enum value.
  c.native_biometric_availability_t get raw =>
      c.native_biometric_availability_t.fromValue(value);
}

/// Raw C enum conversion for [BiometricAuthStatus].
extension BiometricAuthStatusNativeRaw on BiometricAuthStatus {
  /// The corresponding raw C enum value.
  c.native_biometric_auth_status_t get raw =>
      c.native_biometric_auth_status_t.fromValue(value);
}

/// Configuration options for a biometric authentication prompt.
class BiometricAuthOptions {
  /// Creates a [BiometricAuthOptions] value.
  const BiometricAuthOptions({
    this.title,
    this.subtitle,
    this.fallbackButtonTitle,
    required this.allowDeviceCredential,
    required this.isConfirmationRequired,
  });

  /// Prompt title (Android / OpenHarmony / Windows); nullopt uses application name or OS default.
  final String? title;

  /// Optional prompt subtitle (Android).
  final String? subtitle;

  /// Custom negative/fallback button label when allow_device_credential is false.
  final String? fallbackButtonTitle;

  /// Allow fallback to system lock-screen PIN, pattern, or password.
  final bool allowDeviceCredential;

  /// Require explicit confirmation tap after passive face recognition (Android).
  final bool isConfirmationRequired;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BiometricAuthOptions &&
          other.title == title &&
          other.subtitle == subtitle &&
          other.fallbackButtonTitle == fallbackButtonTitle &&
          other.allowDeviceCredential == allowDeviceCredential &&
          other.isConfirmationRequired == isConfirmationRequired);

  @override
  int get hashCode => Object.hash(
    title,
    subtitle,
    fallbackButtonTitle,
    allowDeviceCredential,
    isConfirmationRequired,
  );

  @override
  String toString() =>
      'BiometricAuthOptions(title: $title, subtitle: $subtitle, fallbackButtonTitle: $fallbackButtonTitle, allowDeviceCredential: $allowDeviceCredential, isConfirmationRequired: $isConfirmationRequired)';

  /// Reads a [BiometricAuthOptions] from its native C form.
  factory BiometricAuthOptions.fromNative(
    c.native_biometric_auth_options_t raw,
  ) => BiometricAuthOptions(
    title: NativeFfi.fromCString(raw.title),
    subtitle: NativeFfi.fromCString(raw.subtitle),
    fallbackButtonTitle: NativeFfi.fromCString(raw.fallback_button_title),
    allowDeviceCredential: raw.allow_device_credential,
    isConfirmationRequired: raw.is_confirmation_required,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_biometric_auth_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_biometric_auth_options_t>();
    pointer.ref.title = title?.toNativeUtf8().cast<ffi.Char>() ?? ffi.nullptr;
    pointer.ref.subtitle =
        subtitle?.toNativeUtf8().cast<ffi.Char>() ?? ffi.nullptr;
    pointer.ref.fallback_button_title =
        fallbackButtonTitle?.toNativeUtf8().cast<ffi.Char>() ?? ffi.nullptr;
    pointer.ref.allow_device_credential = allowDeviceCredential;
    pointer.ref.is_confirmation_required = isConfirmationRequired;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_biometric_auth_options_t> pointer,
  ) {
    if (pointer.ref.title != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.title);
    }
    if (pointer.ref.subtitle != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.subtitle);
    }
    if (pointer.ref.fallback_button_title != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.fallback_button_title);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Outcome payload delivered when an authentication request settles.
class BiometricAuthResult {
  /// Creates a [BiometricAuthResult] value.
  const BiometricAuthResult({
    required this.status,
    required this.isAuthenticated,
    required this.errorMessage,
  });

  /// Machine-readable outcome status.
  final BiometricAuthStatus status;

  /// True iff status == BiometricAuthStatus::Authenticated.
  final bool isAuthenticated;

  /// Optional diagnostic or localized platform error message; empty on success.
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BiometricAuthResult &&
          other.status == status &&
          other.isAuthenticated == isAuthenticated &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(status, isAuthenticated, errorMessage);

  @override
  String toString() =>
      'BiometricAuthResult(status: $status, isAuthenticated: $isAuthenticated, errorMessage: $errorMessage)';

  /// Reads a [BiometricAuthResult] from its native C form.
  factory BiometricAuthResult.fromNative(
    c.native_biometric_auth_result_t raw,
  ) => BiometricAuthResult(
    status: BiometricAuthStatus.fromValue(raw.statusAsInt),
    isAuthenticated: raw.is_authenticated,
    errorMessage: NativeFfi.fromCString(raw.error_message),
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_biometric_auth_result_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_biometric_auth_result_t>();
    pointer.ref.statusAsInt = status.value;
    pointer.ref.is_authenticated = isAuthenticated;
    pointer.ref.error_message = errorMessage == null
        ? ffi.nullptr
        : errorMessage!.toNativeUtf8().cast<ffi.Char>();
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_biometric_auth_result_t> pointer,
  ) {
    if (pointer.ref.error_message != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.error_message);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Cross-platform biometric and device-credential user authentication.
///
/// Presents the operating system's native biometric authentication prompt (Face ID, Touch ID, Optic ID, Android BiometricPrompt, OpenHarmony UserAuthenticationKit, or Windows Hello) with optional fallback to the system lock-screen credential, and supports programmatic cancellation while a prompt is active.
///
/// ```cpp
/// auto& auth = nativeapi::BiometricAuth::GetInstance();
/// if (nativeapi::BiometricAuth::IsSupported() &&
///     auth.GetAvailability() == nativeapi::BiometricAvailability::Available) {
///   nativeapi::BiometricAuthOptions options;
///   options.title = "Confirm payment";
///   options.allow_device_credential = true;
///   nativeapi::BiometricAuthRequestId request_id = auth.Authenticate(
///       "Authenticate to confirm transfer", options,
///       [](const nativeapi::BiometricAuthResult& result) {
///         if (result.is_authenticated) {
///           // Proceed with protected action.
///         }
///       });
///   (void)request_id;
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Uses LocalAuthentication (LAContext) for Touch ID, Apple Watch, and system password fallback.
/// - Windows: ✅ Fully supported - Uses Windows Hello (UserConsentVerifier / IUserConsentVerifierInterop).
/// - Linux: ❌ Not supported - IsSupported() returns false; Authenticate() reports NotAvailable.
/// - Android: ✅ Fully supported - Uses framework android.hardware.biometrics.BiometricPrompt and BiometricManager (API 28+, no AndroidX FragmentActivity required); requires android.permission.USE_BIOMETRIC.
/// - iOS: ✅ Fully supported - Uses LocalAuthentication (LAContext) for Face ID, Touch ID, and passcode fallback; Face ID requires NSFaceIDUsageDescription in Info.plist.
/// - OpenHarmony: ✅ Fully supported - Uses @ohos.userIAM.userAuth (ATL3); requires ohos.permission.ACCESS_BIOMETRIC in module.json5.
class BiometricAuth {
  const BiometricAuth._();

  /// The shared instance backed by the native singleton.
  static const BiometricAuth instance = BiometricAuth._();

  /// Checks whether biometric authentication is supported on the current platform.
  ///
  /// Returns: true if the platform provides a biometric authentication backend; false on unsupported platforms (Linux, WASI) or uninitialized runtimes.
  bool isSupported() {
    return c.native_biometric_auth_is_supported();
  }

  /// Queries the current biometric hardware and enrollment readiness.
  ///
  /// Returns: Current biometric availability status, or BiometricAvailability::Unknown if unsupported or unable to query.
  BiometricAvailability getAvailability() {
    final raw = c.native_biometric_auth_get_availability();
    return BiometricAvailability.fromValue(raw.value);
  }

  /// Checks whether system lock-screen credential authentication (PIN, pattern, or password) is configured and available as a fallback.
  ///
  /// Returns: true if device credential authentication is available; false otherwise.
  bool isDeviceCredentialAvailable() {
    return c.native_biometric_auth_is_device_credential_available();
  }

  /// Returns the biometric sensor types available on this device.
  ///
  /// Returns: Vector of available BiometricType values, or empty if none are available.
  List<BiometricType> getAvailableTypes() {
    final list = c.native_biometric_auth_get_available_types();
    final items = <BiometricType>[];
    if (list.values != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        items.add(BiometricType.fromValue(list.values[i]));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_biometric_type_list_t>();
    listPointer.ref = list;
    c.native_biometric_type_list_free(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Starts an asynchronous biometric or device-credential authentication request.
  ///
  /// The completion `callback` is guaranteed to be invoked exactly once on the platform main thread (when main-thread dispatch is available) and released immediately afterward.
  ///
  /// - `reason`: Human-readable reason shown to the user explaining why authentication is needed.
  /// - `options`: Prompt customization and device-credential fallback options.
  /// - `callback`: Completion callback invoked once with the authentication result.
  ///
  /// Returns: Non-zero request ID for an active prompt that can be canceled with CancelAuthentication(), or 0 if the request settled immediately before presenting a prompt (in which case `callback` is still invoked once).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Uses LAContext evaluatePolicy; CancelAuthentication() calls \[context invalidate\].
  /// - Windows: ✅ Uses IUserConsentVerifierInterop::RequestVerificationForWindowAsync; title/subtitle/fallback_button_title are ignored by Windows Hello.
  /// - Linux: ❌ Not supported - Invokes callback with BiometricAuthStatus::NotAvailable and returns 0.
  /// - Android: ✅ Uses framework BiometricPrompt (API 28+); allow_device_credential omits negative button on API 29+ to prevent IllegalArgumentException.
  /// - iOS: ✅ Uses LAContext evaluatePolicy; refuses Face ID and reports NotAvailable if NSFaceIDUsageDescription is absent from Info.plist.
  /// - OpenHarmony: ✅ Uses @ohos.userIAM.userAuth getUserAuthInstance and start(); CancelAuthentication() calls cancel().
  BiometricAuthRequestId authenticate(
    String reason,
    BiometricAuthOptions options,
    void Function(BiometricAuthResult) callback,
  ) {
    final reasonNative = reason.toNativeUtf8().cast<ffi.Char>();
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
              BiometricAuthResult.fromNative(
                arg0.cast<c.native_biometric_auth_result_t>().ref,
              ),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    final result = c.native_biometric_auth_authenticate(
      reasonNative,
      optionsPointer.ref,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(reasonNative);
    BiometricAuthOptions.freeNative(optionsPointer);
    return result;
  }

  /// Cancels an in-flight authentication request and dismisses its prompt.
  ///
  /// When `request_id` matches an active request, the native prompt is dismissed and the request's callback is delivered once with BiometricAuthStatus::UserCanceled before its closure is released.
  ///
  /// - `requestId`: Identifier previously returned by Authenticate().
  ///
  /// Returns: true if the request was pending and cancellation was initiated; false if `request_id` is 0, unknown, or already completed/canceled.
  bool cancelAuthentication(BiometricAuthRequestId requestId) {
    return c.native_biometric_auth_cancel_authentication(requestId);
  }

  /// Checks whether the given authentication request is still in flight.
  ///
  /// - `requestId`: Identifier previously returned by Authenticate().
  ///
  /// Returns: true if the request is currently pending; false otherwise.
  bool isAuthenticationPending(BiometricAuthRequestId requestId) {
    return c.native_biometric_auth_is_authentication_pending(requestId);
  }
}
