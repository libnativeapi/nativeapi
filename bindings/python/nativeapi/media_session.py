# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from media_session.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass

from . import _capi as _C
from . import _runtime as _rt
from . import image as _image


class MediaPlaybackState(enum.IntEnum):
    NONE = 0
    STOPPED = 1
    PAUSED = 2
    PLAYING = 3
    BUFFERING = 4


class MediaRemoteCommand(enum.IntEnum):
    NONE = 0
    PLAY = 1
    PAUSE = 2
    TOGGLE_PLAY_PAUSE = 3
    STOP = 4
    NEXT_TRACK = 5
    PREVIOUS_TRACK = 6
    SEEK_FORWARD = 7
    SEEK_BACKWARD = 8
    SEEK_TO = 9


@dataclass
class NowPlayingMetadata:
    title: str = ""
    artist: str = ""
    album: str = ""
    duration_seconds: float = 0.0
    elapsed_seconds: float = 0.0
    playback_rate: float = 0.0
    artwork: _image.Image | None = None

    @classmethod
    def _from_c(cls, raw: _C.native_now_playing_metadata_t) -> NowPlayingMetadata:
        return cls(
            _rt.decode(raw.title),
            _rt.decode(raw.artist),
            _rt.decode(raw.album),
            raw.duration_seconds,
            raw.elapsed_seconds,
            raw.playback_rate,
            _image.Image._owned(_rt.retain_handle(raw.artwork)),
        )

    def _to_c(self) -> _C.native_now_playing_metadata_t:
        raw = _C.native_now_playing_metadata_t()
        raw.title = _rt.encode(self.title)
        raw.artist = _rt.encode(self.artist)
        raw.album = _rt.encode(self.album)
        raw.duration_seconds = self.duration_seconds
        raw.elapsed_seconds = self.elapsed_seconds
        raw.playback_rate = self.playback_rate
        raw.artwork = _rt.handle_of(self.artwork)
        return raw


@dataclass(frozen=True)
class MediaSessionEvent:
    """Base of every MediaSessionEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_media_session_event_t) -> MediaSessionEvent | None:
        if raw.type == 0:
            return MediaRemoteCommandEvent(
                _rt.to_enum(MediaRemoteCommand, raw.data.media_remote_command.command),
                raw.data.media_remote_command.seek_position_seconds,
            )
        return None


@dataclass(frozen=True)
class MediaRemoteCommandEvent(MediaSessionEvent):
    command: MediaRemoteCommand
    seek_position_seconds: float


class MediaSession:
    """The process-wide MediaSession; every member is static."""

    def __init__(self) -> None:
        raise TypeError("MediaSession is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_media_session_is_supported()
        return raw

    @staticmethod
    def set_metadata(metadata: NowPlayingMetadata) -> None:
        _C.native_media_session_set_metadata(metadata._to_c())

    @staticmethod
    def set_playback_state(state: MediaPlaybackState) -> None:
        _C.native_media_session_set_playback_state(int(state))

    @staticmethod
    def get_playback_state() -> MediaPlaybackState:
        raw = _C.native_media_session_get_playback_state()
        return _rt.to_enum(MediaPlaybackState, raw)

    @staticmethod
    def set_command_enabled(command: MediaRemoteCommand, is_enabled: bool) -> None:
        _C.native_media_session_set_command_enabled(int(command), is_enabled)

    @staticmethod
    def is_command_enabled(command: MediaRemoteCommand) -> bool:
        raw = _C.native_media_session_is_command_enabled(int(command))
        return raw

    @staticmethod
    def set_active(is_active: bool) -> bool:
        raw = _C.native_media_session_set_active(is_active)
        return raw

    @staticmethod
    def is_active() -> bool:
        raw = _C.native_media_session_is_active()
        return raw

    @staticmethod
    def clear() -> None:
        _C.native_media_session_clear()

    @staticmethod
    def add_listener(callback: Callable[[MediaSessionEvent], None]) -> int:
        """Calls `callback` with every MediaSessionEvent this MediaSession emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = MediaSessionEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_media_session_add_listener,
            _C.native_media_session_event_callback_t,
            trampoline,
        )

    @staticmethod
    def remove_listener(listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_media_session_remove_listener, listener_id)
