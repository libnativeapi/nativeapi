# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from speech_synthesizer.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass

from . import _capi as _C
from . import _runtime as _rt


class SpeechSynthesizerState(enum.IntEnum):
    IDLE = 0
    SPEAKING = 1
    PAUSED = 2


@dataclass
class SpeechSynthesisOptions:
    language: str = ""
    voice_id: str = ""
    rate: float = 0.0
    pitch: float = 0.0
    volume: float = 0.0

    @classmethod
    def _from_c(
        cls,
        raw: _C.native_speech_synthesis_options_t,
    ) -> SpeechSynthesisOptions:
        return cls(_rt.decode(raw.language), _rt.decode(raw.voice_id), raw.rate, raw.pitch, raw.volume)

    def _to_c(self) -> _C.native_speech_synthesis_options_t:
        raw = _C.native_speech_synthesis_options_t()
        raw.language = _rt.encode(self.language)
        raw.voice_id = _rt.encode(self.voice_id)
        raw.rate = self.rate
        raw.pitch = self.pitch
        raw.volume = self.volume
        return raw


@dataclass(frozen=True)
class SpeechSynthesizerEvent:
    """Base of every SpeechSynthesizerEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(
        raw: _C.native_speech_synthesizer_event_t,
    ) -> SpeechSynthesizerEvent | None:
        if raw.type == 0:
            return SpeechSynthesizerStateChangedEvent(_rt.to_enum(SpeechSynthesizerState, raw.data.state_changed.state))
        if raw.type == 1:
            return SpeechSynthesizerCompletedEvent()
        if raw.type == 2:
            return SpeechSynthesizerCancelledEvent()
        if raw.type == 3:
            return SpeechSynthesizerFailedEvent(_rt.decode(raw.data.failed.message))
        return None


@dataclass(frozen=True)
class SpeechSynthesizerStateChangedEvent(SpeechSynthesizerEvent):
    state: SpeechSynthesizerState


@dataclass(frozen=True)
class SpeechSynthesizerCompletedEvent(SpeechSynthesizerEvent):
    pass


@dataclass(frozen=True)
class SpeechSynthesizerCancelledEvent(SpeechSynthesizerEvent):
    pass


@dataclass(frozen=True)
class SpeechSynthesizerFailedEvent(SpeechSynthesizerEvent):
    message: str


class SpeechVoice(_rt.NativeObject):
    """Owned reference to a native SpeechVoice.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_speech_voice_free)

    @property
    def id(self) -> str:
        raw = _C.native_speech_voice_get_id(self._handle)
        return _rt.take_str(raw)

    @property
    def name(self) -> str:
        raw = _C.native_speech_voice_get_name(self._handle)
        return _rt.take_str(raw)

    @property
    def language(self) -> str:
        raw = _C.native_speech_voice_get_language(self._handle)
        return _rt.take_str(raw)


class SpeechSynthesizer(_rt.NativeObject):
    """Owned reference to a native SpeechSynthesizer.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_speech_synthesizer_free)

    def __init__(self) -> None:
        handle = _C.native_speech_synthesizer_create()
        if not handle:
            raise _rt.NativeApiError("failed to create a SpeechSynthesizer")
        self._adopt(handle)

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_speech_synthesizer_is_supported()
        return raw

    def speak(self, text: str, options: SpeechSynthesisOptions) -> bool:
        raw = _C.native_speech_synthesizer_speak(self._handle, _rt.encode(text), options._to_c())
        return raw

    def stop(self) -> bool:
        raw = _C.native_speech_synthesizer_stop(self._handle)
        return raw

    def pause(self) -> bool:
        raw = _C.native_speech_synthesizer_pause(self._handle)
        return raw

    def resume(self) -> bool:
        raw = _C.native_speech_synthesizer_resume(self._handle)
        return raw

    @property
    def is_speaking(self) -> bool:
        raw = _C.native_speech_synthesizer_is_speaking(self._handle)
        return raw

    @property
    def is_paused(self) -> bool:
        raw = _C.native_speech_synthesizer_is_paused(self._handle)
        return raw

    @property
    def state(self) -> SpeechSynthesizerState:
        raw = _C.native_speech_synthesizer_get_state(self._handle)
        return _rt.to_enum(SpeechSynthesizerState, raw)

    @property
    def available_voices(self) -> list[SpeechVoice]:
        raw = _C.native_speech_synthesizer_get_available_voices(self._handle)
        return _rt.take_handles(raw, raw.speech_voices, SpeechVoice, _C.native_speech_voice_list_release)

    def add_listener(self, callback: Callable[[SpeechSynthesizerEvent], None]) -> int:
        """Calls `callback` with every SpeechSynthesizerEvent
        this SpeechSynthesizer emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = SpeechSynthesizerEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_speech_synthesizer_add_listener,
            _C.native_speech_synthesizer_event_callback_t,
            trampoline,
            self._handle,
        )

    def remove_listener(self, listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_speech_synthesizer_remove_listener, listener_id, self._handle)
