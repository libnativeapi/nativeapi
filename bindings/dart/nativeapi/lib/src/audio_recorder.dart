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

/// Raw C enum conversion for [AudioRecordFormat].
extension AudioRecordFormatNativeRaw on AudioRecordFormat {
  /// The corresponding raw C enum value.
  c.native_audio_record_format_t get raw =>
      c.native_audio_record_format_t.fromValue(value);
}

/// Raw C enum conversion for [AudioRecorderState].
extension AudioRecorderStateNativeRaw on AudioRecorderState {
  /// The corresponding raw C enum value.
  c.native_audio_recorder_state_t get raw =>
      c.native_audio_recorder_state_t.fromValue(value);
}

/// Configuration for file-based microphone recording.
class AudioFileRecordOptions {
  /// Creates a [AudioFileRecordOptions] value.
  const AudioFileRecordOptions({
    required this.outputPath,
    required this.format,
    required this.sampleRate,
    required this.channels,
    required this.bitRate,
    required this.meterIntervalMs,
  });

  /// UTF-8 local file path where the recorded audio file will be written.
  final String? outputPath;

  /// Target container and codec format.
  final AudioRecordFormat format;

  /// Target sample rate in Hz (e.g. 16000, 44100, 48000).
  final int sampleRate;

  /// Number of audio channels (1 for mono, 2 for stereo).
  final int channels;

  /// Target encoding bit rate in bits per second for compressed formats.
  final int bitRate;

