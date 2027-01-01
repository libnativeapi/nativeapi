# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from audio_capturer.h."""

from __future__ import annotations

from collections.abc import Callable
from dataclasses import dataclass

from . import _capi as _C
from . import _runtime as _rt
from . import application as _application


@dataclass
class AudioCaptureOptions:
    process_id: int = 0
    application_identifier: str = ""
    exclude_own_audio: bool = False
    sample_rate: int = 0
    channel_count: int = 0
    deliver_on_audio_thread: bool = False

    @classmethod
    def _from_c(cls, raw: _C.native_audio_capture_options_t) -> AudioCaptureOptions:
        return cls(
            raw.process_id,
            _rt.decode(raw.application_identifier),
            bool(raw.exclude_own_audio),
            raw.sample_rate,
            raw.channel_count,
            bool(raw.deliver_on_audio_thread),
        )

    def _to_c(self) -> _C.native_audio_capture_options_t:
        raw = _C.native_audio_capture_options_t()
        raw.process_id = self.process_id
        raw.application_identifier = _rt.encode(self.application_identifier)
        raw.exclude_own_audio = self.exclude_own_audio
        raw.sample_rate = self.sample_rate
        raw.channel_count = self.channel_count
        raw.deliver_on_audio_thread = self.deliver_on_audio_thread
        return raw


@dataclass(frozen=True)
class AudioCaptureEvent:
    """Base of every AudioCaptureEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_audio_capture_event_t) -> AudioCaptureEvent | None:
        if raw.type == 0:
            return AudioCaptureSamplesEvent(_rt.decode(raw.data.samples.pcm_base64))
        if raw.type == 1:
            return AudioCaptureStoppedEvent(_rt.decode(raw.data.stopped.message))
        return None


@dataclass(frozen=True)
class AudioCaptureSamplesEvent(AudioCaptureEvent):
    pcm_base64: str


@dataclass(frozen=True)
class AudioCaptureStoppedEvent(AudioCaptureEvent):
    message: str


class AudioCapturer(_rt.NativeObject):
    """Owned reference to a native AudioCapturer.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_audio_capturer_free)

    def __init__(self) -> None:
        handle = _C.native_audio_capturer_create()
        if not handle:
            raise _rt.NativeApiError("failed to create a AudioCapturer")
        self._adopt(handle)

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_audio_capturer_is_supported()
        return raw

    @staticmethod
    def is_application_capture_supported() -> bool:
        raw = _C.native_audio_capturer_is_application_capture_supported()
        return raw

    @staticmethod
    def is_own_audio_exclusion_supported() -> bool:
        raw = _C.native_audio_capturer_is_own_audio_exclusion_supported()
        return raw

    @staticmethod
    def get_running_applications() -> list[_application.RunningApplication]:
        raw = _C.native_audio_capturer_get_running_applications()
        return _rt.take_handles(
            raw,
            raw.running_applications,
            _application.RunningApplication,
            _C.native_running_application_list_release,
        )

    def set_pcm_callback(self, callback: Callable[[bytes], None]) -> bool:
        native_callback = _rt.make_callback(
            _C.native_callback_std_vector_uint8_t_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    _rt.read_bytes(a0)
                ),
            ),
        )
        raw = _C.native_audio_capturer_set_pcm_callback(
            self._handle,
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
        return raw

    def clear_pcm_callback(self) -> bool:
        raw = _C.native_audio_capturer_clear_pcm_callback(self._handle)
        return raw

    def start(self, process_id: int, exclude_own_audio: bool) -> bool:
        raw = _C.native_audio_capturer_start(self._handle, process_id, exclude_own_audio)
        return raw

    def start_with_options(self, options: AudioCaptureOptions) -> bool:
        raw = _C.native_audio_capturer_start_with_options(self._handle, options._to_c())
        return raw

    def pause(self) -> bool:
        raw = _C.native_audio_capturer_pause(self._handle)
        return raw

    def resume(self) -> bool:
        raw = _C.native_audio_capturer_resume(self._handle)
        return raw

    def stop(self) -> bool:
        raw = _C.native_audio_capturer_stop(self._handle)
        return raw

    @property
    def is_active(self) -> bool:
        raw = _C.native_audio_capturer_is_active(self._handle)
        return raw

    @property
    def is_paused(self) -> bool:
        raw = _C.native_audio_capturer_is_paused(self._handle)
        return raw

    @property
    def sample_rate(self) -> int:
        raw = _C.native_audio_capturer_get_sample_rate(self._handle)
        return raw

    @property
    def channel_count(self) -> int:
        raw = _C.native_audio_capturer_get_channel_count(self._handle)
        return raw

    def add_listener(self, callback: Callable[[AudioCaptureEvent], None]) -> int:
        """Calls `callback` with every AudioCaptureEvent this AudioCapturer emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = AudioCaptureEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_audio_capturer_add_listener,
            _C.native_audio_capture_event_callback_t,
            trampoline,
            self._handle,
        )

    def remove_listener(self, listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_audio_capturer_remove_listener, listener_id, self._handle)
