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

/// Raw C enum conversion for [SpeechSynthesizerState].
extension SpeechSynthesizerStateNativeRaw on SpeechSynthesizerState {
  /// The corresponding raw C enum value.
  c.native_speech_synthesizer_state_t get raw =>
      c.native_speech_synthesizer_state_t.fromValue(value);
}

/// Parameters controlling a single text-to-speech utterance.
class SpeechSynthesisOptions {
  /// Creates a [SpeechSynthesisOptions] value.
  const SpeechSynthesisOptions({
    required this.language,
    required this.voiceId,
    required this.rate,
    required this.pitch,
    required this.volume,
  });

  /// Optional BCP-47 language tag (for example `"en-US"` or `"zh-CN"`). Empty uses the platform default language.
  final String? language;

  /// Optional platform voice identifier returned by SpeechVoice::GetId(). Empty lets the platform select a default voice matching language.
  final String? voiceId;

  /// Normalized speech rate multiplier in `[0.25, 4.0]` (`1.0` = normal speed). Out-of-range values are clamped; non-finite values default to `1.0`.
  final double rate;

  /// Pitch multiplier in `[0.5, 2.0]` (`1.0` = neutral pitch). Out-of-range values are clamped; non-finite values default to `1.0`.
  final double pitch;

  /// Output volume in `[0.0, 1.0]` (`1.0` = full volume). Out-of-range values are clamped; non-finite values default to `1.0`.
  final double volume;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpeechSynthesisOptions &&
          other.language == language &&
          other.voiceId == voiceId &&
          other.rate == rate &&
          other.pitch == pitch &&
          other.volume == volume);

  @override
  int get hashCode => Object.hash(language, voiceId, rate, pitch, volume);

  @override
  String toString() =>
      'SpeechSynthesisOptions(language: $language, voiceId: $voiceId, rate: $rate, pitch: $pitch, volume: $volume)';

  /// Reads a [SpeechSynthesisOptions] from its native C form.
  factory SpeechSynthesisOptions.fromNative(
    c.native_speech_synthesis_options_t raw,
  ) => SpeechSynthesisOptions(
    language: NativeFfi.fromCString(raw.language),
    voiceId: NativeFfi.fromCString(raw.voice_id),
    rate: raw.rate,
    pitch: raw.pitch,
    volume: raw.volume,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_speech_synthesis_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_speech_synthesis_options_t>();
    pointer.ref.language = language == null
        ? ffi.nullptr
        : language!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.voice_id = voiceId == null
        ? ffi.nullptr
        : voiceId!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.rate = rate;
    pointer.ref.pitch = pitch;
    pointer.ref.volume = volume;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_speech_synthesis_options_t> pointer,
  ) {
    if (pointer.ref.language != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.language);
    }
    if (pointer.ref.voice_id != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.voice_id);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class for all speech synthesizer events, delivered asynchronously.
