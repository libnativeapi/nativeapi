// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'capture_source.dart';
import 'screen_capturer.dart';

import 'support.dart';

import 'callbacks.dart';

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

  /// The corresponding raw C enum value.
  c.native_screen_recording_state_t get raw =>
      c.native_screen_recording_state_t.fromValue(value);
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

  /// Reads a [ScreenRecordingOptions] from its native C form.
  factory ScreenRecordingOptions.fromNative(
    c.native_screen_recording_options_t raw,
  ) => ScreenRecordingOptions(
    capture: ScreenCaptureOptions.fromNative(raw.capture),
    frameRate: raw.frame_rate,
    videoBitrate: raw.video_bitrate,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_screen_recording_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_screen_recording_options_t>();
    final capturePointer = capture.allocNative();
    pointer.ref.capture = capturePointer.ref;
    pkg_ffi.calloc.free(capturePointer);
    pointer.ref.frame_rate = frameRate;
    pointer.ref.video_bitrate = videoBitrate;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_screen_recording_options_t> pointer,
  ) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base of recording notifications, emitted by the individual recorder.
sealed class ScreenRecordingEvent {
  /// Creates a [ScreenRecordingEvent].
  const ScreenRecordingEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static ScreenRecordingEvent? fromNative(
    c.native_screen_recording_event_t raw,
  ) {
    if (raw.typeAsInt ==
        c
            .native_screen_recording_event_type_t
            .NATIVE_SCREEN_RECORDING_EVENT_TYPE_STARTED
            .value) {
      return ScreenRecordingStartedEvent();
    }
    if (raw.typeAsInt ==
        c
            .native_screen_recording_event_type_t
            .NATIVE_SCREEN_RECORDING_EVENT_TYPE_COMPLETED
            .value) {
      return ScreenRecordingCompletedEvent(
        filePath: raw.data.completed.file_path == ffi.nullptr
            ? null
            : raw.data.completed.file_path.cast<pkg_ffi.Utf8>().toDartString(),
        duration: raw.data.completed.duration,
      );
    }
    if (raw.typeAsInt ==
        c
            .native_screen_recording_event_type_t
            .NATIVE_SCREEN_RECORDING_EVENT_TYPE_CANCELLED
            .value) {
      return ScreenRecordingCancelledEvent();
    }
    if (raw.typeAsInt ==
        c
            .native_screen_recording_event_type_t
            .NATIVE_SCREEN_RECORDING_EVENT_TYPE_FAILED
            .value) {
      return ScreenRecordingFailedEvent(
        message: raw.data.failed.message == ffi.nullptr
            ? null
            : raw.data.failed.message.cast<pkg_ffi.Utf8>().toDartString(),
      );
    }
    return null;
  }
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
class ScreenRecorder implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  ScreenRecorder.fromHandle(this.nativeHandle) : _owned = true {
    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {
      _finalizer.attach(
        this,
        ffi.Pointer<ffi.Void>.fromAddress(nativeHandle),
        detach: this,
      );
    } else {
      final box = c.native_handle_box(nativeHandle);
      if (box != ffi.nullptr) {
        _finalizerBox = box;
        _boxedFinalizer.attach(this, box, detach: this);
      }
    }
  }

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  ScreenRecorder.borrowed(this.nativeHandle) : _owned = false;

  /// The underlying handle-table entry.
  final int nativeHandle;
  final bool _owned;
  bool _disposed = false;
  ffi.Pointer<ffi.Void>? _finalizerBox;

  static final _finalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_handle_finalize),
  );

  static final _boxedFinalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_handle_finalize_box),
  );

  /// Releases the handle now instead of at collection.
  void dispose() {
    if (!_owned || _disposed) return;
    _disposed = true;
    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {
      _finalizer.detach(this);
    } else {
      _boxedFinalizer.detach(this);
      final box = _finalizerBox;
      _finalizerBox = null;
      if (box != null && box != ffi.nullptr) {
        c.native_handle_box_free(box);
      }
    }
    c.native_screen_recorder_free(nativeHandle);
  }

  /// Creates a new `ScreenRecorder`; returns null if the native side failed.
  static ScreenRecorder? create() {
    final handle = c.native_screen_recorder_create();
    if (handle == 0) return null;
    return ScreenRecorder.fromHandle(handle);
  }

  /// Checks for capture and H.264/MP4 encoding support, without prompting.
  static bool isSupported() {
    return c.native_screen_recorder_is_supported();
  }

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
  ) {
    final filePathNative = filePath.toNativeUtf8().cast<ffi.Char>();
    final optionsPointer = options.allocNative();
    final result = c.native_screen_recorder_start(
      nativeHandle,
      source?.nativeHandle ?? 0,
      filePathNative,
      optionsPointer.ref,
    );
    pkg_ffi.calloc.free(filePathNative);
    ScreenRecordingOptions.freeNative(optionsPointer);
    return result;
  }

  /// Stops a Recording session and asynchronously publishes the finished file.
  ///
  /// Returns: false outside Recording. Await CompletedEvent or FailedEvent after true.
  bool stop() {
    return c.native_screen_recorder_stop(nativeHandle);
  }

  /// Discards a Starting or Recording session asynchronously.
  ///
  /// Returns: false in other states, including Stopping. Await CancelledEvent or FailedEvent.
  bool cancel() {
    return c.native_screen_recorder_cancel(nativeHandle);
  }

  /// Gets the current recording state.
  ScreenRecordingState get state {
    final raw = c.native_screen_recorder_get_state(nativeHandle);
    return ScreenRecordingState.fromValue(raw.value);
  }

  /// Checks for Starting, Recording or Stopping.
  bool get isActive {
    return c.native_screen_recorder_is_active(nativeHandle);
  }

  /// Gets media duration in seconds; zero before the first frame. On failure/cancellation this is diagnostic, not a promise of a saved file.
  double get duration {
    return c.native_screen_recorder_get_duration(nativeHandle);
  }

  /// Gets the requested absolute path, empty before acceptance. Only Completed guarantees that a finalized file was published there.
  String? get filePath {
    final resultPointer = c.native_screen_recorder_get_file_path(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Registers [callback] for every `ScreenRecordingEvent` this `ScreenRecorder` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(
    FutureOr<void> Function(ScreenRecordingEvent) callback,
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
                  : ScreenRecordingEvent.fromNative(
                      event.cast<c.native_screen_recording_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_screen_recorder_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_screen_recorder_remove_listener(nativeHandle, listenerId);
}
