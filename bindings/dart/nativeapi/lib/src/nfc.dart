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

/// Raw C enum conversion for [NfcTnfType].
extension NfcTnfTypeNativeRaw on NfcTnfType {
  /// The corresponding raw C enum value.
  c.native_nfc_tnf_type_t get raw => c.native_nfc_tnf_type_t.fromValue(value);
}

/// Raw C enum conversion for [NfcSessionStopReason].
extension NfcSessionStopReasonNativeRaw on NfcSessionStopReason {
  /// The corresponding raw C enum value.
  c.native_nfc_session_stop_reason_t get raw =>
      c.native_nfc_session_stop_reason_t.fromValue(value);
}

/// A single NDEF record read from or written to an NFC tag.
///
/// Raw binary fields (`type`, `id`, and `payload`) are transported as standard RFC 4648 Base64 strings without data URI prefixes so they cross the C ABI and every language binding without binary buffer loss.
class NfcNdefRecord {
  /// Creates a [NfcNdefRecord] value.
  const NfcNdefRecord({
    required this.tnf,
    required this.typeBase64,
    required this.idBase64,
    required this.payloadBase64,
    required this.decodedTextOrUri,
  });

  /// Type Name Format classifying how to interpret type_base64 and payload_base64.
  final NfcTnfType tnf;

  /// Standard Base64-encoded NDEF record type bytes (e.g. "VA==" for "T", "VQ==" for "U").
  final String? typeBase64;

  /// Standard Base64-encoded optional NDEF record identifier bytes; empty if absent.
  final String? idBase64;

  /// Standard Base64-encoded NDEF record payload bytes.
  final String? payloadBase64;

  /// Convenience decoded UTF-8 text or URI when tnf is NfcTnfType::WellKnown and the type is "T" (Text) or "U" (URI); empty otherwise.
  final String? decodedTextOrUri;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NfcNdefRecord &&
          other.tnf == tnf &&
          other.typeBase64 == typeBase64 &&
          other.idBase64 == idBase64 &&
          other.payloadBase64 == payloadBase64 &&
          other.decodedTextOrUri == decodedTextOrUri);

  @override
  int get hashCode =>
      Object.hash(tnf, typeBase64, idBase64, payloadBase64, decodedTextOrUri);

  @override
  String toString() =>
      'NfcNdefRecord(tnf: $tnf, typeBase64: $typeBase64, idBase64: $idBase64, payloadBase64: $payloadBase64, decodedTextOrUri: $decodedTextOrUri)';

  /// Reads a [NfcNdefRecord] from its native C form.
  factory NfcNdefRecord.fromNative(c.native_nfc_ndef_record_t raw) =>
      NfcNdefRecord(
        tnf: NfcTnfType.fromValue(raw.tnfAsInt),
        typeBase64: NativeFfi.fromCString(raw.type_base64),
        idBase64: NativeFfi.fromCString(raw.id_base64),
        payloadBase64: NativeFfi.fromCString(raw.payload_base64),
        decodedTextOrUri: NativeFfi.fromCString(raw.decoded_text_or_uri),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_nfc_ndef_record_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_nfc_ndef_record_t>();
    pointer.ref.tnfAsInt = tnf.value;
    pointer.ref.type_base64 = typeBase64 == null
        ? ffi.nullptr
        : typeBase64!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.id_base64 = idBase64 == null
        ? ffi.nullptr
        : idBase64!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.payload_base64 = payloadBase64 == null
        ? ffi.nullptr
        : payloadBase64!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.decoded_text_or_uri = decodedTextOrUri == null
        ? ffi.nullptr
        : decodedTextOrUri!.toNativeUtf8().cast<ffi.Char>();
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_nfc_ndef_record_t> pointer) {
    if (pointer.ref.type_base64 != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.type_base64);
    }
    if (pointer.ref.id_base64 != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.id_base64);
    }
    if (pointer.ref.payload_base64 != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.payload_base64);
    }
    if (pointer.ref.decoded_text_or_uri != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.decoded_text_or_uri);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class for all NFC session events emitted by NfcManager.