sealed class SpeechSynthesizerEvent {
  /// Creates a [SpeechSynthesizerEvent].
  const SpeechSynthesizerEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static SpeechSynthesizerEvent? fromNative(
    c.native_speech_synthesizer_event_t raw,
  ) {
    if (raw.typeAsInt ==
        c
            .native_speech_synthesizer_event_type_t
            .NATIVE_SPEECH_SYNTHESIZER_EVENT_TYPE_STATE_CHANGED
            .value) {
      return SpeechSynthesizerStateChangedEvent(
        state: SpeechSynthesizerState.fromValue(
          raw.data.state_changed.stateAsInt,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_speech_synthesizer_event_type_t
            .NATIVE_SPEECH_SYNTHESIZER_EVENT_TYPE_COMPLETED
            .value) {
      return SpeechSynthesizerCompletedEvent();
    }
    if (raw.typeAsInt ==
        c
            .native_speech_synthesizer_event_type_t
            .NATIVE_SPEECH_SYNTHESIZER_EVENT_TYPE_CANCELLED
            .value) {
      return SpeechSynthesizerCancelledEvent();
    }
    if (raw.typeAsInt ==
        c
            .native_speech_synthesizer_event_type_t
            .NATIVE_SPEECH_SYNTHESIZER_EVENT_TYPE_FAILED
            .value) {
      return SpeechSynthesizerFailedEvent(
        message: NativeFfi.fromCString(raw.data.failed.message),
      );
    }
    return null;
  }
}

/// Emitted when a SpeechSynthesizer transitions between Idle, Speaking, and Paused.
final class SpeechSynthesizerStateChangedEvent extends SpeechSynthesizerEvent {
  /// Creates a [SpeechSynthesizerStateChangedEvent].
  const SpeechSynthesizerStateChangedEvent({required this.state});

  /// Gets the synthesizer state after the transition.
  final SpeechSynthesizerState state;
}

/// Emitted when the active utterance finishes speaking normally.
final class SpeechSynthesizerCompletedEvent extends SpeechSynthesizerEvent {
  /// Creates a [SpeechSynthesizerCompletedEvent].
  const SpeechSynthesizerCompletedEvent();
}

/// Emitted when the active utterance is cancelled via Stop() or superseded by Speak().
final class SpeechSynthesizerCancelledEvent extends SpeechSynthesizerEvent {
  /// Creates a [SpeechSynthesizerCancelledEvent].
  const SpeechSynthesizerCancelledEvent();
}

/// Emitted when speech synthesis fails asynchronously.
final class SpeechSynthesizerFailedEvent extends SpeechSynthesizerEvent {
  /// Creates a [SpeechSynthesizerFailedEvent].
  const SpeechSynthesizerFailedEvent({required this.message});

  /// Gets a human-readable diagnostic message.
  final String? message;
}

/// Immutable descriptor for an installed system text-to-speech voice.
class SpeechVoice extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  SpeechVoice.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_speech_voice_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  SpeechVoice.borrowed(super.nativeHandle) : super.borrowed();

  /// Gets the platform-specific unique voice identifier.
  String? get id {
    final resultPointer = c.native_speech_voice_get_id(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Gets the human-readable display name of the voice.
  String? get name {
    final resultPointer = c.native_speech_voice_get_name(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Gets the BCP-47 language tag spoken by the voice (e.g. `"en-US"`).
  String? get language {
    final resultPointer = c.native_speech_voice_get_language(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }
}

/// Optional cross-platform system text-to-speech synthesizer.
///
/// SpeechSynthesizer wraps native OS speech synthesis APIs without coupling to window or UI modules, so builds that exclude `speech_synthesizer` via `ModuleFilter.cmake` pay zero binary size:
/// - iOS / macOS: `AVSpeechSynthesizer` (`AVFoundation`).
/// - Android: `android.speech.tts.TextToSpeech`.
/// - OpenHarmony: `@ohos.ai.textToSpeech` via the N-API UI runtime bridge.
///
/// ```cpp
/// auto tts = std::make_shared<nativeapi::SpeechSynthesizer>();
/// if (nativeapi::SpeechSynthesizer::IsSupported()) {
///   nativeapi::SpeechSynthesisOptions options;
///   options.language = "en-US";
///   options.rate = 1.0;
///   tts->Speak("Hello from NativeAPI", options);
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - AVSpeechSynthesizer (AVFoundation)
/// - Windows: ❌ Not supported - IsSupported() returns false; methods are safe no-ops
/// - Linux: ❌ Not supported - IsSupported() returns false; methods are safe no-ops
/// - Android: ✅ Fully supported - android.speech.tts.TextToSpeech (Pause/Resume return false)
/// - iOS: ✅ Fully supported - AVSpeechSynthesizer (AVFoundation)
/// - OpenHarmony: ✅ Fully supported - @ohos.ai.textToSpeech when N-API UI host is initialized (Pause/Resume return false)
class SpeechSynthesizer extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  SpeechSynthesizer.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_speech_synthesizer_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  SpeechSynthesizer.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a new idle SpeechSynthesizer instance.
  ///
  /// Returns `null` if the native side failed.
  static SpeechSynthesizer? create() {
    final handle = c.native_speech_synthesizer_create();
    if (handle == 0) return null;
    return SpeechSynthesizer.fromHandle(handle);
  }

  /// Checks whether system text-to-speech is supported on this platform and runtime.
  ///
  /// Returns: true if a native speech synthesis backend is available; false otherwise.
  static bool isSupported() {
    return c.native_speech_synthesizer_is_supported();
  }

  /// Speaks UTF-8 text using the system synthesizer.
  ///
  /// Any currently active utterance on this instance is stopped before starting the new utterance.
  ///
  /// - `text`: Non-empty UTF-8 text to synthesize.
  /// - `options`: Optional language, voice, rate, pitch, and volume settings.
  ///
  /// Returns: true if synthesis was accepted and started (or queued while the platform engine initializes); false if unsupported, `text` is empty, or the native engine rejected the request.
  bool speak(String text, SpeechSynthesisOptions options) {
    final textNative = text.toNativeUtf8().cast<ffi.Char>();
    final optionsPointer = options.allocNative();
    final result = c.native_speech_synthesizer_speak(
      nativeHandle,
      textNative,
      optionsPointer.ref,
    );
    pkg_ffi.calloc.free(textNative);
    SpeechSynthesisOptions.freeNative(optionsPointer);
    return result;
  }

  /// Stops any active or paused utterance immediately.
  ///
  /// Returns: true if an utterance was stopped; false if unsupported or already idle.
  bool stop() {
    return c.native_speech_synthesizer_stop(nativeHandle);
  }

  /// Pauses the active utterance if supported by the platform backend.
  ///
  /// Returns: true if playback paused; false if unsupported or not currently speaking.
  bool pause() {
    return c.native_speech_synthesizer_pause(nativeHandle);
  }

  /// Resumes a paused utterance if supported by the platform backend.
  ///
  /// Returns: true if playback resumed; false if unsupported or not currently paused.
  bool resume() {
    return c.native_speech_synthesizer_resume(nativeHandle);
  }

  /// Returns true when GetState() == SpeechSynthesizerState::Speaking.
  bool get isSpeaking {
    return c.native_speech_synthesizer_is_speaking(nativeHandle);
  }

  /// Returns true when GetState() == SpeechSynthesizerState::Paused.
  bool get isPaused {
    return c.native_speech_synthesizer_is_paused(nativeHandle);
  }

  /// Gets the current synthesizer lifecycle state.
  SpeechSynthesizerState get state {
    final raw = c.native_speech_synthesizer_get_state(nativeHandle);
    return SpeechSynthesizerState.fromValue(raw.value);
  }

  /// Lists system voices currently available to this synthesizer.
  ///
  /// Returns: Installed voices, or an empty vector when unsupported or unavailable.
  List<SpeechVoice> get availableVoices {
    final list = c.native_speech_synthesizer_get_available_voices(nativeHandle);
    final items = <SpeechVoice>[];
    if (list.speech_voices != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final handle = list.speech_voices[i];
        if (handle != 0) items.add(SpeechVoice.fromHandle(handle));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_speech_voice_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_speech_voice_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Registers [callback] for every `SpeechSynthesizerEvent` this `SpeechSynthesizer` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(
    FutureOr<void> Function(SpeechSynthesizerEvent) callback,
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
                  : SpeechSynthesizerEvent.fromNative(
                      event.cast<c.native_speech_synthesizer_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_speech_synthesizer_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_speech_synthesizer_remove_listener(nativeHandle, listenerId);
}
