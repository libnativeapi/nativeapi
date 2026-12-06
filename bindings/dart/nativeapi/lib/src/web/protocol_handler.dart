// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';

import 'support.dart';
import 'unsupported.dart';

/// Base class for incoming custom protocol (deep link) notifications.
sealed class ProtocolHandlerEvent {
  /// Creates a [ProtocolHandlerEvent].
  const ProtocolHandlerEvent();
}

/// A URL that targets one of the application's schemes arrived while it was running.
final class ProtocolUrlReceivedEvent extends ProtocolHandlerEvent {
  /// Creates a [ProtocolUrlReceivedEvent].
  const ProtocolUrlReceivedEvent({required this.url});

  /// Gets the complete URL as the system delivered it, scheme included.
  final String? url;
}

/// Receives URLs of the application's custom schemes (deep links).
///
/// This is the inbound side of URL handling; UrlOpener sends links out. The URL that launched the process is kept as the initial URL and is not repeated as an event, unless it arrived after GetInitialUrl() had already returned nullopt: the system can deliver it after a binding's startup code ran, and then it is emitted as well. Each URL delivered to the running process afterwards is emitted as a ProtocolUrlReceivedEvent. URLs that arrive while nothing listens are queued (at most 32, oldest dropped) and delivered to the first listener, so a listener added during startup does not miss a link. Events are emitted asynchronously on the UI thread.
///
/// Launch URLs arrive before most bindings load this library. Hosts have to capture them early: macOS and native C++ hosts call GetInstance() before the application finishes launching; Flutter apps depend on the protocol_handler plugin (leanflutter). The scheme itself is declared to the system by the application package (Info.plist CFBundleURLTypes, an Android intent filter, an MSIX uap:Protocol), or on unpackaged Windows apps written by Register().
///
/// ```cpp
/// auto& handler = ProtocolHandler::GetInstance();
/// handler.Register("myapp");
/// if (auto url = handler.GetInitialUrl()) {
///   // The app was launched by *url.
/// }
/// handler.AddListener<ProtocolUrlReceivedEvent>(
///     [](const ProtocolUrlReceivedEvent& event) { auto url = event.GetUrl(); });
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - kAEGetURL Apple events; launch URL needs GetInstance() before applicationDidFinishLaunching
/// - Windows: ✅ Fully supported - HKCU registration, command-line launch URL; a second instance forwards its URL with WM_COPYDATA (specs/protocol-handler.md)
/// - Linux: ❌ Not applicable - IsSupported() returns false
/// - Android: ⚠️ Host attachment required - VIEW intents forwarded by the Flutter plugin or a host bridge; IsSupported() is false until then
/// - iOS: ⚠️ Host attachment required - openURL / scene URL contexts forwarded by the Flutter plugin or a host bridge
/// - OpenHarmony: ❌ Not applicable - IsSupported() returns false
class ProtocolHandler {
  const ProtocolHandler._();

  /// The shared instance backed by the native singleton.
  static const ProtocolHandler instance = ProtocolHandler._();

  /// Checks if this process can receive custom protocol URLs.
  bool isSupported() => unsupported();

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
  /// - iOS: ⚠️ Declaration check - true when CFBundleURLTypes declares the scheme
  /// - OpenHarmony: ❌ Not applicable - Always returns false
  bool register(String scheme) => unsupported();

  /// Gets the URL that launched the application.
  ///
  /// Returns: The launch URL, or nullopt when the application was not launched by a URL, the host did not capture it, or it has not arrived yet; a launch URL that arrives after a nullopt answer is also emitted as a ProtocolUrlReceivedEvent.
  ///
  /// **See also:** ProtocolHandler for platform availability.
  String? getInitialUrl() => unsupported();

  /// Registers [callback] for every `ProtocolHandlerEvent` this `ProtocolHandler` emits.
  ListenerId addListener(
    FutureOr<void> Function(ProtocolHandlerEvent) callback,
  ) => unsupported();

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) => unsupported();
}
