# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from audio_player.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass

from . import _capi as _C
from . import _runtime as _rt


class AudioPlayerState(enum.IntEnum):
    IDLE = 0
    LOADING = 1
    READY = 2
    PLAYING = 3
    PAUSED = 4
    COMPLETED = 5
    ERROR = 6


@dataclass(frozen=True)
class AudioPlayerEvent:
    """Base of every AudioPlayerEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_audio_player_event_t) -> AudioPlayerEvent | None:
        if raw.type == 0:
            return AudioPlayerStateChangedEvent(_rt.to_enum(AudioPlayerState, raw.data.state_changed.state))
        if raw.type == 1:
            return AudioPlayerCompletedEvent()
        if raw.type == 2:
            return AudioPlayerFailedEvent(_rt.decode(raw.data.failed.message))
        return None


@dataclass(frozen=True)
class AudioPlayerStateChangedEvent(AudioPlayerEvent):
    state: AudioPlayerState


@dataclass(frozen=True)
class AudioPlayerCompletedEvent(AudioPlayerEvent):
    pass


@dataclass(frozen=True)
class AudioPlayerFailedEvent(AudioPlayerEvent):
    message: str


class AudioPlayer(_rt.NativeObject):
    """Owned reference to a native AudioPlayer.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_audio_player_free)

    def __init__(self) -> None:
        handle = _C.native_audio_player_create()
        if not handle:
            raise _rt.NativeApiError("failed to create a AudioPlayer")
        self._adopt(handle)

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_audio_player_is_supported()
        return raw

    def set_source_file(self, file_path: str) -> bool:
        raw = _C.native_audio_player_set_source_file(self._handle, _rt.encode(file_path))
        return raw

    def set_source_url(self, url: str) -> bool:
        raw = _C.native_audio_player_set_source_url(self._handle, _rt.encode(url))
        return raw

    def play(self) -> bool:
        raw = _C.native_audio_player_play(self._handle)
        return raw

    def pause(self) -> bool:
        raw = _C.native_audio_player_pause(self._handle)
        return raw

    def stop(self) -> bool:
        raw = _C.native_audio_player_stop(self._handle)
        return raw

    def seek(self, position_seconds: float) -> bool:
        raw = _C.native_audio_player_seek(self._handle, position_seconds)
        return raw

    def set_volume(self, volume: float) -> None:
        _C.native_audio_player_set_volume(self._handle, volume)

    @property
    def volume(self) -> float:
        raw = _C.native_audio_player_get_volume(self._handle)
        return raw

    def set_playback_rate(self, rate: float) -> bool:
        raw = _C.native_audio_player_set_playback_rate(self._handle, rate)
        return raw

    @property
    def playback_rate(self) -> float:
        raw = _C.native_audio_player_get_playback_rate(self._handle)
        return raw

    def set_looping(self, is_looping: bool) -> None:
        _C.native_audio_player_set_looping(self._handle, is_looping)

    @property
    def is_looping(self) -> bool:
        raw = _C.native_audio_player_is_looping(self._handle)
        return raw

    @property
    def duration(self) -> float:
        raw = _C.native_audio_player_get_duration(self._handle)
        return raw

    @property
    def position(self) -> float:
        raw = _C.native_audio_player_get_position(self._handle)
        return raw

    @property
    def state(self) -> AudioPlayerState:
        raw = _C.native_audio_player_get_state(self._handle)
        return _rt.to_enum(AudioPlayerState, raw)

    @property
    def is_playing(self) -> bool:
        raw = _C.native_audio_player_is_playing(self._handle)
        return raw

    @volume.setter
    def volume(self, value: float) -> None:
        self.set_volume(value)

    def add_listener(self, callback: Callable[[AudioPlayerEvent], None]) -> int:
        """Calls `callback` with every AudioPlayerEvent this AudioPlayer emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = AudioPlayerEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_audio_player_add_listener,
            _C.native_audio_player_event_callback_t,
            trampoline,
            self._handle,
        )

    def remove_listener(self, listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_audio_player_remove_listener, listener_id, self._handle)
