# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from speech_recognizer.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt


class SpeechAuthorizationStatus(enum.IntEnum):
    NOT_DETERMINED = 0
    AUTHORIZED = 1
    DENIED = 2
    UNAVAILABLE = 3


class SpeechRecognizerErrorCode(enum.IntEnum):
    NONE = 0
    MICROPHONE_PERMISSION_DENIED = 1
    SPEECH_PERMISSION_DENIED = 2
    UNSUPPORTED_PLATFORM = 3
    LANGUAGE_UNSUPPORTED = 4
    RECOGNIZER_UNAVAILABLE = 5
    AUDIO_INPUT_UNAVAILABLE = 6
    START_FAILED = 7
    INTERRUPTED = 8
    RECOGNITION_FAILED = 9


@dataclass
class SpeechAuthorizationResult:
    status: SpeechAuthorizationStatus = (
        field(default_factory=lambda: SpeechAuthorizationStatus.NOT_DETERMINED)
    )

    @classmethod
    def _from_c(
        cls,
        raw: _C.native_speech_authorization_result_t,
    ) -> SpeechAuthorizationResult:
        return cls(_rt.to_enum(SpeechAuthorizationStatus, raw.status))

    def _to_c(self) -> _C.native_speech_authorization_result_t:
        raw = _C.native_speech_authorization_result_t()
        raw.status = int(self.status)
        return raw


@dataclass
class SpeechRecognitionOptions:
    language: str = ""
    report_partial_results: bool = False
    enable_audio_level: bool = False

    @classmethod
    def _from_c(
        cls,
        raw: _C.native_speech_recognition_options_t,
    ) -> SpeechRecognitionOptions:
        return cls(_rt.decode(raw.language), bool(raw.report_partial_results), bool(raw.enable_audio_level))

    def _to_c(self) -> _C.native_speech_recognition_options_t:
        raw = _C.native_speech_recognition_options_t()
        raw.language = _rt.encode(self.language)
        raw.report_partial_results = self.report_partial_results
        raw.enable_audio_level = self.enable_audio_level
        return raw


@dataclass(frozen=True)
class SpeechRecognizerEvent:
    """Base of every SpeechRecognizerEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(
        raw: _C.native_speech_recognizer_event_t,
    ) -> SpeechRecognizerEvent | None:
        if raw.type == 0:
            return SpeechRecognitionPartialEvent(_rt.decode(raw.data.speech_recognition_partial.transcript))
        if raw.type == 1:
            return SpeechRecognitionFinalEvent(_rt.decode(raw.data.speech_recognition_final.transcript))
        if raw.type == 2:
            return SpeechRecognitionAudioLevelEvent(raw.data.speech_recognition_audio_level.level)
        if raw.type == 3:
            return SpeechRecognitionInterruptedEvent(
                _rt.decode(raw.data.speech_recognition_interrupted.partial_transcript),
            )
        if raw.type == 4:
            data = raw.data.speech_recognition_failed
            return SpeechRecognitionFailedEvent(
                _rt.to_enum(SpeechRecognizerErrorCode, data.error_code),
                _rt.decode(data.error_message),
                _rt.decode(data.partial_transcript),
            )
        return None


@dataclass(frozen=True)
class SpeechRecognitionPartialEvent(SpeechRecognizerEvent):
    transcript: str


@dataclass(frozen=True)
class SpeechRecognitionFinalEvent(SpeechRecognizerEvent):
    transcript: str


@dataclass(frozen=True)
class SpeechRecognitionAudioLevelEvent(SpeechRecognizerEvent):
    level: float


@dataclass(frozen=True)
class SpeechRecognitionInterruptedEvent(SpeechRecognizerEvent):
    partial_transcript: str


@dataclass(frozen=True)
class SpeechRecognitionFailedEvent(SpeechRecognizerEvent):
    error_code: SpeechRecognizerErrorCode
    error_message: str
    partial_transcript: str


class SpeechRecognizer(_rt.NativeObject):
    """Owned reference to a native SpeechRecognizer.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_speech_recognizer_free)

    def __init__(self) -> None:
        handle = _C.native_speech_recognizer_create()
        if not handle:
            raise _rt.NativeApiError("failed to create a SpeechRecognizer")
        self._adopt(handle)

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_speech_recognizer_is_supported()
        return raw

    @property
    def authorization_status(self) -> SpeechAuthorizationStatus:
        raw = _C.native_speech_recognizer_get_authorization_status(self._handle)
        return _rt.to_enum(SpeechAuthorizationStatus, raw)

    def request_authorization(
        self,
        callback: Callable[[SpeechAuthorizationResult], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_speech_authorization_result_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    SpeechAuthorizationResult._from_c(a0.contents) if a0 else SpeechAuthorizationResult()
                ),
            ),
        )
        _C.native_speech_recognizer_request_authorization(
            self._handle,
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    def start(self, options: SpeechRecognitionOptions) -> bool:
        raw = _C.native_speech_recognizer_start(self._handle, options._to_c())
        return raw

    def stop(self) -> None:
        _C.native_speech_recognizer_stop(self._handle)

    def cancel(self) -> None:
        _C.native_speech_recognizer_cancel(self._handle)

    @property
    def is_listening(self) -> bool:
        raw = _C.native_speech_recognizer_is_listening(self._handle)
        return raw

    @property
    def transcript(self) -> str:
        raw = _C.native_speech_recognizer_get_transcript(self._handle)
        return _rt.take_str(raw)

    @property
    def audio_level(self) -> float:
        raw = _C.native_speech_recognizer_get_audio_level(self._handle)
        return raw

    def add_listener(self, callback: Callable[[SpeechRecognizerEvent], None]) -> int:
        """Calls `callback` with every SpeechRecognizerEvent
        this SpeechRecognizer emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = SpeechRecognizerEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_speech_recognizer_add_listener,
            _C.native_speech_recognizer_event_callback_t,
            trampoline,
            self._handle,
        )

    def remove_listener(self, listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_speech_recognizer_remove_listener, listener_id, self._handle)