sealed class NfcEvent {
  /// Creates a [NfcEvent].
  const NfcEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static NfcEvent? fromNative(c.native_nfc_event_t raw) {
    if (raw.typeAsInt ==
        c.native_nfc_event_type_t.NATIVE_NFC_EVENT_TYPE_TAG_DISCOVERED.value) {
      return NfcTagDiscoveredEvent(
        tag: NfcTag.borrowed(raw.data.tag_discovered.tag),
      );
    }
    if (raw.typeAsInt ==
        c.native_nfc_event_type_t.NATIVE_NFC_EVENT_TYPE_SESSION_STOPPED.value) {
      return NfcSessionStoppedEvent(
        reason: NfcSessionStopReason.fromValue(
          raw.data.session_stopped.reasonAsInt,
        ),
        message: NativeFfi.fromCString(raw.data.session_stopped.message),
      );
    }
    return null;
  }
}

/// Emitted when an NFC NDEF tag is detected and read during an active session.
final class NfcTagDiscoveredEvent extends NfcEvent {
  /// Creates a [NfcTagDiscoveredEvent].
  const NfcTagDiscoveredEvent({required this.tag});

  /// Returns the discovered NFC tag handle.
  final NfcTag tag;
}

/// Emitted when an active NFC tag discovery session terminates.
final class NfcSessionStoppedEvent extends NfcEvent {
  /// Creates a [NfcSessionStoppedEvent].
  const NfcSessionStoppedEvent({required this.reason, required this.message});

  /// Returns the reason the session stopped.
  final NfcSessionStopReason reason;

  /// Returns a human-readable diagnostic message, or empty when stopped normally.
  final String? message;
}

