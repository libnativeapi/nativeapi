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

/// Raw C enum conversion for [AudioPlayerState].
extension AudioPlayerStateNativeRaw on AudioPlayerState {
  /// The corresponding raw C enum value.
  c.native_audio_player_state_t get raw =>
      c.native_audio_player_state_t.fromValue(value);
}

/// Base class for all audio player events.
sealed class AudioPlayerEvent {
  /// Creates a [AudioPlayerEvent].
  const AudioPlayerEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static AudioPlayerEvent? fromNative(c.native_audio_player_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_audio_player_event_type_t
            .NATIVE_AUDIO_PLAYER_EVENT_TYPE_STATE_CHANGED
            .value) {
      return AudioPlayerStateChangedEvent(
        state: AudioPlayerState.fromValue(raw.data.state_changed.stateAsInt),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_audio_player_event_type_t
            .NATIVE_AUDIO_PLAYER_EVENT_TYPE_COMPLETED
            .value) {
      return AudioPlayerCompletedEvent();
    }
    if (raw.typeAsInt ==
        c
            .native_audio_player_event_type_t
            .NATIVE_AUDIO_PLAYER_EVENT_TYPE_FAILED
            .value) {
      return AudioPlayerFailedEvent(
        message: NativeFfi.fromCString(raw.data.failed.message),
      );
    }
    return null;
  }
}

/// Emitted when an AudioPlayer transitions to a new lifecycle or playback state.
final class AudioPlayerStateChangedEvent extends AudioPlayerEvent {
  /// Creates a [AudioPlayerStateChangedEvent].
  const AudioPlayerStateChangedEvent({required this.state});

  /// Gets the player state after the transition.
  final AudioPlayerState state;
}

/// Emitted when non-looping playback reaches the end of the current media source.
final class AudioPlayerCompletedEvent extends AudioPlayerEvent {
  /// Creates a [AudioPlayerCompletedEvent].
  const AudioPlayerCompletedEvent();
}

/// Emitted when asynchronous loading or playback encounters an error.
final class AudioPlayerFailedEvent extends AudioPlayerEvent {
  /// Creates a [AudioPlayerFailedEvent].
  const AudioPlayerFailedEvent({required this.message});

  /// Gets the human-readable error description.
  final String? message;
}

