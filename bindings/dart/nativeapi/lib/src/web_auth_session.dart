// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'window.dart';

import 'shared_types.dart';
import 'callbacks.dart';

/// Raw C enum conversion for [WebAuthStatus].
extension WebAuthStatusNativeRaw on WebAuthStatus {
  /// The corresponding raw C enum value.
  c.native_web_auth_status_t get raw =>
      c.native_web_auth_status_t.fromValue(value);
}

/// Result delivered once when a WebAuthSession finishes or fails.
class WebAuthResult {
  /// Creates a [WebAuthResult] value.
  const WebAuthResult({
    required this.status,
    required this.callbackUrl,
    required this.errorMessage,
  });

  /// Final outcome status of the authentication session.
  final WebAuthStatus status;

  /// Complete callback redirect URL including query and fragment when status == Completed.
  final String? callbackUrl;

  /// Human-readable diagnostic message when status != Completed; empty on success.
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WebAuthResult &&
          other.status == status &&
          other.callbackUrl == callbackUrl &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(status, callbackUrl, errorMessage);

  @override
  String toString() =>
      'WebAuthResult(status: $status, callbackUrl: $callbackUrl, errorMessage: $errorMessage)';

  /// Reads a [WebAuthResult] from its native C form.
  factory WebAuthResult.fromNative(c.native_web_auth_result_t raw) =>
      WebAuthResult(
        status: WebAuthStatus.fromValue(raw.statusAsInt),
        callbackUrl: NativeFfi.fromCString(raw.callback_url),
        errorMessage: NativeFfi.fromCString(raw.error_message),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_web_auth_result_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_web_auth_result_t>();
    pointer.ref.statusAsInt = status.value;
    pointer.ref.callback_url = callbackUrl == null
        ? ffi.nullptr
        : callbackUrl!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.error_message = errorMessage == null
        ? ffi.nullptr
        : errorMessage!.toNativeUtf8().cast<ffi.Char>();
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_web_auth_result_t> pointer) {
    if (pointer.ref.callback_url != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.callback_url);
    }
    if (pointer.ref.error_message != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.error_message);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// System secure browser authentication session for OAuth 2.0 / OIDC / SSO (IdTypeTag = 48).
///
/// Implements RFC 8252 native-app authentication using the platform's secure system browser session instead of an embedded WebView. Captures the OAuth redirect URL without leaking sensitive tokens to global ProtocolHandler listeners, supports ephemeral (non-persistent cookie) sessions where available, and deterministically reports WebAuthStatus::UserCanceled when the user dismisses the browser or when Cancel() / destruction interrupts an active session.
///
/// Only one authentication session may be active per process at a time; calling Start() while another session is active fails immediately with WebAuthStatus::SessionAlreadyActive.
///
/// ```cpp
/// auto session = std::make_shared<WebAuthSession>(
///     "https://idp.example.com/oauth/authorize?client_id=demo&redirect_uri=myapp%3A%2F%2Fcallback",
///     "myapp");
/// session->SetPrefersEphemeral(true);
/// session->Start([](const WebAuthResult& result) {
///   if (result.status == WebAuthStatus::Completed) {
///     // Exchange authorization code from result.callback_url.
///   }
/// });
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - ASWebAuthenticationSession (ephemeral sessions and HTTPS callbacks on macOS 14.4+)
/// - Windows: ✅ Fully supported - RFC 8252 loopback HTTP listener for http://127.0.0.1 and http://localhost callbacks, or isolated ProtocolHandler redirect interception with system browser launch
/// - Linux: ✅ Fully supported - RFC 8252 loopback HTTP listener for http://127.0.0.1 and http://localhost callbacks, or isolated ProtocolHandler redirect interception with system browser launch
/// - Android: ✅ Fully supported - Chrome Custom Tabs (with ephemeral browsing on Android 15+) or system browser fallback, isolated NewIntent interception, and deterministic cancel detection via ManagementActivity or Activity onResume
/// - iOS: ✅ Fully supported - ASWebAuthenticationSession (ephemeral sessions and HTTPS callbacks on iOS 17.4+)
/// - OpenHarmony: ✅ Fully supported - UIAbilityContext.openLink with priority HandleAbilityWant interception and onForeground user-cancel detection
class WebAuthSession extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  WebAuthSession.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_web_auth_session_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  WebAuthSession.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates an authentication session targeting `auth_url` and `callback_scheme`.
  ///
  /// - `authUrl`: Initial authorization URL using the http:// or https:// scheme.
  /// - `callbackScheme`: Expected redirect URL scheme without "://" (for example "myapp" or "http" for RFC 8252 desktop loopback redirects). May be empty when SetCallbackHttpsTarget() is configured before Start().
  ///
  /// Returns `null` if the native side failed.
  static WebAuthSession? create(String authUrl, String callbackScheme) {
    final authUrlNative = authUrl.toNativeUtf8().cast<ffi.Char>();
    final callbackSchemeNative = callbackScheme.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_web_auth_session_create(
      authUrlNative,
      callbackSchemeNative,
    );
    pkg_ffi.calloc.free(authUrlNative);
    pkg_ffi.calloc.free(callbackSchemeNative);
    if (handle == 0) return null;
    return WebAuthSession.fromHandle(handle);
  }

