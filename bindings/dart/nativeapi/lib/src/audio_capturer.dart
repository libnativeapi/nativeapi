// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;
import 'dart:typed_data';

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'application.dart';

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// Configuration for an AudioCapturer stream.
///
/// Configures the target audio source (system output, a specific process ID, or all processes matching an application identifier), output PCM format (signed 16-bit little-endian interleaved PCM), and callback delivery thread.
class AudioCaptureOptions {
  /// Creates a [AudioCaptureOptions] value.
  const AudioCaptureOptions({
    required this.processId,
    required this.applicationIdentifier,
    required this.excludeOwnAudio,
    required this.sampleRate,
    required this.channelCount,
    required this.deliverOnAudioThread,
  });

  /// Target process ID, or 0 for system output (or application_identifier filtering). Cannot be combined with a non-empty `application_identifier`.
  final int processId;

  /// Target application identifier for multi-process application filtering, or empty to target `process_id` / system output:
  /// - macOS: application bundle identifier (e.g. `com.google.Chrome`), matching all running processes belonging to that bundle and its helper bundles.
  /// - Windows: executable filename (e.g. `chrome.exe`) or full executable path, resolved to the root process of the matching process tree.
  /// - Linux: PipeWire `application.name`, `node.name`, or process binary name (case-insensitive match against active PipeWire playback streams).
  final String? applicationIdentifier;

  /// Exclude this application from system output capture.
  final bool excludeOwnAudio;

  /// Output sample rate in Hz (e.g. 16000, 24000, 44100, 48000). Valid range: \[8000, 192000\].
  final int sampleRate;

  /// Output channel count: 1 (mono) or 2 (stereo).
  final int channelCount;

