// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';

import 'capture_source.dart';
import 'screen_capturer.dart';
import 'support.dart';
import 'unsupported.dart';

/// State of one recording attempt; terminal recorders cannot restart.
enum ScreenRecordingState {
  /// No request has been accepted.
  idle(0),

  /// Starting capture and the encoder.
  starting(1),

  /// At least one frame has been accepted by the encoder.
  recording(2),

  /// Finalizing output or discarding a cancelled recording.
  stopping(3),

  /// The finished file has been published.
  completed(4),

  /// Cancellation and cleanup completed.
  cancelled(5),

  /// Capture, encoding, publication or cleanup failed.
  failed(6);

  /// Creates a [ScreenRecordingState] with its native integer [value].
  const ScreenRecordingState(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ScreenRecordingState] matching [value], falling back to [ScreenRecordingState.idle].
  static ScreenRecordingState fromValue(int value) => switch (value) {
    0 => ScreenRecordingState.idle,
    1 => ScreenRecordingState.starting,
    2 => ScreenRecordingState.recording,
    3 => ScreenRecordingState.stopping,
    4 => ScreenRecordingState.completed,
    5 => ScreenRecordingState.cancelled,
    6 => ScreenRecordingState.failed,
    _ => ScreenRecordingState.idle,
  };
}

/// Configuration for silent SDR H.264 video in an MP4 file.
class ScreenRecordingOptions {
  /// Creates a [ScreenRecordingOptions] value.
  const ScreenRecordingOptions({
    required this.capture,
    required this.frameRate,
    required this.videoBitrate,
  });

  /// Cursor and source-local physical-pixel crop configuration.
  final ScreenCaptureOptions capture;

  /// Finite maximum sampling rate in frames per second, in \[0.1, 240\].
  final double frameRate;

  /// Target bits per second, at most UINT32_MAX; zero selects an encoder default.
  final int videoBitrate;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScreenRecordingOptions &&
          other.capture == capture &&
          other.frameRate == frameRate &&
          other.videoBitrate == videoBitrate);

  @override
  int get hashCode => Object.hash(capture, frameRate, videoBitrate);

  @override
  String toString() =>
      'ScreenRecordingOptions(capture: $capture, frameRate: $frameRate, videoBitrate: $videoBitrate)';
}

/// Base of recording notifications, emitted by the individual recorder.
sealed class ScreenRecordingEvent {
  /// Creates a [ScreenRecordingEvent].
  const ScreenRecordingEvent();
}

/// The first video frame has been accepted.
final class ScreenRecordingStartedEvent extends ScreenRecordingEvent {
  /// Creates a [ScreenRecordingStartedEvent].
  const ScreenRecordingStartedEvent();
}

/// Encoding, file closing and non-overwriting publication succeeded.
final class ScreenRecordingCompletedEvent extends ScreenRecordingEvent {
  /// Creates a [ScreenRecordingCompletedEvent].
  const ScreenRecordingCompletedEvent({
    required this.filePath,
    required this.duration,
  });

  /// Gets the finalized absolute file path.
  final String? filePath;

  /// Gets the media duration in seconds, excluding authorization time.
  final double duration;
}

/// The recording was discarded and temporary output cleaned up.
final class ScreenRecordingCancelledEvent extends ScreenRecordingEvent {
  /// Creates a [ScreenRecordingCancelledEvent].
  const ScreenRecordingCancelledEvent();
}

/// A recording failed; diagnostics are not stable machine-readable codes.
final class ScreenRecordingFailedEvent extends ScreenRecordingEvent {
  /// Creates a [ScreenRecordingFailedEvent].
  const ScreenRecordingFailedEvent({required this.message});

  /// Gets a human-readable diagnostic, including cleanup failure when relevant.
  final String? message;
}

/// Records one source as silent SDR H.264/MP4 using a native capture backend.
///
/// Calls use the host UI thread. Start/Stop/Cancel report acceptance, not completion. Keep the recorder alive until a terminal event. Destruction discards unfinished output and suppresses further events; it never implicitly saves. No listener is required for recording to progress. Output dimensions are fixed by the first frame; resized content is fitted with black bars. Requested crops must remain in bounds.
///
/// ```cpp
/// auto recorder = std::make_shared<ScreenRecorder>();
/// auto source = CaptureSource::FromDisplay(DisplayManager::GetInstance().GetPrimary());
/// bool accepted = recorder->Start(source, "/tmp/recording.mp4", {});
/// // Retain recorder; after StartedEvent call Stop and await a terminal event.
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ⚠️ macOS 14+ ScreenCaptureKit and AVAssetWriter; permission required
/// - Windows: ⚠️ Windows 10 2004+ Graphics Capture and Media Foundation H.264 encoder
/// - Linux: ❌ Not implemented - Start returns false
/// - Android: ❌ Not implemented - Start returns false
/// - iOS: ❌ Not implemented - Start returns false
/// - OpenHarmony: ❌ Not implemented - Start returns false
class ScreenRecorder {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  ScreenRecorder.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  ScreenRecorder.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Creates a new `ScreenRecorder`; returns null if the native side failed.
  static ScreenRecorder? create() => unsupported();

  /// Checks for capture and H.264/MP4 encoding support, without prompting.
  static bool isSupported() => unsupported();

  /// Starts one recording asynchronously from Idle.
  ///
  /// - `source`: Target retained until termination.
  /// - `filePath`: Absolute UTF-8 local .mp4 path; existing entries are never replaced.
  /// - `options`: Sampling, bitrate, crop and cursor configuration.
  ///
  /// Returns: false on synchronous rejection; state remains Idle and no event is emitted. true means Starting; later failures are reported by ScreenRecordingFailedEvent.
  bool start(
    CaptureSource? source,
    String filePath,
    ScreenRecordingOptions options,
  ) => unsupported();

  /// Stops a Recording session and asynchronously publishes the finished file.
  ///
  /// Returns: false outside Recording. Await CompletedEvent or FailedEvent after true.
  bool stop() => unsupported();

  /// Discards a Starting or Recording session asynchronously.
  ///
  /// Returns: false in other states, including Stopping. Await CancelledEvent or FailedEvent.
  bool cancel() => unsupported();

  /// Gets the current recording state.
  ScreenRecordingState get state => unsupported();

  /// Checks for Starting, Recording or Stopping.
  bool get isActive => unsupported();

  /// Gets media duration in seconds; zero before the first frame. On failure/cancellation this is diagnostic, not a promise of a saved file.
  double get duration => unsupported();

  /// Gets the requested absolute path, empty before acceptance. Only Completed guarantees that a finalized file was published there.
  String? get filePath => unsupported();

  /// Registers [callback] for every `ScreenRecordingEvent` this `ScreenRecorder` emits.
  ListenerId addListener(
    FutureOr<void> Function(ScreenRecordingEvent) callback,
  ) => unsupported();

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) => unsupported();
}
