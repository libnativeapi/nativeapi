// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'image.dart';

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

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

/// A chunk of 48 kHz signed 16-bit little-endian interleaved stereo PCM.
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

/// Immutable process snapshot from AudioCapturer::GetRunningApplications(). Refresh before starting capture. Identifiers can repeat across processes and process IDs can be reused after exit.
class RunningApplication extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  RunningApplication.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_running_application_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  RunningApplication.borrowed(super.nativeHandle) : super.borrowed();

  /// Returns the process ID used to select this source.
  int get processId {
    return c.native_running_application_get_process_id(nativeHandle);
  }

  /// Returns the bundle ID or platform application identifier, empty if unknown.
  String? get identifier {
    final resultPointer = c.native_running_application_get_identifier(
      nativeHandle,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the localized display name when available.
  String? get name {
    final resultPointer = c.native_running_application_get_name(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the application icon, or nullptr if unavailable.
  Image? get icon {
    final handle = c.native_running_application_get_icon(nativeHandle);
    if (handle == 0) return null;
    return Image.fromHandle(handle);
  }

  /// Returns false when this was not the foreground app or focus is unknown.
  bool get isFrontmost {
    return c.native_running_application_is_frontmost(nativeHandle);
  }
}

/// Streams system output or one application to the UI thread. No microphone or video data is requested. Keep the capturer alive until the stopped event. Use a new instance for each stream. Pausing discards incoming samples.
///
/// ```cpp
/// auto audio = std::make_shared<AudioCapturer>();
/// audio->AddListener<AudioCaptureSamplesEvent>([](const auto& e) {
///   auto pcm = e.GetPcmBase64();
/// });
/// bool started = audio->Start(0, false);
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ ScreenCaptureKit on macOS 13+, subject to screen recording permission.
/// - Windows: ⚠️ WASAPI default output. Process trees and self exclusion require build 20348+.
/// - Linux: ⚠️ PipeWire output monitor or a selected playback stream. System-wide self exclusion is unavailable. Requires pw-cat, pw-dump and libjson-c.so.5.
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

  /// Returns false when targeting a specific process is unavailable.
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

  /// Starts asynchronous capture. Never falls back from an app to system audio.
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