  /// Checks whether system browser authentication sessions are supported on this platform.
  ///
  /// Returns: true if WebAuthSession can start sessions on this platform; false otherwise (for example on WASI or before a mobile host runtime is initialized).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Returns true on macOS 10.15+
  /// - Windows: ✅ Fully supported - Returns true when UrlOpener is available
  /// - Linux: ✅ Fully supported - Returns true when UrlOpener is available
  /// - Android: ⚠️ Host initialization required - Returns true after android_runtime initialization
  /// - iOS: ✅ Fully supported - Returns true on iOS 12+
  /// - OpenHarmony: ⚠️ Host attachment required - Returns true when UIAbilityContext is attached
  static bool isSupported() {
    return c.native_web_auth_session_is_supported();
  }

  /// Checks whether ephemeral (non-persistent cookie) authentication sessions are supported.
  ///
  /// Returns: true when SetPrefersEphemeral(true) is honored by the platform browser backend; false when the platform always uses a regular system browser profile.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - ASWebAuthenticationSession.prefersEphemeralWebBrowserSession
  /// - Windows: ❌ Not supported - External system browser does not expose ephemeral sessions
  /// - Linux: ❌ Not supported - External system browser does not expose ephemeral sessions
  /// - Android: ⚠️ API 35+ (Android 15+) - Supported when a Custom Tabs provider supports ephemeral browsing; falls back to regular Custom Tabs otherwise
  /// - iOS: ✅ Fully supported - ASWebAuthenticationSession.prefersEphemeralWebBrowserSession
  /// - OpenHarmony: ❌ Not supported - System browser openLink does not expose ephemeral sessions
  static bool isEphemeralSupported() {
    return c.native_web_auth_session_is_ephemeral_supported();
  }

