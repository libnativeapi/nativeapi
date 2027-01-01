// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'image.dart';

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// Raw C enum conversion for [MediaPlaybackState].
extension MediaPlaybackStateNativeRaw on MediaPlaybackState {
  /// The corresponding raw C enum value.
  c.native_media_playback_state_t get raw =>
      c.native_media_playback_state_t.fromValue(value);
}

/// Raw C enum conversion for [MediaRemoteCommand].
extension MediaRemoteCommandNativeRaw on MediaRemoteCommand {
  /// The corresponding raw C enum value.
  c.native_media_remote_command_t get raw =>
      c.native_media_remote_command_t.fromValue(value);
}

/// Metadata describing the currently playing media item.
class NowPlayingMetadata {
  /// Creates a [NowPlayingMetadata] value.
  const NowPlayingMetadata({
    required this.title,
    required this.artist,
    required this.album,
    required this.durationSeconds,
    required this.elapsedSeconds,
    required this.playbackRate,
    this.artwork,
  });

  /// Track or episode title.
  final String? title;

  /// Performing artist, author, or podcast host.
  final String? artist;

  /// Album, series, or collection title.
  final String? album;

  /// Total media duration in seconds (0.0 when unknown or live stream).
  final double durationSeconds;

  /// Current elapsed playback position in seconds.
  final double elapsedSeconds;

  /// Current playback speed multiplier (1.0 for normal speed).
  final double playbackRate;

  /// Optional cover artwork image, or nullptr when absent.
  final Image? artwork;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NowPlayingMetadata &&
          other.title == title &&
          other.artist == artist &&
          other.album == album &&
          other.durationSeconds == durationSeconds &&
          other.elapsedSeconds == elapsedSeconds &&
          other.playbackRate == playbackRate &&
          other.artwork == artwork);

  @override
  int get hashCode => Object.hash(
    title,
    artist,
    album,
    durationSeconds,
    elapsedSeconds,
    playbackRate,
    artwork,
  );

  @override
  String toString() =>
      'NowPlayingMetadata(title: $title, artist: $artist, album: $album, durationSeconds: $durationSeconds, elapsedSeconds: $elapsedSeconds, playbackRate: $playbackRate, artwork: $artwork)';

  /// Reads a [NowPlayingMetadata] from its native C form.
  factory NowPlayingMetadata.fromNative(c.native_now_playing_metadata_t raw) =>
      NowPlayingMetadata(
        title: NativeFfi.fromCString(raw.title),
        artist: NativeFfi.fromCString(raw.artist),
        album: NativeFfi.fromCString(raw.album),
        durationSeconds: raw.duration_seconds,
        elapsedSeconds: raw.elapsed_seconds,
        playbackRate: raw.playback_rate,
        artwork: NativeFfi.retainOwned(raw.artwork, Image.fromHandle),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_now_playing_metadata_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_now_playing_metadata_t>();
    pointer.ref.title = title == null
        ? ffi.nullptr
        : title!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.artist = artist == null
        ? ffi.nullptr
        : artist!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.album = album == null
        ? ffi.nullptr
        : album!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.duration_seconds = durationSeconds;
    pointer.ref.elapsed_seconds = elapsedSeconds;
    pointer.ref.playback_rate = playbackRate;
    pointer.ref.artwork = artwork?.nativeHandle ?? 0;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_now_playing_metadata_t> pointer) {
    if (pointer.ref.title != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.title);
    }
    if (pointer.ref.artist != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.artist);
    }
    if (pointer.ref.album != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.album);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class for all media session events.
sealed class MediaSessionEvent {
  /// Creates a [MediaSessionEvent].
  const MediaSessionEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static MediaSessionEvent? fromNative(c.native_media_session_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_media_session_event_type_t
            .NATIVE_MEDIA_SESSION_EVENT_TYPE_MEDIA_REMOTE_COMMAND
            .value) {
      return MediaRemoteCommandEvent(
        command: MediaRemoteCommand.fromValue(
          raw.data.media_remote_command.commandAsInt,
        ),
        seekPositionSeconds:
            raw.data.media_remote_command.seek_position_seconds,
      );
    }
    return null;
  }
}

/// Emitted when the user triggers a remote media control command from the lock screen, notification card, Dynamic Island, headset, car stereo, or desktop media applet.
final class MediaRemoteCommandEvent extends MediaSessionEvent {
  /// Creates a [MediaRemoteCommandEvent].
  const MediaRemoteCommandEvent({
    required this.command,
    required this.seekPositionSeconds,
  });