  /// Interval in milliseconds between AudioRecorderMeterEvent updates; 0 disables metering.
  final int meterIntervalMs;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AudioFileRecordOptions &&
          other.outputPath == outputPath &&
          other.format == format &&
          other.sampleRate == sampleRate &&
          other.channels == channels &&
          other.bitRate == bitRate &&
          other.meterIntervalMs == meterIntervalMs);

  @override
  int get hashCode => Object.hash(
    outputPath,
    format,
    sampleRate,
    channels,
    bitRate,
    meterIntervalMs,
  );

  @override
  String toString() =>
      'AudioFileRecordOptions(outputPath: $outputPath, format: $format, sampleRate: $sampleRate, channels: $channels, bitRate: $bitRate, meterIntervalMs: $meterIntervalMs)';

  /// Reads a [AudioFileRecordOptions] from its native C form.
  factory AudioFileRecordOptions.fromNative(
    c.native_audio_file_record_options_t raw,
  ) => AudioFileRecordOptions(
    outputPath: NativeFfi.fromCString(raw.output_path),
    format: AudioRecordFormat.fromValue(raw.formatAsInt),
    sampleRate: raw.sample_rate,
    channels: raw.channels,
    bitRate: raw.bit_rate,
    meterIntervalMs: raw.meter_interval_ms,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_audio_file_record_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_audio_file_record_options_t>();
    pointer.ref.output_path = outputPath == null
        ? ffi.nullptr
        : outputPath!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.formatAsInt = format.value;
    pointer.ref.sample_rate = sampleRate;
    pointer.ref.channels = channels;
    pointer.ref.bit_rate = bitRate;
    pointer.ref.meter_interval_ms = meterIntervalMs;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_audio_file_record_options_t> pointer,
  ) {
    if (pointer.ref.output_path != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.output_path);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Configuration for low-latency PCM16 streaming microphone capture.
class AudioStreamRecordOptions {
  /// Creates a [AudioStreamRecordOptions] value.
  const AudioStreamRecordOptions({
    required this.sampleRate,
    required this.channels,
    required this.frameDurationMs,
    required this.meterIntervalMs,
  });

  /// Target sample rate in Hz (e.g. 16000 for speech recognition / ASR).
  final int sampleRate;

  /// Number of audio channels (1 for mono, 2 for stereo).
  final int channels;

  /// Duration of each emitted PCM chunk in milliseconds (e.g. 40 ms @ 16 kHz mono = 1280 bytes).
  final int frameDurationMs;

  /// Interval in milliseconds between AudioRecorderMeterEvent updates; 0 disables metering.
  final int meterIntervalMs;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AudioStreamRecordOptions &&
          other.sampleRate == sampleRate &&
          other.channels == channels &&
          other.frameDurationMs == frameDurationMs &&
          other.meterIntervalMs == meterIntervalMs);

  @override
  int get hashCode =>
      Object.hash(sampleRate, channels, frameDurationMs, meterIntervalMs);

  @override
  String toString() =>
      'AudioStreamRecordOptions(sampleRate: $sampleRate, channels: $channels, frameDurationMs: $frameDurationMs, meterIntervalMs: $meterIntervalMs)';

  /// Reads a [AudioStreamRecordOptions] from its native C form.
  factory AudioStreamRecordOptions.fromNative(
    c.native_audio_stream_record_options_t raw,
  ) => AudioStreamRecordOptions(
    sampleRate: raw.sample_rate,
    channels: raw.channels,
    frameDurationMs: raw.frame_duration_ms,
    meterIntervalMs: raw.meter_interval_ms,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_audio_stream_record_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_audio_stream_record_options_t>();
    pointer.ref.sample_rate = sampleRate;
    pointer.ref.channels = channels;
    pointer.ref.frame_duration_ms = frameDurationMs;
    pointer.ref.meter_interval_ms = meterIntervalMs;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_audio_stream_record_options_t> pointer,
  ) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class for all microphone recorder events, delivered on the host UI thread.
sealed class AudioRecorderEvent {
  /// Creates a [AudioRecorderEvent].
  const AudioRecorderEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static AudioRecorderEvent? fromNative(c.native_audio_recorder_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_audio_recorder_event_type_t
            .NATIVE_AUDIO_RECORDER_EVENT_TYPE_STARTED
            .value) {
      return AudioRecorderStartedEvent();
    }
    if (raw.typeAsInt ==
        c
            .native_audio_recorder_event_type_t
            .NATIVE_AUDIO_RECORDER_EVENT_TYPE_SAMPLES
            .value) {
      return AudioRecorderSamplesEvent(
        pcmBase64: NativeFfi.fromCString(raw.data.samples.pcm_base64),
        sampleRate: raw.data.samples.sample_rate,
        channels: raw.data.samples.channels,
        frameCount: raw.data.samples.frame_count,
      );
    }
    if (raw.typeAsInt ==
        c
            .native_audio_recorder_event_type_t
            .NATIVE_AUDIO_RECORDER_EVENT_TYPE_METER
            .value) {
      return AudioRecorderMeterEvent(
        peakDecibels: raw.data.meter.peak_decibels,
        rmsDecibels: raw.data.meter.rms_decibels,
      );
    }
    if (raw.typeAsInt ==
        c
            .native_audio_recorder_event_type_t
            .NATIVE_AUDIO_RECORDER_EVENT_TYPE_COMPLETED
            .value) {
      return AudioRecorderCompletedEvent(
        filePath: NativeFfi.fromCString(raw.data.completed.file_path),
        duration: raw.data.completed.duration,
      );
    }
    if (raw.typeAsInt ==
        c
            .native_audio_recorder_event_type_t
            .NATIVE_AUDIO_RECORDER_EVENT_TYPE_CANCELLED
            .value) {
      return AudioRecorderCancelledEvent();
    }
    if (raw.typeAsInt ==
        c
            .native_audio_recorder_event_type_t
            .NATIVE_AUDIO_RECORDER_EVENT_TYPE_FAILED
            .value) {
      return AudioRecorderFailedEvent(
        message: NativeFfi.fromCString(raw.data.failed.message),
      );
    }
    return null;
  }
}

/// Emitted when microphone capture has started successfully.
final class AudioRecorderStartedEvent extends AudioRecorderEvent {
  /// Creates a [AudioRecorderStartedEvent].
  const AudioRecorderStartedEvent();
}

