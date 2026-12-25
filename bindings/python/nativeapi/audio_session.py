# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from audio_session.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass

from . import _capi as _C
from . import _runtime as _rt


class AudioSessionCategory(enum.IntEnum):
    AMBIENT = 0
    PLAYBACK = 1
    RECORD = 2
    PLAY_AND_RECORD = 3
    VOICE_PROMPT = 4


class AudioRoute(enum.IntEnum):
    UNKNOWN = 0
    BUILT_IN_EARPIECE = 1
    BUILT_IN_SPEAKER = 2
    WIRED_HEADSET = 3
    BLUETOOTH = 4
    USB = 5
    EXTERNAL = 6


class AudioInterruptionType(enum.IntEnum):
    ENDED = 0
    BEGAN = 1


class AudioRouteChangeReason(enum.IntEnum):
    UNKNOWN = 0
    NEW_DEVICE_AVAILABLE = 1
    OLD_DEVICE_UNAVAILABLE = 2
    CATEGORY_CHANGE = 3
    OVERRIDE = 4


@dataclass(frozen=True)
class AudioSessionEvent:
    """Base of every AudioSessionEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_audio_session_event_t) -> AudioSessionEvent | None:
        if raw.type == 0:
            data = raw.data.interrupted
            return AudioSessionInterruptedEvent(
                _rt.to_enum(AudioInterruptionType, data.interruption_type),
                bool(data.should_resume),
            )
        if raw.type == 1:
            return AudioSessionRouteChangedEvent(
                _rt.to_enum(AudioRouteChangeReason, raw.data.route_changed.reason),
                _rt.to_enum(AudioRoute, raw.data.route_changed.current_route),
            )
        return None


@dataclass(frozen=True)
class AudioSessionInterruptedEvent(AudioSessionEvent):
    interruption_type: AudioInterruptionType
    should_resume: bool


@dataclass(frozen=True)
class AudioSessionRouteChangedEvent(AudioSessionEvent):
    reason: AudioRouteChangeReason
    current_route: AudioRoute


class AudioSession:
    """The process-wide AudioSession; every member is static."""

    def __init__(self) -> None:
        raise TypeError("AudioSession is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_audio_session_is_supported()
        return raw

    @staticmethod
    def configure(category: AudioSessionCategory, duck_others: bool) -> bool:
        raw = _C.native_audio_session_configure(int(category), duck_others)
        return raw

    @staticmethod
    def get_category() -> AudioSessionCategory:
        raw = _C.native_audio_session_get_category()
        return _rt.to_enum(AudioSessionCategory, raw)

    @staticmethod
    def set_active(is_active: bool) -> bool:
        raw = _C.native_audio_session_set_active(is_active)
        return raw

    @staticmethod
    def is_active() -> bool:
        raw = _C.native_audio_session_is_active()
        return raw

    @staticmethod
    def set_speakerphone_on(is_speakerphone_on: bool) -> bool:
        raw = _C.native_audio_session_set_speakerphone_on(is_speakerphone_on)
        return raw

    @staticmethod
    def is_speakerphone_on() -> bool:
        raw = _C.native_audio_session_is_speakerphone_on()
        return raw

    @staticmethod
    def get_current_route() -> AudioRoute:
        raw = _C.native_audio_session_get_current_route()
        return _rt.to_enum(AudioRoute, raw)

    @staticmethod
    def add_listener(callback: Callable[[AudioSessionEvent], None]) -> int:
        """Calls `callback` with every AudioSessionEvent this AudioSession emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = AudioSessionEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_audio_session_add_listener,
            _C.native_audio_session_event_callback_t,
            trampoline,
        )

    @staticmethod
    def remove_listener(listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_audio_session_remove_listener, listener_id)