/// Lightweight multi-instance audio player for local files and streaming URLs.
///
/// AudioPlayer wraps native platform audio playback engines without requiring a UI view:
/// - macOS / iOS: `AVPlayer` and `AVPlayerItem` with time-domain pitch preservation.
/// - Android: `android.media.MediaPlayer` with asynchronous preparation and `PlaybackParams`.
/// - OpenHarmony: `@ohos.multimedia.media` (`AVPlayer`) via N-API runtime bridge.
/// - Windows: Media Foundation `IMFMediaEngine` (audio-only mode).
/// - Linux: Dynamically loaded GStreamer `playbin` (`libgstreamer-1.0.so.0`).
///
/// Multiple independent AudioPlayer instances can coexist and play concurrently. Events are delivered asynchronously on the host UI thread.
///
/// ```cpp
/// auto player = std::make_shared<AudioPlayer>();
/// player->AddListener<AudioPlayerStateChangedEvent>(
///     [](const AudioPlayerStateChangedEvent& event) {
///       if (event.GetState() == AudioPlayerState::Ready) {
///         // Source is prepared and ready to play.
///       }
///     });
/// player->AddListener<AudioPlayerCompletedEvent>(
///     [](const AudioPlayerCompletedEvent&) {
///       // Playback reached the end of the track.
///     });
/// if (player->SetSourceFile("/path/to/voice.m4a")) {
///   player->SetVolume(0.8);
///   player->SetPlaybackRate(1.5);
///   player->Play();
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - AVPlayer / AVPlayerItem (local files and HTTP/HTTPS streams)
/// - Windows: ✅ Fully supported - Media Foundation IMFMediaEngine (local files and HTTP/HTTPS streams)
/// - Linux: ⚠️ Runtime-dependent - Dynamically loads GStreamer 1.0 (`playbin`); IsSupported() is false when absent
/// - Android: ✅ Fully supported - Requires android_runtime initialization; MediaPlayer (`prepareAsync`, API 23+ speed)
/// - iOS: ✅ Fully supported - AVPlayer / AVPlayerItem (local files and HTTP/HTTPS streams)
/// - OpenHarmony: ✅ Fully supported - Requires N-API UI host initialization; `@ohos.multimedia.media` AVPlayer
class AudioPlayer extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  AudioPlayer.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_audio_player_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  AudioPlayer.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a new independent audio player instance in AudioPlayerState::Idle.
  ///
  /// Returns `null` if the native side failed.
  static AudioPlayer? create() {
    final handle = c.native_audio_player_create();
    if (handle == 0) return null;
    return AudioPlayer.fromHandle(handle);
  }

  /// Checks if audio playback is supported on the current platform and runtime.
  static bool isSupported() {
    return c.native_audio_player_is_supported();
  }

  /// Loads a local audio file asynchronously without blocking the UI thread.
  ///
  /// Immediately transitions to AudioPlayerState::Loading on success and emits AudioPlayerStateChangedEvent(Ready) once prepared, or AudioPlayerFailedEvent on decode failure.
  ///
  /// - `filePath`: Absolute or relative filesystem path (or platform local URI such as `file://` or Android `content://`).
  ///
  /// Returns: true if loading started; false if unsupported, `file_path` is empty, or the file cannot be accessed.
  bool setSourceFile(String filePath) {
    final filePathNative = filePath.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_audio_player_set_source_file(
      nativeHandle,
      filePathNative,
    );
    pkg_ffi.calloc.free(filePathNative);
    return result;
  }

  /// Loads a remote streaming audio URL asynchronously without blocking the UI thread.
  ///
  /// Immediately transitions to AudioPlayerState::Loading on success and emits AudioPlayerStateChangedEvent(Ready) once buffered, or AudioPlayerFailedEvent if the stream cannot be opened or decoded.
  ///
  /// - `url`: Streaming media URL (for example, `https://example.com/audio.mp3`).
  ///
  /// Returns: true if asynchronous loading started; false if unsupported or `url` is empty or malformed.
  bool setSourceUrl(String url) {
    final urlNative = url.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_audio_player_set_source_url(
      nativeHandle,
      urlNative,
    );
    pkg_ffi.calloc.free(urlNative);
    return result;
  }

  /// Starts or resumes audio playback.
  ///
  /// If called while AudioPlayerState::Loading, playback starts automatically once the source transitions to Ready. If called while AudioPlayerState::Completed, restarts from 0.0 seconds.
  ///
  /// Returns: true if playback started, resumed, or was queued during loading; false if unsupported or no valid media source is loaded.
  bool play() {
    return c.native_audio_player_play(nativeHandle);
  }

  /// Pauses active audio playback while preserving the current playback position.
  ///
  /// Returns: true if playback was paused or already paused; false if unsupported or not currently playing/paused.
  bool pause() {
    return c.native_audio_player_pause(nativeHandle);
  }

  /// Stops playback and resets the playback position to 0.0 seconds.
  ///
  /// A prepared media source remains loaded in AudioPlayerState::Ready so Play() can restart it without calling SetSourceFile() or SetSourceUrl() again. Stopping during Loading cancels pending playback and returns to AudioPlayerState::Idle.
  ///
  /// Returns: true if playback or loading was stopped; false if unsupported or already Idle.
  bool stop() {
    return c.native_audio_player_stop(nativeHandle);
  }

  /// Seeks to a target playback position in seconds.
  ///
  /// Values exceeding the known media duration are clamped to the duration. If called while Loading, the seek is applied once the source becomes Ready.
  ///
  /// - `positionSeconds`: Non-negative target position in seconds.
  ///
  /// Returns: true if the seek was accepted; false if unsupported, `position_seconds` is negative or non-finite, or no media source is loaded.
  bool seek(double positionSeconds) {
    return c.native_audio_player_seek(nativeHandle, positionSeconds);
  }

  /// Sets the output gain for this player instance.
  ///
  /// Values outside \[0.0, 1.0\] are clamped; NaN values are ignored.
  ///
  /// - `value`: Output volume in the range 0.0 (muted) to 1.0 (full volume).
  set volume(double value) {
    c.native_audio_player_set_volume(nativeHandle, value);
  }

  /// Gets the configured output volume in the range 0.0 to 1.0.
  double get volume {
    return c.native_audio_player_get_volume(nativeHandle);
  }

  /// Sets the pitch-preserved playback speed multiplier.
  ///
  /// - `rate`: Playback speed multiplier in the range 0.5 to 2.0 (1.0 is normal speed).
  ///
  /// Returns: true if the playback rate was accepted; false if unsupported or `rate` is outside \[0.5, 2.0\] or non-finite.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - AVPlayer rate with AVAudioTimePitchAlgorithmTimeDomain
  /// - Windows: ✅ Fully supported - IMFMediaEngine SetDefaultPlaybackRate / SetPlaybackRate
  /// - Linux: ⚠️ Best effort - GStreamer seek rate with optional scaletempo audio filter
  /// - Android: ⚠️ API 23+ - Uses PlaybackParams.setSpeed(); returns false below API 23
  /// - iOS: ✅ Fully supported - AVPlayer rate with AVAudioTimePitchAlgorithmTimeDomain
  /// - OpenHarmony: ⚠️ Discrete/continuous - Uses setPlaybackRate when available, else nearest PlaybackSpeed preset
  bool setPlaybackRate(double rate) {
    return c.native_audio_player_set_playback_rate(nativeHandle, rate);
  }

  /// Gets the configured playback speed multiplier in the range 0.5 to 2.0.
  ///
  /// **See also:** SetPlaybackRate() for platform availability.
  double get playbackRate {
    return c.native_audio_player_get_playback_rate(nativeHandle);
  }

  /// Sets whether playback automatically loops when reaching the end of the source.
  ///
  /// - `value`: true to repeat indefinitely; false to stop and emit AudioPlayerCompletedEvent.
  set isLooping(bool value) {
    c.native_audio_player_set_looping(nativeHandle, value);
  }

  /// Checks if automatic looping is enabled.
  bool get isLooping {
    return c.native_audio_player_is_looping(nativeHandle);
  }

  /// Gets the total duration of the loaded media source in seconds.
  ///
  /// Returns: Duration in seconds, or 0.0 if no source is loaded or duration is unknown (e.g. live stream).
  double get duration {
    return c.native_audio_player_get_duration(nativeHandle);
  }

  /// Gets the current playback position in seconds.
  ///
  /// Returns: Position in seconds, or 0.0 if no source is loaded.
  double get position {
    return c.native_audio_player_get_position(nativeHandle);
  }

  /// Gets the current lifecycle and playback state of this player.
  AudioPlayerState get state {
    final raw = c.native_audio_player_get_state(nativeHandle);
    return AudioPlayerState.fromValue(raw.value);
  }

  /// Checks if the player is currently in AudioPlayerState::Playing.
  bool get isPlaying {
    return c.native_audio_player_is_playing(nativeHandle);
  }

  /// Registers [callback] for every `AudioPlayerEvent` this `AudioPlayer` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(AudioPlayerEvent) callback) {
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
                  : AudioPlayerEvent.fromNative(
                      event.cast<c.native_audio_player_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_audio_player_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_audio_player_remove_listener(nativeHandle, listenerId);
}
