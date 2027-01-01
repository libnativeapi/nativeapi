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

/// Base class for incoming custom protocol and associated-domain link notifications.
sealed class ProtocolHandlerEvent {
  /// Creates a [ProtocolHandlerEvent].
  const ProtocolHandlerEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static ProtocolHandlerEvent? fromNative(
    c.native_protocol_handler_event_t raw,
  ) {
    if (raw.typeAsInt ==
        c
            .native_protocol_handler_event_type_t
            .NATIVE_PROTOCOL_HANDLER_EVENT_TYPE_PROTOCOL_URL_RECEIVED
            .value) {
      return ProtocolUrlReceivedEvent(
        url: NativeFfi.fromCString(raw.data.protocol_url_received.url),
      );
    }
    return null;
  }
}

/// An inbound custom-scheme or associated-domain HTTPS link arrived while the app was running.
final class ProtocolUrlReceivedEvent extends ProtocolHandlerEvent {
  /// Creates a [ProtocolUrlReceivedEvent].
  const ProtocolUrlReceivedEvent({required this.url});

  /// Gets the complete URL as the system delivered it, scheme included.
  final String? url;
}

/// Receives inbound custom-scheme URLs (`myapp://...`) and associated-domain HTTPS links (Android App Links, iOS Universal Links, OpenHarmony App Linking).
///
/// This is the inbound side of URL handling; UrlOpener sends links out. The URL that launched the process is kept as the initial URL and is not repeated as an event, unless it arrived after GetInitialUrl() had already returned nullopt: the system can deliver it after a binding's startup code ran, and then it is emitted as well. Each URL delivered to the running process afterwards is emitted as a ProtocolUrlReceivedEvent. URLs that arrive while nothing listens are queued (at most 32, oldest dropped) and delivered to the first listener, so a listener added during startup does not miss a link. Events are emitted asynchronously on the UI thread.
///
/// Launch URLs arrive before most bindings load this library. Hosts have to capture them early: macOS and native C++ hosts call GetInstance() before the application finishes launching; Android hosts initialize `NativeApiHost` (or the Flutter `protocol_handler` plugin); iOS hosts forward `openURL` / `continueUserActivity` through `ios_runtime` (or the Flutter plugin); OpenHarmony hosts forward `onCreate(want)` / `onNewWant(want)` through `ohos_runtime`. Custom schemes and associated domains are declared to the system by the application package (`Info.plist` `CFBundleURLTypes` / Associated Domains, Android `<intent-filter>` with `android:autoVerify="true"`, OpenHarmony `skills[].uris` with `domainVerify: true`, or MSIX `uap:Protocol`), or on unpackaged Windows apps written by Register().
///
/// ```cpp
/// auto& handler = ProtocolHandler::GetInstance();
/// handler.Register("myapp");
/// if (auto url = handler.GetInitialUrl()) {
///   // The app was launched by *url (custom scheme or https:// associated link).
/// }
/// handler.AddListener<ProtocolUrlReceivedEvent>(
///     [](const ProtocolUrlReceivedEvent& event) { auto url = event.GetUrl(); });
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - kAEGetURL Apple events; launch URL needs GetInstance() before applicationDidFinishLaunching
/// - Windows: ✅ Fully supported - HKCU registration, command-line launch URL; a second instance forwards its URL with WM_COPYDATA (specs/protocol-handler.md)
/// - Linux: ❌ Not applicable - IsSupported() returns false
/// - Android: ⚠️ Host attachment required - captures Intent.ACTION_VIEW custom schemes and HTTPS App Links via android_runtime (NativeApiHost / AddNewIntentHandler) or the Flutter plugin bridge (idempotently deduplicated); IsSupported() is true once attached or initialized
/// - iOS: ⚠️ Host attachment required - captures custom-scheme openURL / scene URL contexts and HTTPS Universal Links (NSUserActivityTypeBrowsingWeb) via ios_runtime (HandleOpenUrl / HandleContinueUserActivity) or the Flutter plugin bridge
/// - OpenHarmony: ⚠️ Host attachment required - captures cold-launch onCreate(want) and warm onNewWant(want) want.uri (custom schemes and domainVerify HTTPS App Linking) via ohos_runtime (HandleAbilityWant); IsSupported() is true once attached or initialized
class ProtocolHandler {
  const ProtocolHandler._();

  /// The shared instance backed by the native singleton.
  static const ProtocolHandler instance = ProtocolHandler._();

  /// Checks if this process can receive custom protocol URLs.
  bool isSupported() {
    return c.native_protocol_handler_is_supported();
  }

  /// Registers this application as the handler of a URL scheme.
  ///
  /// - `scheme`: The scheme without "://", e.g. "myapp". It must start with a letter followed by letters, digits, "+", "-" or "."; it is matched case-insensitively.
  ///
  /// Returns: true if URLs of the scheme are routed to this application after the call; false for an invalid scheme, an undeclared scheme, a write failure, or an unsupported platform.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ⚠️ Declaration check - true when CFBundleURLTypes declares the scheme; re-registers the bundle with LaunchServices, never changes the user's default
  /// - Windows: ✅ Fully supported - writes HKCU\Software\Classes\<scheme&gt; pointing at this executable; returns false in an MSIX package, whose manifest declares it
  /// - Linux: ❌ Not applicable - Always returns false
  /// - Android: ⚠️ Declaration check - true when an activity of this package has a VIEW intent filter for the scheme
  /// - iOS: ⚠️ Declaration check - true when CFBundleURLTypes declares the scheme (Universal Links use the Associated Domains entitlement and do not require Register())
  /// - OpenHarmony: ⚠️ Declaration check - true when bundleManager.getBundleInfoForSelf reports a matching scheme in skills\[\].uris for an ability in this bundle
  bool register(String scheme) {
    final schemeNative = scheme.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_protocol_handler_register(schemeNative);
    pkg_ffi.calloc.free(schemeNative);
    return result;
  }

  /// Gets the URL that launched the application.
  ///
  /// Returns: The launch URL, or nullopt when the application was not launched by a URL, the host did not capture it, or it has not arrived yet; a launch URL that arrives after a nullopt answer is also emitted as a ProtocolUrlReceivedEvent.
  ///
  /// **See also:** ProtocolHandler for platform availability.
  String? getInitialUrl() {
    final resultPointer = c.native_protocol_handler_get_initial_url();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Registers [callback] for every `ProtocolHandlerEvent` this `ProtocolHandler` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(
    FutureOr<void> Function(ProtocolHandlerEvent) callback,
  ) {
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
                  : ProtocolHandlerEvent.fromNative(
                      event.cast<c.native_protocol_handler_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_protocol_handler_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_protocol_handler_remove_listener(listenerId);
}
