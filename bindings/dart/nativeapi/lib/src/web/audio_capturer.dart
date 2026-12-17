// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';

import 'image.dart';
import 'support.dart';
import 'unsupported.dart';

/// Events delivered on the host UI loop.
sealed class AudioCaptureEvent {
  /// Creates a [AudioCaptureEvent].
  const AudioCaptureEvent();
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
class RunningApplication {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  RunningApplication.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  RunningApplication.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Returns the process ID used to select this source.
  int get processId => unsupported();

  /// Returns the bundle ID or platform application identifier, empty if unknown.
  String? get identifier => unsupported();

  /// Returns the localized display name when available.
  String? get name => unsupported();

  /// Returns the application icon, or nullptr if unavailable.
  Image? get icon => unsupported();

  /// Returns false when this was not the foreground app or focus is unknown.
  bool get isFrontmost => unsupported();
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
class AudioCapturer {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  AudioCapturer.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  AudioCapturer.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Creates a new `AudioCapturer`; returns null if the native side failed.
  static AudioCapturer? create() => unsupported();

  /// Returns false if no output capture backend or UI dispatcher is available.
  static bool isSupported() => unsupported();

  /// Returns false when targeting a specific process is unavailable.
  static bool isApplicationCaptureSupported() => unsupported();

  /// Returns false when system output cannot exclude the current process.
  static bool isOwnAudioExclusionSupported() => unsupported();

  /// Lists regular macOS apps, visible Windows applications or Linux playback clients.
  ///
  /// Returns: Empty when enumeration is unavailable. Does not request screen permission.
  static List<RunningApplication> getRunningApplications() => unsupported();

  /// Starts asynchronous capture. Never falls back from an app to system audio.
  ///
  /// - `processId`: Zero for system output, otherwise the selected process ID.
  /// - `excludeOwnAudio`: Exclude this application from system output.
  ///
  /// Returns: false for unsupported options, invalid IDs, missing permission or reuse. An accepted start ends with one stopped event unless the object is destroyed.
  bool start(int processId, bool excludeOwnAudio) => unsupported();

  /// Suspends sample delivery. Returns false unless actively capturing.
  bool pause() => unsupported();

  /// Resumes delivery. Returns false unless paused.
  bool resume() => unsupported();

  /// Requests shutdown. Returns false before start or after a previous stop.
  bool stop() => unsupported();

  /// Returns false before start, during shutdown or after capture ends.
  bool get isActive => unsupported();

  /// Returns false unless sample delivery is paused.
  bool get isPaused => unsupported();

  /// Registers [callback] for every `AudioCaptureEvent` this `AudioCapturer` emits.
  ListenerId addListener(FutureOr<void> Function(AudioCaptureEvent) callback) =>
      unsupported();

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) => unsupported();
}