/// Emitted with a chunk of signed 16-bit little-endian interleaved PCM samples during streaming.
final class AudioRecorderSamplesEvent extends AudioRecorderEvent {
  /// Creates a [AudioRecorderSamplesEvent].
  const AudioRecorderSamplesEvent({
    required this.pcmBase64,
    required this.sampleRate,
    required this.channels,
    required this.frameCount,
  });

  /// Gets the signed 16-bit little-endian PCM bytes encoded as Base64 without a data URI prefix.
  final String? pcmBase64;

  /// Gets the sample rate in Hz.
  final int sampleRate;

  /// Gets the number of interleaved audio channels.
  final int channels;

  /// Gets the number of audio frames (samples per channel) in this chunk.
  final int frameCount;
}

/// Emitted periodically with peak and RMS input levels in dBFS.
final class AudioRecorderMeterEvent extends AudioRecorderEvent {
  /// Creates a [AudioRecorderMeterEvent].
  const AudioRecorderMeterEvent({
    required this.peakDecibels,
    required this.rmsDecibels,
  });

  /// Gets the peak input level in dBFS, in the range \[-120.0, 0.0\].
  final double peakDecibels;

  /// Gets the RMS input level in dBFS, in the range \[-120.0, 0.0\].
  final double rmsDecibels;
}

/// Emitted when recording stops normally and any output file has been finalized.
final class AudioRecorderCompletedEvent extends AudioRecorderEvent {
  /// Creates a [AudioRecorderCompletedEvent].
  const AudioRecorderCompletedEvent({
    required this.filePath,
    required this.duration,
  });

  /// Gets the finalized output file path, or an empty string for streaming sessions.
  final String? filePath;

  /// Gets the recorded duration in seconds.
  final double duration;
}

/// Emitted when recording is aborted via Cancel() and any partial output file has been deleted.
final class AudioRecorderCancelledEvent extends AudioRecorderEvent {
  /// Creates a [AudioRecorderCancelledEvent].
  const AudioRecorderCancelledEvent();
}

/// Emitted when recording fails asynchronously (e.g. device lost, codec or I/O error).
final class AudioRecorderFailedEvent extends AudioRecorderEvent {
  /// Creates a [AudioRecorderFailedEvent].
  const AudioRecorderFailedEvent({required this.message});

  /// Gets a human-readable diagnostic message.
  final String? message;
}

