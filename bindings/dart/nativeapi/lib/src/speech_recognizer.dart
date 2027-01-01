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

/// Raw C enum conversion for [SpeechAuthorizationStatus].
extension SpeechAuthorizationStatusNativeRaw on SpeechAuthorizationStatus {
  /// The corresponding raw C enum value.
  c.native_speech_authorization_status_t get raw =>
      c.native_speech_authorization_status_t.fromValue(value);
}

/// Raw C enum conversion for [SpeechRecognizerErrorCode].
extension SpeechRecognizerErrorCodeNativeRaw on SpeechRecognizerErrorCode {
  /// The corresponding raw C enum value.
  c.native_speech_recognizer_error_code_t get raw =>
      c.native_speech_recognizer_error_code_t.fromValue(value);
}

/// Result payload delivered by SpeechRecognizer::RequestAuthorization().
class SpeechAuthorizationResult {
  /// Creates a [SpeechAuthorizationResult] value.
  const SpeechAuthorizationResult({required this.status});

  /// Combined microphone and speech recognition authorization status.
  final SpeechAuthorizationStatus status;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpeechAuthorizationResult && other.status == status);

  @override
  int get hashCode => status.hashCode;

  @override
  String toString() => 'SpeechAuthorizationResult(status: $status)';

  /// Reads a [SpeechAuthorizationResult] from its native C form.
  factory SpeechAuthorizationResult.fromNative(
    c.native_speech_authorization_result_t raw,
  ) => SpeechAuthorizationResult(
    status: SpeechAuthorizationStatus.fromValue(raw.statusAsInt),
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_speech_authorization_result_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_speech_authorization_result_t>();
    pointer.ref.statusAsInt = status.value;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_speech_authorization_result_t> pointer,
  ) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Configuration for a streaming speech recognition session.
class SpeechRecognitionOptions {
  /// Creates a [SpeechRecognitionOptions] value.
  const SpeechRecognitionOptions({
    required this.language,
    required this.reportPartialResults,
    required this.enableAudioLevel,
  });

  /// Optional BCP-47 language tag (for example `"en-US"` or `"zh-CN"`). Empty uses the platform default locale.
  final String? language;

  /// Whether intermediate partial transcripts should be emitted while speaking.
  final bool reportPartialResults;