  /// Gets the initial authorization URL configured for this session.
  ///
  /// Returns: The authorization URL passed to the constructor.
  String? get authUrl {
    final resultPointer = c.native_web_auth_session_get_auth_url(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Gets the custom callback URL scheme configured for this session.
  ///
  /// Returns: The callback scheme passed to the constructor.
  String? get callbackScheme {
    final resultPointer = c.native_web_auth_session_get_callback_scheme(
      nativeHandle,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Configures an HTTPS Universal Link / App Link callback target instead of a custom scheme.
  ///
  /// Passing an empty `host` clears the HTTPS callback target and reverts to the custom `callback_scheme`. Changes are ignored while the session is active.
  ///
  /// - `host`: Expected HTTPS callback host (for example "app.example.com").
  /// - `path`: Expected HTTPS callback path prefix (for example "/oauth/callback").
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Supported on macOS 14.4+ via ASWebAuthenticationSessionCallback HTTPS matching
  /// - Windows: ⚠️ Recorded only - Desktop OAuth flows use loopback http or custom schemes
  /// - Linux: ⚠️ Recorded only - Desktop OAuth flows use loopback http or custom schemes
  /// - Android: ✅ Fully supported - Matches HTTPS App Link redirect Intents
  /// - iOS: ✅ Supported on iOS 17.4+ via ASWebAuthenticationSessionCallback HTTPS matching
  /// - OpenHarmony: ✅ Fully supported - Matches HTTPS App Linking Want URIs
  void setCallbackHttpsTarget(String host, String path) {
    final hostNative = host.toNativeUtf8().cast<ffi.Char>();
    final pathNative = path.toNativeUtf8().cast<ffi.Char>();
    c.native_web_auth_session_set_callback_https_target(
      nativeHandle,
      hostNative,
      pathNative,
    );
    pkg_ffi.calloc.free(hostNative);
    pkg_ffi.calloc.free(pathNative);
  }

  /// Gets the configured HTTPS callback host.
  ///
  /// Returns: The configured HTTPS host, or empty string when using a custom scheme.
  ///
  /// **See also:** SetCallbackHttpsTarget() for platform availability.
  String? get callbackHttpsHost {
    final resultPointer = c.native_web_auth_session_get_callback_https_host(
      nativeHandle,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Gets the configured HTTPS callback path.
  ///
  /// Returns: The configured HTTPS path, or empty string when unset.
  ///
  /// **See also:** SetCallbackHttpsTarget() for platform availability.
  String? get callbackHttpsPath {
    final resultPointer = c.native_web_auth_session_get_callback_https_path(
      nativeHandle,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Sets whether the session prefers an ephemeral browser session without shared cookies.
  ///
  /// Changes are ignored while the session is active.
  ///
  /// - `isEphemeral`: true to request an ephemeral browser session; false to allow shared cookies.
  ///
  /// **See also:** IsEphemeralSupported() for platform availability.
  void setPrefersEphemeral(bool isEphemeral) {
    c.native_web_auth_session_set_prefers_ephemeral(nativeHandle, isEphemeral);
  }

  /// Checks whether this session requests an ephemeral browser session.
  ///
  /// Returns: true if ephemeral browsing is preferred; false otherwise.
  ///
  /// **See also:** SetPrefersEphemeral() for platform availability.
  bool prefersEphemeral() {
    return c.native_web_auth_session_prefers_ephemeral(nativeHandle);
  }

  /// Sets the parent window used as the presentation anchor for the authentication UI.
  ///
  /// Pass nullptr to clear the explicit parent and use the platform's active key/main window. Changes are ignored while the session is active.
  ///
  /// - `value`: Parent window to anchor the browser sheet, or nullptr for default resolution.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Returns the window's NSWindow from presentationContextProvider
  /// - Windows: ⚠️ Recorded only - External system browser is launched as an independent window
  /// - Linux: ⚠️ Recorded only - External system browser is launched as an independent window
  /// - Android: ⚠️ Recorded only - Uses the active foreground Activity
  /// - iOS: ✅ Fully supported - Prefers the window's UIWindow from presentationContextProvider
  /// - OpenHarmony: ⚠️ Recorded only - Uses the attached UIAbilityContext
  set parentWindow(Window? value) {
    c.native_web_auth_session_set_parent_window(
      nativeHandle,
      value?.nativeHandle ?? 0,
    );
  }

  /// Gets the parent window configured as the presentation anchor.
  ///
  /// Returns: The parent window, or nullptr if unset.
  ///
  /// **See also:** SetParentWindow() for platform availability.
  Window? get parentWindow {
    final handle = c.native_web_auth_session_get_parent_window(nativeHandle);
    if (handle == 0) return null;
    return Window.fromHandle(handle);
  }

  /// Checks whether this session is currently awaiting an authentication result.
  ///
  /// Returns: true while Start() has launched a session that has not yet settled; false otherwise.
  bool get isActive {
    return c.native_web_auth_session_is_active(nativeHandle);
  }

  /// Starts the authentication session asynchronously.
  ///
  /// Validates the authorization URL and callback target, enforces single-active-session mutual exclusion across the process, and launches the platform's secure browser flow. `callback` (if non-null) is guaranteed to be invoked exactly once with the outcome, including synchronous rejections such as WebAuthStatus::InvalidUrl or WebAuthStatus::SessionAlreadyActive.
  ///
  /// - `callback`: Completion callback invoked once with the final WebAuthResult.
  ///
  /// Returns: true if the browser session was successfully initiated and will settle asynchronously; false if startup was rejected immediately (in which case `callback` has already been notified with the failure status).
  bool start(void Function(WebAuthResult) callback) {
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
              WebAuthResult.fromNative(
                arg0.cast<c.native_web_auth_result_t>().ref,
              ),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    return c.native_web_auth_session_start(
      nativeHandle,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Cancels the active authentication session if it is running.
  ///
  /// Dismisses the platform authentication browser where supported and guarantees that the Start() callback is invoked once with WebAuthStatus::UserCanceled. Safe to call multiple times or when the session is not active.
  void cancel() {
    c.native_web_auth_session_cancel(nativeHandle);
  }
}