/// Multi-instance cross-platform microphone recorder supporting compressed file recording and low-latency PCM16 streaming capture.
///
/// AudioRecorder wraps native microphone capture APIs across desktop and mobile platforms:
/// - macOS / iOS: `AVAudioRecorder` for file recording (AAC `.m4a` and PCM16 `.wav`) and `AVAudioEngine` + `AVAudioConverter` feeding a lock-free SPSC ring buffer for PCM16 streaming.
/// - Android: `MediaRecorder` for compressed files (AAC `.m4a`, Opus `.ogg` on API 29+) and dynamically loaded NDK `AAudio` (with `AudioRecord` fallback on API &lt; 26) feeding a lock-free SPSC ring buffer for PCM16 streaming and `.wav` recording.
/// - OpenHarmony: `@ohos.multimedia.media.createAVRecorder` for AAC `.m4a` files and C NDK `OH_AudioCapturer` (`OHAudio`) feeding a lock-free SPSC ring buffer for PCM16 streaming and `.wav` recording.
/// - Windows: WASAPI capture (`IMMDeviceEnumerator` `eCapture`) feeding a lock-free SPSC ring buffer with Media Foundation `IMFSinkWriter` for AAC `.m4a` and streaming RIFF `.wav` output.
/// - Linux: Dynamically loaded PulseAudio Simple (`libpulse-simple.so.0`) or ALSA (`libasound.so.2`) feeding a lock-free SPSC ring buffer for PCM16 streaming and `.wav` output.
///
/// Real-time OS audio callbacks never allocate memory, acquire mutexes, perform blocking I/O, or dispatch events directly; a dedicated consumer thread drains the pre-allocated SPSC ring buffer, computes Peak/RMS dBFS meters, writes files, and delivers events asynchronously via `EmitAsync`.
///
/// ```cpp
/// auto recorder = std::make_shared<AudioRecorder>();
/// recorder->AddListener<AudioRecorderMeterEvent>([](const AudioRecorderMeterEvent& event) {
///   double peak = event.GetPeakDecibels();
///   double rms = event.GetRmsDecibels();
///   (void)peak;
///   (void)rms;
/// });
/// AudioFileRecordOptions options;
/// options.output_path = "/tmp/voice_note.m4a";
/// options.format = AudioRecordFormat::AacM4a;
/// if (recorder->StartToFile(options)) {
///   // Later call recorder->Stop() or recorder->Cancel().
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - AAC `.m4a`, WAV PCM16, and PCM16 streaming (OpusOgg unsupported); requires NSMicrophoneUsageDescription
/// - Windows: ✅ Fully supported - AAC `.m4a` (Media Foundation), WAV PCM16, and PCM16 streaming (OpusOgg unsupported)
/// - Linux: ⚠️ WAV & streaming only - PulseAudio Simple or ALSA when available at runtime; AacM4a and OpusOgg return false from IsFormatSupported()
/// - Android: ✅ Fully supported - AAC `.m4a`, WAV PCM16, Opus `.ogg` (API 29+), and PCM16 streaming; requires android.permission.RECORD_AUDIO
/// - iOS: ✅ Fully supported - AAC `.m4a`, WAV PCM16, and PCM16 streaming (OpusOgg unsupported); requires NSMicrophoneUsageDescription
/// - OpenHarmony: ✅ Fully supported - AAC `.m4a` (AVRecorder), WAV PCM16, and PCM16 streaming (OHAudio); requires ohos.permission.MICROPHONE
class AudioRecorder extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  AudioRecorder.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_audio_recorder_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  AudioRecorder.borrowed(super.nativeHandle) : super.borrowed();

  /// Constructs an idle AudioRecorder instance.
  ///
  /// Returns `null` if the native side failed.
  static AudioRecorder? create() {
    final handle = c.native_audio_recorder_create();
    if (handle == 0) return null;
    return AudioRecorder.fromHandle(handle);
  }

  /// Checks if microphone recording is supported on the current platform and runtime.
  ///
  /// Returns: true if a native capture backend is available; false on unsupported runtimes (e.g. WASI).
  static bool isSupported() {
    return c.native_audio_recorder_is_supported();
  }

  /// Checks if a specific file recording container/codec format is supported on this platform.
  ///
  /// - `format`: Format to query.
  ///
  /// Returns: true if StartToFile() supports `format` on this platform; false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ AacM4a and WavPcm16 supported; OpusOgg returns false
  /// - Windows: ✅ AacM4a and WavPcm16 supported; OpusOgg returns false
  /// - Linux: ⚠️ WavPcm16 supported when PulseAudio or ALSA is available; AacM4a and OpusOgg return false
  /// - Android: ✅ AacM4a and WavPcm16 supported; OpusOgg supported on Android API 29+
  /// - iOS: ✅ AacM4a and WavPcm16 supported; OpusOgg returns false
  /// - OpenHarmony: ✅ AacM4a (when UI runtime initialized) and WavPcm16 (OHAudio) supported; OpusOgg returns false
  static bool isFormatSupported(AudioRecordFormat format) {
    return c.native_audio_recorder_is_format_supported(format.raw);
  }

  /// Starts recording microphone audio to a file.
  ///
  /// - `options`: Output path, format, sample rate, channel count, bit rate, and metering interval.
  ///
  /// Returns: true if recording started; false if options are invalid, the format or platform is unsupported, another session is already active, or the native recorder failed to start.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ AVAudioRecorder for AacM4a and WavPcm16
  /// - Windows: ✅ WASAPI capture with Media Foundation IMFSinkWriter (AacM4a) or streaming WAV writer
  /// - Linux: ⚠️ PulseAudio/ALSA capture with streaming WAV writer (WavPcm16 only)
  /// - Android: ✅ MediaRecorder for AacM4a/OpusOgg; AAudio/AudioRecord with streaming WAV writer for WavPcm16
  /// - iOS: ✅ AVAudioRecorder for AacM4a and WavPcm16
  /// - OpenHarmony: ✅ AVRecorder for AacM4a; OHAudio capturer with streaming WAV writer for WavPcm16
  bool startToFile(AudioFileRecordOptions options) {
    final optionsPointer = options.allocNative();
    final result = c.native_audio_recorder_start_to_file(
      nativeHandle,
      optionsPointer.ref,
    );
    AudioFileRecordOptions.freeNative(optionsPointer);
    return result;
  }

  /// Starts low-latency PCM16 streaming capture delivering AudioRecorderSamplesEvent chunks.
  ///
  /// - `options`: Target sample rate, channel count, frame chunk duration, and metering interval.
  ///
  /// Returns: true if streaming started; false if options are invalid, the platform is unsupported, another session is already active, or the native audio stream failed to start.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ AVAudioEngine inputNode + AVAudioConverter to S16LE via lock-free SPSC ring buffer
  /// - Windows: ✅ WASAPI eCapture S16LE via lock-free SPSC ring buffer
  /// - Linux: ⚠️ PulseAudio Simple or ALSA S16LE via lock-free SPSC ring buffer when available
  /// - Android: ✅ NDK AAudio (API 26+) or AudioRecord fallback via lock-free SPSC ring buffer
  /// - iOS: ✅ AVAudioEngine inputNode + AVAudioConverter to S16LE via lock-free SPSC ring buffer
  /// - OpenHarmony: ✅ C NDK OHAudio OH_AudioCapturer S16LE via lock-free SPSC ring buffer
  bool startStream(AudioStreamRecordOptions options) {
    final optionsPointer = options.allocNative();
    final result = c.native_audio_recorder_start_stream(
      nativeHandle,
      optionsPointer.ref,
    );
    AudioStreamRecordOptions.freeNative(optionsPointer);
    return result;
  }

  /// Pauses an active recording session without finalizing the output.
  ///
  /// Returns: true if transitioned from Recording to Paused; false if not currently Recording or if the native backend rejected pausing.
  bool pause() {
    return c.native_audio_recorder_pause(nativeHandle);
  }

  /// Resumes a previously paused recording session.
  ///
  /// Returns: true if transitioned from Paused to Recording; false if not currently Paused or if the native backend failed to resume.
  bool resume() {
    return c.native_audio_recorder_resume(nativeHandle);
  }

  /// Stops recording, finalizes any output file, and emits AudioRecorderCompletedEvent.
  ///
  /// Returns: true if a Recording or Paused session was stopped; false if no session was active.
  bool stop() {
    return c.native_audio_recorder_stop(nativeHandle);
  }

  /// Aborts recording immediately, deletes any partial output file (e.g. slide-to-cancel), and emits AudioRecorderCancelledEvent.
  ///
  /// Returns: true if a Recording or Paused session was cancelled; false if no session was active.
  bool cancel() {
    return c.native_audio_recorder_cancel(nativeHandle);
  }

  /// Gets the current recorder lifecycle state.
  AudioRecorderState get state {
    final raw = c.native_audio_recorder_get_state(nativeHandle);
    return AudioRecorderState.fromValue(raw.value);
  }

  /// Checks if a recording session is currently active (Recording or Paused).
  bool get isActive {
    return c.native_audio_recorder_is_active(nativeHandle);
  }

  /// Gets the elapsed recorded audio duration in seconds (excluding paused intervals).
  ///
  /// Returns: Recorded duration in seconds, or 0.0 when no audio has been recorded yet.
  double get duration {
    return c.native_audio_recorder_get_duration(nativeHandle);
  }

  /// Registers [callback] for every `AudioRecorderEvent` this `AudioRecorder` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(AudioRecorderEvent) callback) {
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
                  : AudioRecorderEvent.fromNative(
                      event.cast<c.native_audio_recorder_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_audio_recorder_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_audio_recorder_remove_listener(nativeHandle, listenerId);
}
