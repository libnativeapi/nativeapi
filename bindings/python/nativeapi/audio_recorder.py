# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from audio_recorder.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt


class AudioRecordFormat(enum.IntEnum):
    AAC_M4A = 0
    WAV_PCM16 = 1
    OPUS_OGG = 2


class AudioRecorderState(enum.IntEnum):
    IDLE = 0
    RECORDING = 1
    PAUSED = 2
    STOPPING = 3
    ERROR = 4


@dataclass
class AudioFileRecordOptions:
    output_path: str = ""
    format: AudioRecordFormat = field(default_factory=lambda: AudioRecordFormat.AAC_M4A)
    sample_rate: int = 0
    channels: int = 0
    bit_rate: int = 0
    meter_interval_ms: int = 0

    @classmethod
    def _from_c(
        cls,
        raw: _C.native_audio_file_record_options_t,
    ) -> AudioFileRecordOptions:
        return cls(
            _rt.decode(raw.output_path),
            _rt.to_enum(AudioRecordFormat, raw.format),
            raw.sample_rate,
            raw.channels,
            raw.bit_rate,
            raw.meter_interval_ms,
        )

    def _to_c(self) -> _C.native_audio_file_record_options_t:
        raw = _C.native_audio_file_record_options_t()
        raw.output_path = _rt.encode(self.output_path)
        raw.format = int(self.format)
        raw.sample_rate = self.sample_rate
        raw.channels = self.channels
        raw.bit_rate = self.bit_rate
        raw.meter_interval_ms = self.meter_interval_ms
        return raw


@dataclass
class AudioStreamRecordOptions:
    sample_rate: int = 0
    channels: int = 0
    frame_duration_ms: int = 0
    meter_interval_ms: int = 0

    @classmethod
    def _from_c(
        cls,
        raw: _C.native_audio_stream_record_options_t,
    ) -> AudioStreamRecordOptions:
        return cls(raw.sample_rate, raw.channels, raw.frame_duration_ms, raw.meter_interval_ms)

    def _to_c(self) -> _C.native_audio_stream_record_options_t:
        raw = _C.native_audio_stream_record_options_t()
        raw.sample_rate = self.sample_rate
        raw.channels = self.channels
        raw.frame_duration_ms = self.frame_duration_ms
        raw.meter_interval_ms = self.meter_interval_ms
        return raw


@dataclass(frozen=True)
class AudioRecorderEvent:
    """Base of every AudioRecorderEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_audio_recorder_event_t) -> AudioRecorderEvent | None:
        if raw.type == 0:
            return AudioRecorderStartedEvent()
        if raw.type == 1:
            return AudioRecorderSamplesEvent(
                _rt.decode(raw.data.samples.pcm_base64),
                raw.data.samples.sample_rate,
                raw.data.samples.channels,
                raw.data.samples.frame_count,
            )
        if raw.type == 2:
            return AudioRecorderMeterEvent(raw.data.meter.peak_decibels, raw.data.meter.rms_decibels)
        if raw.type == 3:
            return AudioRecorderCompletedEvent(_rt.decode(raw.data.completed.file_path), raw.data.completed.duration)
        if raw.type == 4:
            return AudioRecorderCancelledEvent()
        if raw.type == 5:
            return AudioRecorderFailedEvent(_rt.decode(raw.data.failed.message))
        return None


@dataclass(frozen=True)
class AudioRecorderStartedEvent(AudioRecorderEvent):
    pass


@dataclass(frozen=True)
class AudioRecorderSamplesEvent(AudioRecorderEvent):
    pcm_base64: str
    sample_rate: int
    channels: int
    frame_count: int


@dataclass(frozen=True)
class AudioRecorderMeterEvent(AudioRecorderEvent):
    peak_decibels: float
    rms_decibels: float


@dataclass(frozen=True)
class AudioRecorderCompletedEvent(AudioRecorderEvent):
    file_path: str
    duration: float


@dataclass(frozen=True)
class AudioRecorderCancelledEvent(AudioRecorderEvent):
    pass


@dataclass(frozen=True)
class AudioRecorderFailedEvent(AudioRecorderEvent):
    message: str


class AudioRecorder(_rt.NativeObject):
    """Owned reference to a native AudioRecorder.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_audio_recorder_free)

    def __init__(self) -> None:
        handle = _C.native_audio_recorder_create()
        if not handle:
            raise _rt.NativeApiError("failed to create a AudioRecorder")
        self._adopt(handle)

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_audio_recorder_is_supported()
        return raw

    @staticmethod
    def is_format_supported(format: AudioRecordFormat) -> bool:
        raw = _C.native_audio_recorder_is_format_supported(int(format))
        return raw

    def start_to_file(self, options: AudioFileRecordOptions) -> bool:
        raw = _C.native_audio_recorder_start_to_file(self._handle, options._to_c())
        return raw

    def start_stream(self, options: AudioStreamRecordOptions) -> bool:
        raw = _C.native_audio_recorder_start_stream(self._handle, options._to_c())
        return raw

    def pause(self) -> bool:
        raw = _C.native_audio_recorder_pause(self._handle)
        return raw

    def resume(self) -> bool:
        raw = _C.native_audio_recorder_resume(self._handle)
        return raw

    def stop(self) -> bool:
        raw = _C.native_audio_recorder_stop(self._handle)
        return raw

    def cancel(self) -> bool:
        raw = _C.native_audio_recorder_cancel(self._handle)
        return raw

    @property
    def state(self) -> AudioRecorderState:
        raw = _C.native_audio_recorder_get_state(self._handle)
        return _rt.to_enum(AudioRecorderState, raw)

    @property
    def is_active(self) -> bool:
        raw = _C.native_audio_recorder_is_active(self._handle)
        return raw

    @property
    def duration(self) -> float:
        raw = _C.native_audio_recorder_get_duration(self._handle)
        return raw

    def add_listener(self, callback: Callable[[AudioRecorderEvent], None]) -> int:
        """Calls `callback` with every AudioRecorderEvent this AudioRecorder emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = AudioRecorderEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_audio_recorder_add_listener,
            _C.native_audio_recorder_event_callback_t,
            trampoline,
            self._handle,
        )

    def remove_listener(self, listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_audio_recorder_remove_listener, listener_id, self._handle)