  /// Whether normalized `[0.0, 1.0]` RMS audio level events should be emitted.
  final bool enableAudioLevel;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpeechRecognitionOptions &&
          other.language == language &&
          other.reportPartialResults == reportPartialResults &&
          other.enableAudioLevel == enableAudioLevel);

  @override
  int get hashCode =>
      Object.hash(language, reportPartialResults, enableAudioLevel);

  @override
  String toString() =>
      'SpeechRecognitionOptions(language: $language, reportPartialResults: $reportPartialResults, enableAudioLevel: $enableAudioLevel)';

  /// Reads a [SpeechRecognitionOptions] from its native C form.
  factory SpeechRecognitionOptions.fromNative(
    c.native_speech_recognition_options_t raw,
  ) => SpeechRecognitionOptions(
    language: NativeFfi.fromCString(raw.language),
    reportPartialResults: raw.report_partial_results,
    enableAudioLevel: raw.enable_audio_level,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_speech_recognition_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_speech_recognition_options_t>();
    pointer.ref.language = language == null
        ? ffi.nullptr
        : language!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.report_partial_results = reportPartialResults;
    pointer.ref.enable_audio_level = enableAudioLevel;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_speech_recognition_options_t> pointer,
  ) {
    if (pointer.ref.language != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.language);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class for all speech recognizer events, delivered asynchronously.
sealed class SpeechRecognizerEvent {
  /// Creates a [SpeechRecognizerEvent].
  const SpeechRecognizerEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static SpeechRecognizerEvent? fromNative(
    c.native_speech_recognizer_event_t raw,
  ) {
    if (raw.typeAsInt ==
        c
            .native_speech_recognizer_event_type_t
            .NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_PARTIAL
            .value) {
      return SpeechRecognitionPartialEvent(
        transcript: NativeFfi.fromCString(
          raw.data.speech_recognition_partial.transcript,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_speech_recognizer_event_type_t
            .NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_FINAL
            .value) {
      return SpeechRecognitionFinalEvent(
        transcript: NativeFfi.fromCString(
          raw.data.speech_recognition_final.transcript,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_speech_recognizer_event_type_t
            .NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_AUDIO_LEVEL
            .value) {
      return SpeechRecognitionAudioLevelEvent(
        level: raw.data.speech_recognition_audio_level.level,
      );
    }
    if (raw.typeAsInt ==
        c
            .native_speech_recognizer_event_type_t
            .NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_INTERRUPTED
            .value) {
      return SpeechRecognitionInterruptedEvent(
        partialTranscript: NativeFfi.fromCString(
          raw.data.speech_recognition_interrupted.partial_transcript,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_speech_recognizer_event_type_t
            .NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_FAILED
            .value) {
      return SpeechRecognitionFailedEvent(
        errorCode: SpeechRecognizerErrorCode.fromValue(
          raw.data.speech_recognition_failed.error_codeAsInt,
        ),
        errorMessage: NativeFfi.fromCString(
          raw.data.speech_recognition_failed.error_message,
        ),
        partialTranscript: NativeFfi.fromCString(
          raw.data.speech_recognition_failed.partial_transcript,
        ),
      );
    }
    return null;
  }
}

/// Emitted with intermediate partial recognition text while listening.
final class SpeechRecognitionPartialEvent extends SpeechRecognizerEvent {
  /// Creates a [SpeechRecognitionPartialEvent].
  const SpeechRecognitionPartialEvent({required this.transcript});

  /// Gets the partial UTF-8 transcript.
  final String? transcript;
}

/// Emitted when recognition produces a finalized transcript and stops listening.
final class SpeechRecognitionFinalEvent extends SpeechRecognizerEvent {
  /// Creates a [SpeechRecognitionFinalEvent].
  const SpeechRecognitionFinalEvent({required this.transcript});

  /// Gets the finalized UTF-8 transcript.
  final String? transcript;
}

/// Emitted periodically with a normalized `[0.0, 1.0]` microphone RMS level.
final class SpeechRecognitionAudioLevelEvent extends SpeechRecognizerEvent {
  /// Creates a [SpeechRecognitionAudioLevelEvent].
  const SpeechRecognitionAudioLevelEvent({required this.level});

  /// Gets the normalized audio level in `[0.0, 1.0]`.
  final double level;
}

/// Emitted when an OS audio interruption or route reset terminates recognition.
final class SpeechRecognitionInterruptedEvent extends SpeechRecognizerEvent {
  /// Creates a [SpeechRecognitionInterruptedEvent].
  const SpeechRecognitionInterruptedEvent({required this.partialTranscript});

  /// Gets the partial transcript captured prior to the interruption.
  final String? partialTranscript;
}

/// Emitted when recognition fails asynchronously.
final class SpeechRecognitionFailedEvent extends SpeechRecognizerEvent {
  /// Creates a [SpeechRecognitionFailedEvent].
  const SpeechRecognitionFailedEvent({
    required this.errorCode,
    required this.errorMessage,
    required this.partialTranscript,
  });

  /// Gets the categorized failure code.
  final SpeechRecognizerErrorCode errorCode;

  /// Gets the human-readable diagnostic message.
  final String? errorMessage;

  /// Gets the partial transcript captured before failure, if any.
  final String? partialTranscript;
}

/// Optional cross-platform streaming speech recognizer with authorization checks, partial/final transcript callbacks, and normalized RMS metering.
///
/// SpeechRecognizer wraps native mobile speech recognition services without coupling to window or UI modules, so builds excluding `speech_recognizer` via `ModuleFilter.cmake` pay zero binary size or framework dependencies:
/// - iOS: `SFSpeechRecognizer` (`Speech.framework`, weak-linked) + `AVAudioEngine` input tap for normalized RMS audio levels and `AVAudioSession` interruption handling. Requires `NSSpeechRecognitionUsageDescription` and `NSMicrophoneUsageDescription` in `Info.plist`.
/// - Android: `android.speech.SpeechRecognizer` (`RecognizerIntent`) with `android.permission.RECORD_AUDIO`.
/// - OpenHarmony: `@hms.ai.speechRecognizer` via the N-API UI runtime bridge with `ohos.permission.MICROPHONE`.
///
/// ```cpp
/// auto recognizer = std::make_shared<nativeapi::SpeechRecognizer>();
/// recognizer->AddListener<nativeapi::SpeechRecognitionPartialEvent>(
///     [](const nativeapi::SpeechRecognitionPartialEvent& event) {
///       auto text = event.GetTranscript();
///       (void)text;
///     });
/// recognizer->RequestAuthorization([recognizer](const nativeapi::SpeechAuthorizationResult& result) {
///   if (result.status == nativeapi::SpeechAuthorizationStatus::Authorized) {
///     nativeapi::SpeechRecognitionOptions options;
///     options.language = "en-US";
///     recognizer->Start(options);
///   }
/// });
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ❌ Not supported - IsSupported() returns false; GetAuthorizationStatus() returns Unavailable
/// - Windows: ❌ Not supported - IsSupported() returns false; GetAuthorizationStatus() returns Unavailable
/// - Linux: ❌ Not supported - IsSupported() returns false; GetAuthorizationStatus() returns Unavailable
/// - Android: ✅ Fully supported - android.speech.SpeechRecognizer (requires android.permission.RECORD_AUDIO)
/// - iOS: ✅ Fully supported - SFSpeechRecognizer + AVAudioEngine (weak-linked Speech.framework)
/// - OpenHarmony: ✅ Fully supported - @hms.ai.speechRecognizer when N-API UI host is initialized
class SpeechRecognizer extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  SpeechRecognizer.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_speech_recognizer_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  SpeechRecognizer.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a new idle SpeechRecognizer instance.
  ///
  /// Returns `null` if the native side failed.
  static SpeechRecognizer? create() {
    final handle = c.native_speech_recognizer_create();
    if (handle == 0) return null;
    return SpeechRecognizer.fromHandle(handle);
  }

  /// Checks whether streaming speech recognition is supported on this platform and runtime.
  ///
  /// Returns: true if a native speech recognition backend is available; false otherwise.
  static bool isSupported() {
    return c.native_speech_recognizer_is_supported();
  }

  /// Queries the current combined microphone and speech authorization status without prompting.
  ///
  /// Returns: Current authorization status, or Unavailable on unsupported platforms.
  SpeechAuthorizationStatus get authorizationStatus {
    final raw = c.native_speech_recognizer_get_authorization_status(
      nativeHandle,
    );
    return SpeechAuthorizationStatus.fromValue(raw.value);
  }

  /// Requests speech recognition and microphone permissions asynchronously.
  ///
  /// On platforms without native support, `callback` is invoked asynchronously with `result.status == SpeechAuthorizationStatus::Unavailable`.
  ///
  /// - `callback`: Invoked once with the resulting authorization result.
  void requestAuthorization(void Function(SpeechAuthorizationResult) callback) {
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
              SpeechAuthorizationResult.fromNative(
                arg0.cast<c.native_speech_authorization_result_t>().ref,
              ),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_speech_recognizer_request_authorization(
      nativeHandle,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Starts a streaming speech recognition session.
  ///
  /// Any active session on this instance is cancelled before starting the new session. If authorization is missing or startup fails, returns false and may emit SpeechRecognitionFailedEvent with details.
  ///
  /// - `options`: Language locale, partial-result flag, and RMS level metering flag.
  ///
  /// Returns: true if recognition started; false otherwise.
  bool start(SpeechRecognitionOptions options) {
    final optionsPointer = options.allocNative();
    final result = c.native_speech_recognizer_start(
      nativeHandle,
      optionsPointer.ref,
    );
    SpeechRecognitionOptions.freeNative(optionsPointer);
    return result;
  }

  /// Stops audio capture and requests a final transcript for the active session.
  void stop() {
    c.native_speech_recognizer_stop(nativeHandle);
  }

  /// Immediately aborts the active recognition session without finalizing.
  void cancel() {
    c.native_speech_recognizer_cancel(nativeHandle);
  }

  /// Returns true while a recognition session is actively listening.
  bool get isListening {
    return c.native_speech_recognizer_is_listening(nativeHandle);
  }

  /// Gets the latest partial or final UTF-8 transcript from the current/last session.
  String? get transcript {
    final resultPointer = c.native_speech_recognizer_get_transcript(
      nativeHandle,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Gets the latest normalized RMS audio level in `[0.0, 1.0]`.
  double get audioLevel {
    return c.native_speech_recognizer_get_audio_level(nativeHandle);
  }

  /// Registers [callback] for every `SpeechRecognizerEvent` this `SpeechRecognizer` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(
    FutureOr<void> Function(SpeechRecognizerEvent) callback,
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
                  : SpeechRecognizerEvent.fromNative(
                      event.cast<c.native_speech_recognizer_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_speech_recognizer_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_speech_recognizer_remove_listener(nativeHandle, listenerId);
}