  /// Gets the triggered remote media command.
  final MediaRemoteCommand command;

  /// Gets the requested seek position in seconds (used by MediaRemoteCommand::SeekTo).
  final double seekPositionSeconds;
}

/// Publishes now-playing metadata and playback state to system media controls and receives remote transport commands from lock screens, headsets, and desktop media applets.
///
/// MediaSession wraps platform media control centers:
/// - iOS / macOS: `MediaPlayer.framework` (`MPNowPlayingInfoCenter` + `MPRemoteCommandCenter`).
/// - Android: Framework `android.media.session.MediaSession`, `MediaMetadata`, `PlaybackState`, and a `Notification.MediaStyle` notification card bound to the session token.
/// - OpenHarmony: `@ohos.multimedia.avsession` (`AVSession`) with automatic `backgroundTaskManager.startBackgroundRunning(AUDIO_PLAYBACK)` coordination while active and playing when `ohos.permission.KEEP_BACKGROUND_RUNNING` is declared.
/// - Windows: WinRT `SystemMediaTransportControls` (SMTC).
/// - Linux: MPRIS2 (`org.mpris.MediaPlayer2` / `org.mpris.MediaPlayer2.Player`) over GIO D-Bus.
///
/// Events are delivered asynchronously on the host UI thread.
///
/// ```cpp
/// auto& session = MediaSession::GetInstance();
/// session.AddListener<MediaRemoteCommandEvent>(
///     [](const MediaRemoteCommandEvent& event) {
///       if (event.GetCommand() == MediaRemoteCommand::SeekTo) {
///         double pos = event.GetSeekPositionSeconds();
///         (void)pos;
///       }
///     });
/// session.SetCommandEnabled(MediaRemoteCommand::Play, true);
/// session.SetCommandEnabled(MediaRemoteCommand::Pause, true);
/// session.SetCommandEnabled(MediaRemoteCommand::NextTrack, true);
/// session.SetCommandEnabled(MediaRemoteCommand::SeekTo, true);
///
/// NowPlayingMetadata meta;
/// meta.title = "Nocturne";
/// meta.artist = "Chopin";
/// meta.duration_seconds = 270.0;
/// session.SetMetadata(meta);
/// session.SetPlaybackState(MediaPlaybackState::Playing);
/// session.SetActive(true);
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - MediaPlayer.framework MPNowPlayingInfoCenter & MPRemoteCommandCenter
/// - Windows: ✅ Fully supported - WinRT SystemMediaTransportControls (SMTC)
/// - Linux: ✅ Fully supported - MPRIS2 D-Bus interface (requires active session D-Bus)
/// - Android: ✅ Fully supported - Requires android_runtime initialization; framework MediaSession & Notification.MediaStyle card
/// - iOS: ✅ Fully supported - MediaPlayer.framework MPNowPlayingInfoCenter & MPRemoteCommandCenter
/// - OpenHarmony: ✅ Fully supported - Requires N-API UI host & Ability context; AVSession with optional background AUDIO_PLAYBACK continuous task
class MediaSession {
  const MediaSession._();

  /// The shared instance backed by the native singleton.
  static const MediaSession instance = MediaSession._();

  /// Checks if media session integration is supported on the current platform/runtime.
  bool isSupported() {
    return c.native_media_session_is_supported();
  }

  /// Publishes the currently playing track metadata and cover artwork.
  ///
  /// Negative or non-finite numeric fields are clamped to 0.0. Passing a null artwork pointer clears any previously published artwork.
  ///
  /// - `metadata`: Now-playing metadata snapshot to display in system media controls.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Updates MPNowPlayingInfoCenter.nowPlayingInfo
  /// - Windows: ✅ Fully supported - Updates SMTC DisplayUpdater music properties, thumbnail, and timeline
  /// - Linux: ✅ Fully supported - Updates MPRIS2 Metadata and Position properties
  /// - Android: ✅ Fully supported - Updates MediaSession MediaMetadata, PlaybackState position, and Notification.MediaStyle card
  /// - iOS: ✅ Fully supported - Updates MPNowPlayingInfoCenter.nowPlayingInfo
  /// - OpenHarmony: ✅ Fully supported - Calls AVSession.setAVMetadata with title, artist, album, duration, and PixelMap mediaImage
  void setMetadata(NowPlayingMetadata metadata) {
    final metadataPointer = metadata.allocNative();
    c.native_media_session_set_metadata(metadataPointer.ref);
    NowPlayingMetadata.freeNative(metadataPointer);
  }