/// Handle to a discovered NFC NDEF tag (IdTypeTag = 57).
///
/// Instances are created by NfcManager and delivered via NfcTagDiscoveredEvent. Inspecting tag metadata and cached NDEF records is synchronous and safe from any thread; writing new NDEF records runs asynchronously and invokes the completion callback on the platform main thread.
///
/// ```cpp
/// auto& nfc = NfcManager::GetInstance();
/// nfc.AddListener<NfcTagDiscoveredEvent>([](const NfcTagDiscoveredEvent& e) {
///   auto tag = e.GetTag();
///   if (!tag) return;
///   std::string uid = tag->GetIdentifierHex();
///   for (size_t i = 0; i < tag->GetRecordCount(); ++i) {
///     auto record = tag->GetRecordAt(i);
///     (void)record.decoded_text_or_uri;
///   }
/// });
/// ```
///
/// **Note:** Uses GetRecordCount() and GetRecordAt() instead of returning a vector of structs to stay compatible with C ABI codegen rules, while WriteNdef() accepts `const std::vector<NfcNdefRecord>&` directly.
class NfcTag extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  NfcTag.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_nfc_tag_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  NfcTag.borrowed(super.nativeHandle) : super.borrowed();

  /// Returns the tag's hardware UID as an uppercase hexadecimal string.
  ///
  /// Returns: Uppercase hex UID (e.g. "04A1B2C3D4E580"), or empty if unavailable.
  String? get identifierHex {
    final resultPointer = c.native_nfc_tag_get_identifier_hex(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Checks if the tag currently allows writing NDEF messages.
  ///
  /// Returns: true if the tag is writable or NDEF-formatable; false if read-only or unsupported.
  bool get isWritable {
    return c.native_nfc_tag_is_writable(nativeHandle);
  }

  /// Returns the maximum NDEF message capacity of the tag in bytes.
  ///
  /// Returns: Maximum writable capacity in bytes, or 0 if unknown or not writable.
  int get maxCapacityBytes {
    return c.native_nfc_tag_get_max_capacity_bytes(nativeHandle);
  }

  /// Returns the number of NDEF records read from the tag.
  ///
  /// Returns: Number of cached NDEF records.
  int get recordCount {
    return c.native_nfc_tag_get_record_count(nativeHandle);
  }

  /// Returns the NDEF record at the given zero-based index.
  ///
  /// - `index`: Zero-based record index in `[0, GetRecordCount())`.
  ///
  /// Returns: The NDEF record, or an empty record (NfcTnfType::Empty) if out of range.
  NfcNdefRecord getRecordAt(int index) {
    final raw = c.native_nfc_tag_get_record_at(nativeHandle, index);
    final result = NfcNdefRecord.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_nfc_ndef_record_t>();
    rawPointer.ref = raw;
    c.native_nfc_ndef_record_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Asynchronously overwrites the tag with the supplied NDEF records.
  ///
  /// Keep the tag within NFC range until `callback` runs. If `records` is empty, contains invalid Base64, or the tag is not writable, `callback` is invoked with `false`.
  ///
  /// - `records`: Non-empty list of NDEF records to encode and write.
  /// - `callback`: Completion callback invoked once on the main thread with `true` on success or `false` on failure.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not applicable - Always invokes callback with false
  /// - Windows: ❌ Not applicable - Always invokes callback with false
  /// - Linux: ❌ Not applicable - Always invokes callback with false
  /// - Android: ✅ Fully supported - Writes via Ndef.writeNdefMessage() on a background I/O thread
  /// - iOS: ✅ Fully supported - Writes via CoreNFC NFCNDEFTag writeNDEF:completionHandler: (iOS 13+)
  /// - OpenHarmony: ✅ Fully supported - Writes via @ohos.nfc.tag NdefTag.writeNdef()
  void writeNdef(List<NfcNdefRecord> records, void Function(bool) callback) {
    final recordsItemPointers = [
      for (final item in records) item.allocNative(),
    ];
    final recordsBuffer = records.isEmpty
        ? ffi.nullptr.cast<c.native_nfc_ndef_record_t>()
        : pkg_ffi.calloc<c.native_nfc_ndef_record_t>(records.length);
    for (var i = 0; i < records.length; i++) {
      recordsBuffer[i] = recordsItemPointers[i].ref;
    }
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Bool, ffi.Pointer<ffi.Void>)
        >.listener((bool arg0, ffi.Pointer<ffi.Void> _) {
          callback(arg0);
        });
    c.native_nfc_tag_write_ndef(
      nativeHandle,
      recordsBuffer,
      records.length,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    for (final itemPointer in recordsItemPointers) {
      NfcNdefRecord.freeNative(itemPointer);
    }
    if (recordsBuffer != ffi.nullptr) {
      pkg_ffi.calloc.free(recordsBuffer);
    }
  }
}

/// Singleton manager for cross-mobile NFC NDEF tag reading and writing sessions.
///
/// Bridges CoreNFC (`NFCNDEFReaderSession`) on iOS, `NfcAdapter` foreground reader mode (`enableReaderMode`) on Android, and `@ohos.nfc.controller` + `@ohos.nfc.tag` foreground dispatch on OpenHarmony. Desktop platforms and WASI report `IsSupported() == false`.
///
/// ```cpp
/// auto& nfc = NfcManager::GetInstance();
/// if (NfcManager::IsSupported() && nfc.IsEnabled()) {
///   nfc.AddListener<NfcTagDiscoveredEvent>([](const NfcTagDiscoveredEvent& event) {
///     auto tag = event.GetTag();
///     if (tag && tag->GetRecordCount() > 0) {
///       auto first = tag->GetRecordAt(0);
///       (void)first.decoded_text_or_uri;
///     }
///   });
///   nfc.AddListener<NfcSessionStoppedEvent>([](const NfcSessionStoppedEvent& event) {
///     (void)event.GetReason();
///   });
///   nfc.StartTagSession("Hold your device near an NFC tag", true);
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ❌ Unsupported - IsSupported() returns false
/// - Windows: ❌ Unsupported - IsSupported() returns false
/// - Linux: ❌ Unsupported - IsSupported() returns false
/// - Android: ✅ Fully supported - Requires android.permission.NFC and an active foreground Activity
/// - iOS: ✅ Fully supported - Requires iOS 13+, CoreNFC NDEF entitlement, and NFCReaderUsageDescription
/// - OpenHarmony: ✅ Fully supported - Requires ohos.permission.NFC_TAG and an attached UIAbilityContext
class NfcManager {
  const NfcManager._();

  /// The shared instance backed by the native singleton.
  static const NfcManager instance = NfcManager._();

  /// Checks if NFC NDEF tag scanning is supported on the current device and platform.
  ///
  /// Returns: true if NFC hardware and platform NDEF reader APIs are available; false otherwise.
  bool isSupported() {
    return c.native_nfc_manager_is_supported();
  }

  /// Checks if writing NDEF messages to writable NFC tags is supported on this platform.
  ///
  /// Returns: true if NDEF writing is supported; false otherwise.
  bool isNdefWriteSupported() {
    return c.native_nfc_manager_is_ndef_write_supported();
  }

  /// Checks if the system NFC radio is currently enabled.
  ///
  /// Returns: true if NFC is supported and turned on; false if disabled or unsupported.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Unsupported - Always returns false
  /// - Windows: ❌ Unsupported - Always returns false
  /// - Linux: ❌ Unsupported - Always returns false
  /// - Android: ✅ Fully supported - Queries NfcAdapter.isEnabled()
  /// - iOS: ⚠️ Always matches IsSupported() - iOS has no user-facing NFC power toggle
  /// - OpenHarmony: ✅ Fully supported - Queries @ohos.nfc.controller isNfcOpen()
  bool isEnabled() {
    return c.native_nfc_manager_is_enabled();
  }

  /// Starts a foreground NFC NDEF tag discovery session.
  ///
  /// Discovered tags are delivered through NfcTagDiscoveredEvent. When the session ends (by explicit StopTagSession(), user cancellation, timeout, first-read invalidation, or error), NfcSessionStoppedEvent is emitted.
  ///
  /// - `alertMessage`: Prompt text displayed in the system NFC scanning sheet where supported (e.g. iOS). Ignored visually on platforms without a system modal scanning sheet.
  /// - `invalidateAfterFirstRead`: If true, automatically stops the session after the first discovered tag (and any write initiated during its discovery callback) finishes. If false, keeps scanning until StopTagSession() is called or the system stops the session.
  ///
  /// Returns: true if the scanning session started; false if NFC is unsupported, disabled, no foreground context is available, or a session is already active.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Unsupported - Always returns false
  /// - Windows: ❌ Unsupported - Always returns false
  /// - Linux: ❌ Unsupported - Always returns false
  /// - Android: ✅ Fully supported - Uses NfcAdapter.enableReaderMode() on the current Activity
  /// - iOS: ✅ Fully supported - Presents CoreNFC NFCNDEFReaderSession scanning sheet
  /// - OpenHarmony: ✅ Fully supported - Uses @ohos.nfc.tag foreground dispatch on the active UIAbility
  bool startTagSession(String alertMessage, bool invalidateAfterFirstRead) {
    final alertMessageNative = alertMessage.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_nfc_manager_start_tag_session(
      alertMessageNative,
      invalidateAfterFirstRead,
    );
    pkg_ffi.calloc.free(alertMessageNative);
    return result;
  }

  /// Updates the prompt message shown on an active NFC scanning session.
  ///
  /// - `alertMessage`: New prompt text to display while scanning.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Unsupported - Always ignored
  /// - Windows: ❌ Unsupported - Always ignored
  /// - Linux: ❌ Unsupported - Always ignored
  /// - Android: ⚠️ Recorded only - Android reader mode has no system scanning sheet
  /// - iOS: ✅ Fully supported - Updates NFCNDEFReaderSession.alertMessage live
  /// - OpenHarmony: ⚠️ Recorded only - Foreground dispatch has no system scanning sheet
  void setSessionAlertMessage(String alertMessage) {
    final alertMessageNative = alertMessage.toNativeUtf8().cast<ffi.Char>();
    c.native_nfc_manager_set_session_alert_message(alertMessageNative);
    pkg_ffi.calloc.free(alertMessageNative);
  }

  /// Stops the currently active NFC tag discovery session, if any.
  ///
  /// Safe to call when no session is active. Emits NfcSessionStoppedEvent with NfcSessionStopReason::Completed when an active session is stopped.
  void stopTagSession() {
    c.native_nfc_manager_stop_tag_session();
  }

  /// Checks if an NFC tag discovery session is currently active.
  ///
  /// Returns: true while a scanning session is running; false otherwise.
  bool isSessionActive() {
    return c.native_nfc_manager_is_session_active();
  }

  /// Registers [callback] for every `NfcEvent` this `NfcManager` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(NfcEvent) callback) {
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
                  : NfcEvent.fromNative(event.cast<c.native_nfc_event_t>().ref),
              callback,
            ),
          );
        });
    return c.native_nfc_manager_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_nfc_manager_remove_listener(listenerId);
}