  /// When true, deliver raw PCM callbacks directly on the capture/audio thread without marshaling to the UI main thread. When false, deliver on the host UI thread.
  final bool deliverOnAudioThread;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AudioCaptureOptions &&
          other.processId == processId &&
          other.applicationIdentifier == applicationIdentifier &&
          other.excludeOwnAudio == excludeOwnAudio &&
          other.sampleRate == sampleRate &&
          other.channelCount == channelCount &&
          other.deliverOnAudioThread == deliverOnAudioThread);

  @override
  int get hashCode => Object.hash(
    processId,
    applicationIdentifier,
    excludeOwnAudio,
    sampleRate,
    channelCount,
    deliverOnAudioThread,
  );

  @override
  String toString() =>
      'AudioCaptureOptions(processId: $processId, applicationIdentifier: $applicationIdentifier, excludeOwnAudio: $excludeOwnAudio, sampleRate: $sampleRate, channelCount: $channelCount, deliverOnAudioThread: $deliverOnAudioThread)';

  /// Reads a [AudioCaptureOptions] from its native C form.
  factory AudioCaptureOptions.fromNative(
    c.native_audio_capture_options_t raw,
  ) => AudioCaptureOptions(
    processId: raw.process_id,
    applicationIdentifier: NativeFfi.fromCString(raw.application_identifier),
    excludeOwnAudio: raw.exclude_own_audio,
    sampleRate: raw.sample_rate,
    channelCount: raw.channel_count,
    deliverOnAudioThread: raw.deliver_on_audio_thread,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_audio_capture_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_audio_capture_options_t>();
    pointer.ref.process_id = processId;
    pointer.ref.application_identifier = applicationIdentifier == null
        ? ffi.nullptr
        : applicationIdentifier!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.exclude_own_audio = excludeOwnAudio;
    pointer.ref.sample_rate = sampleRate;
    pointer.ref.channel_count = channelCount;
    pointer.ref.deliver_on_audio_thread = deliverOnAudioThread;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_audio_capture_options_t> pointer,
  ) {
    if (pointer.ref.application_identifier != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.application_identifier);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Events delivered on the host UI loop.
sealed class AudioCaptureEvent {
  /// Creates a [AudioCaptureEvent].
  const AudioCaptureEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static AudioCaptureEvent? fromNative(c.native_audio_capture_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_audio_capture_event_type_t
            .NATIVE_AUDIO_CAPTURE_EVENT_TYPE_SAMPLES
            .value) {
      return AudioCaptureSamplesEvent(
        pcmBase64: NativeFfi.fromCString(raw.data.samples.pcm_base64),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_audio_capture_event_type_t
            .NATIVE_AUDIO_CAPTURE_EVENT_TYPE_STOPPED
            .value) {
      return AudioCaptureStoppedEvent(
        message: NativeFfi.fromCString(raw.data.stopped.message),
      );
    }
    return null;
  }
}

/// A chunk of signed 16-bit little-endian interleaved PCM (48 kHz stereo by default).
final class AudioCaptureSamplesEvent extends AudioCaptureEvent {
  /// Creates a [AudioCaptureSamplesEvent].
  const AudioCaptureSamplesEvent({required this.pcmBase64});

  /// Returns the PCM bytes as Base64 without a data URI prefix.
  final String? pcmBase64;
}

/// The stream ended, including source loss and permission errors.
final class AudioCaptureStoppedEvent extends AudioCaptureEvent {
  /// Creates a [AudioCaptureStoppedEvent].
  const AudioCaptureStoppedEvent({required this.message});

  /// Returns an error description, empty for an explicit stop.
  final String? message;
}

/// Streams system output or one application's audio. No microphone or video data is requested. Keep the capturer alive until the stopped event. Use a new instance for each stream. Pausing discards incoming samples.
///
/// When a raw PCM callback is installed via SetPcmCallback(), incoming audio frames are delivered directly as raw Int16LE PCM byte buffers without Base64 encoding (either on the audio thread when `AudioCaptureOptions::deliver_on_audio_thread` is true, or on the UI thread otherwise), and Base64 AudioCaptureSamplesEvent emission is skipped. AudioCaptureStoppedEvent continues to be delivered when the stream ends.
///
/// ```cpp
/// auto audio = std::make_shared<AudioCapturer>();
/// audio->SetPcmCallback([](std::vector<uint8_t> pcm) {
///   // Raw 16 kHz mono Int16LE PCM bytes on the audio thread.
/// });
/// AudioCaptureOptions options;
/// options.application_identifier = "com.google.Chrome";
/// options.sample_rate = 16000;
/// options.channel_count = 1;
/// options.deliver_on_audio_thread = true;
/// bool started = audio->StartWithOptions(options);
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ ScreenCaptureKit on macOS 13+, subject to screen recording permission; supports configurable sample rate/channels, raw PCM callbacks, and multi-process Bundle ID filtering (including Chromium/Electron helper processes).
/// - Windows: ⚠️ WASAPI default output with configurable sample rate/channels and raw PCM callbacks. Process trees, application-identifier filtering, and self exclusion require build 20348+.
/// - Linux: ⚠️ PipeWire output monitor or selected playback stream (by PID or application identifier) with configurable sample rate/channels and raw PCM callbacks. System-wide self exclusion is unavailable. Requires pw-cat, pw-dump and libjson-c.so.5.
/// - Android: ❌ Unsupported.
/// - iOS: ❌ Unsupported.
/// - OpenHarmony: ❌ Unsupported.
class AudioCapturer extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  AudioCapturer.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_audio_capturer_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  AudioCapturer.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a new `AudioCapturer`; returns null if the native side failed.
  static AudioCapturer? create() {
    final handle = c.native_audio_capturer_create();
    if (handle == 0) return null;
    return AudioCapturer.fromHandle(handle);
  }

  /// Returns false if no output capture backend or UI dispatcher is available.
  static bool isSupported() {
    return c.native_audio_capturer_is_supported();
  }

  /// Returns false when targeting a specific process or application is unavailable.
  static bool isApplicationCaptureSupported() {
    return c.native_audio_capturer_is_application_capture_supported();
  }

  /// Returns false when system output cannot exclude the current process.
  static bool isOwnAudioExclusionSupported() {
    return c.native_audio_capturer_is_own_audio_exclusion_supported();
  }

  /// Lists regular macOS apps, visible Windows applications or Linux playback clients.
  ///
  /// Returns: Empty when enumeration is unavailable. Does not request screen permission.
  static List<RunningApplication> getRunningApplications() {
    final list = c.native_audio_capturer_get_running_applications();
    final items = <RunningApplication>[];
    if (list.running_applications != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final handle = list.running_applications[i];
        if (handle != 0) items.add(RunningApplication.fromHandle(handle));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_running_application_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_running_application_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Installs a raw PCM byte-stream callback for incoming audio chunks.
  ///
  /// Each invocation receives signed 16-bit little-endian interleaved PCM bytes matching the configured sample rate and channel count, bypassing Base64 encoding and AudioCaptureSamplesEvent emission.
  ///
  /// - `callback`: Receiver invoked with raw PCM bytes (empty clears the callback).
  ///
  /// Returns: false if capture has already started; true otherwise.
  bool setPcmCallback(void Function(Uint8List) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            c.native_bytes_view_t,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          c.native_bytes_view_t arg0,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(NativeFfi.readBytesView(arg0));
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    return c.native_audio_capturer_set_pcm_callback(
      nativeHandle,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Clears any installed raw PCM byte-stream callback.
  ///
  /// Returns: false if capture has already started; true otherwise.
  bool clearPcmCallback() {
    return c.native_audio_capturer_clear_pcm_callback(nativeHandle);
  }

  /// Starts asynchronous 48 kHz stereo capture. Never falls back from an app to system audio.
  ///
  /// - `processId`: Zero for system output, otherwise the selected process ID.
  /// - `excludeOwnAudio`: Exclude this application from system output.
  ///
  /// Returns: false for unsupported options, invalid IDs, missing permission or reuse. An accepted start ends with one stopped event unless the object is destroyed.
  bool start(int processId, bool excludeOwnAudio) {
    return c.native_audio_capturer_start(
      nativeHandle,
      processId,
      excludeOwnAudio,
    );
  }

  /// Starts asynchronous capture with explicit format, target, and threading options.
  ///
  /// Never falls back from an application target to system audio.
  ///
  /// - `options`: Stream target (`process_id` or `application_identifier`), PCM sample rate and channel count, self exclusion, and callback thread.
  ///
  /// Returns: false for invalid options (sample rate outside \[8000, 192000\], channel count other than 1 or 2, both process_id and application_identifier set, or embedded NUL in application_identifier), unsupported capabilities, missing permission, or reuse.
  bool startWithOptions(AudioCaptureOptions options) {
    final optionsPointer = options.allocNative();
    final result = c.native_audio_capturer_start_with_options(
      nativeHandle,
      optionsPointer.ref,
    );
    AudioCaptureOptions.freeNative(optionsPointer);
    return result;
  }

  /// Suspends sample delivery. Returns false unless actively capturing.
  bool pause() {
    return c.native_audio_capturer_pause(nativeHandle);
  }

  /// Resumes delivery. Returns false unless paused.
  bool resume() {
    return c.native_audio_capturer_resume(nativeHandle);
  }

  /// Requests shutdown. Returns false before start or after a previous stop.
  bool stop() {
    return c.native_audio_capturer_stop(nativeHandle);
  }

  /// Returns false before start, during shutdown or after capture ends.
  bool get isActive {
    return c.native_audio_capturer_is_active(nativeHandle);
  }

  /// Returns false unless sample delivery is paused.
  bool get isPaused {
    return c.native_audio_capturer_is_paused(nativeHandle);
  }

  /// Returns the configured output sample rate in Hz (default 48000).
  int get sampleRate {
    return c.native_audio_capturer_get_sample_rate(nativeHandle);
  }

  /// Returns the configured output channel count (1 = mono, 2 = stereo, default 2).
  int get channelCount {
    return c.native_audio_capturer_get_channel_count(nativeHandle);
  }

  /// Registers [callback] for every `AudioCaptureEvent` this `AudioCapturer` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(AudioCaptureEvent) callback) {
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
                  : AudioCaptureEvent.fromNative(
                      event.cast<c.native_audio_capture_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_audio_capturer_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_audio_capturer_remove_listener(nativeHandle, listenerId);
}