  /// Sets the current playback state advertised to system media controls.
  ///
  /// - `state`: New playback state.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Updates MPNowPlayingInfoCenter playbackState and effective rate
  /// - Windows: ✅ Fully supported - Updates SMTC PlaybackStatus
  /// - Linux: ✅ Fully supported - Updates MPRIS2 PlaybackStatus property
  /// - Android: ✅ Fully supported - Updates PlaybackState and Notification.MediaStyle ongoing flag
  /// - iOS: ✅ Fully supported - Updates MPNowPlayingInfoCenter playbackState and effective rate
  /// - OpenHarmony: ✅ Fully supported - Calls AVSession.setAVPlaybackState and manages optional AUDIO_PLAYBACK continuous background task while active and Playing
  void setPlaybackState(MediaPlaybackState state) {
    c.native_media_session_set_playback_state(state.raw);
  }

  /// Gets the last configured playback state.
  ///
  /// **See also:** SetPlaybackState() for platform availability.
  MediaPlaybackState getPlaybackState() {
    final raw = c.native_media_session_get_playback_state();
    return MediaPlaybackState.fromValue(raw.value);
  }

  /// Enables or disables a specific remote media command.
  ///
  /// Disabled commands are hidden or greyed out in system media control surfaces. Passing MediaRemoteCommand::None is ignored.
  ///
  /// - `command`: Remote command to configure.
  /// - `isEnabled`: true to accept and advertise the command; false to disable it.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Toggles the matching MPRemoteCommand.enabled flag and handler
  /// - Windows: ✅ Fully supported - Toggles SMTC Is*Enabled flags and seek handler
  /// - Linux: ✅ Fully supported - Updates MPRIS2 CanPlay/CanPause/CanGoNext/CanGoPrevious/CanSeek
  /// - Android: ✅ Fully supported - Updates PlaybackState supported actions mask and notification buttons
  /// - iOS: ✅ Fully supported - Toggles the matching MPRemoteCommand.enabled flag and handler
  /// - OpenHarmony: ✅ Fully supported - Dynamically registers or unregisters AVSession on/off command listeners
  void setCommandEnabled(MediaRemoteCommand command, bool isEnabled) {
    c.native_media_session_set_command_enabled(command.raw, isEnabled);
  }

  /// Checks if a specific remote media command is currently enabled.
  ///
  /// - `command`: Remote command to query.
  ///
  /// Returns: true if `command` is enabled; false if disabled, unsupported, or None.
  ///
  /// **See also:** SetCommandEnabled() for platform availability.
  bool isCommandEnabled(MediaRemoteCommand command) {
    return c.native_media_session_is_command_enabled(command.raw);
  }

  /// Activates or deactivates the system media session.
  ///
  /// - `isActive`: true to publish the session to system controls; false to deactivate and hide it.
  ///
  /// Returns: true if the activation state was applied; false on unsupported platforms or when the platform media service fails to activate the session (for example, no D-Bus session bus on Linux or uninitialized mobile host runtime).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Publishes or withdraws now-playing info and command handlers
  /// - Windows: ✅ Fully supported - Toggles SMTC IsEnabled
  /// - Linux: ✅ Fully supported - Registers or unregisters the MPRIS2 D-Bus service name/object
  /// - Android: ✅ Fully supported - Calls MediaSession.setActive and posts/cancels media notification
  /// - iOS: ✅ Fully supported - Publishes or withdraws now-playing info and command handlers
  /// - OpenHarmony: ✅ Fully supported - Calls AVSession.activate/deactivate and coordinates optional AUDIO_PLAYBACK background task
  bool setActive(bool isActive) {
    return c.native_media_session_set_active(isActive);
  }

  /// Checks if the media session is currently active.
  ///
  /// **See also:** SetActive() for platform availability.
  bool isActive() {
    return c.native_media_session_is_active();
  }

  /// Clears published metadata, resets playback state to MediaPlaybackState::None, deactivates the session, and dismisses system media cards.
  void clear() {
    c.native_media_session_clear();
  }

  /// Registers [callback] for every `MediaSessionEvent` this `MediaSession` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(MediaSessionEvent) callback) {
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
                  : MediaSessionEvent.fromNative(
                      event.cast<c.native_media_session_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_media_session_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_media_session_remove_listener(listenerId);
}
