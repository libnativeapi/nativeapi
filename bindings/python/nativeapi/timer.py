# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from timer.h."""

from __future__ import annotations

from collections.abc import Callable
from dataclasses import dataclass

from . import _capi as _C
from . import _runtime as _rt

TimerId = int

FrameClockId = int


@dataclass(frozen=True)
class TimerEvent:
    """Base of every TimerEvent; listeners receive one of its subclasses."""

    timer_id: TimerId

    @staticmethod
    def _from_c(raw: _C.native_timer_event_t) -> TimerEvent | None:
        if raw.type == 0:
            return TimerTickEvent(raw.timer_id)
        return None


@dataclass(frozen=True)
class TimerTickEvent(TimerEvent):
    pass


@dataclass(frozen=True)
class FrameClockEvent:
    """Base of every FrameClockEvent; listeners receive one of its subclasses."""

    frame_clock_id: FrameClockId
    frame_count: int
    delta_seconds: float

    @staticmethod
    def _from_c(raw: _C.native_frame_clock_event_t) -> FrameClockEvent | None:
        if raw.type == 0:
            return FrameClockTickEvent(raw.frame_clock_id, raw.frame_count, raw.delta_seconds)
        return None


@dataclass(frozen=True)
class FrameClockTickEvent(FrameClockEvent):
    pass


class Timer(_rt.NativeObject):
    """Owned reference to a native Timer.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_timer_free)

    def __init__(self) -> None:
        handle = _C.native_timer_create()
        if not handle:
            raise _rt.NativeApiError("failed to create a Timer")
        self._adopt(handle)

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_timer_is_supported()
        return raw

    @property
    def id(self) -> TimerId:
        raw = _C.native_timer_get_id(self._handle)
        return raw

    def set_interval(self, interval_ms: float) -> None:
        _C.native_timer_set_interval(self._handle, interval_ms)

    @property
    def interval(self) -> float:
        raw = _C.native_timer_get_interval(self._handle)
        return raw

    def set_repeating(self, is_repeating: bool) -> bool:
        raw = _C.native_timer_set_repeating(self._handle, is_repeating)
        return raw

    @property
    def is_repeating(self) -> bool:
        raw = _C.native_timer_is_repeating(self._handle)
        return raw

    def start(self) -> bool:
        raw = _C.native_timer_start(self._handle)
        return raw

    def stop(self) -> bool:
        raw = _C.native_timer_stop(self._handle)
        return raw

    @property
    def is_active(self) -> bool:
        raw = _C.native_timer_is_active(self._handle)
        return raw

    @interval.setter
    def interval(self, value: float) -> None:
        self.set_interval(value)

    def add_listener(self, callback: Callable[[TimerEvent], None]) -> int:
        """Calls `callback` with every TimerEvent this Timer emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = TimerEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_timer_add_listener,
            _C.native_timer_event_callback_t,
            trampoline,
            self._handle,
        )

    def remove_listener(self, listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_timer_remove_listener, listener_id, self._handle)


class FrameClock(_rt.NativeObject):
    """Owned reference to a native FrameClock.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_frame_clock_free)

    def __init__(self) -> None:
        handle = _C.native_frame_clock_create()
        if not handle:
            raise _rt.NativeApiError("failed to create a FrameClock")
        self._adopt(handle)

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_frame_clock_is_supported()
        return raw

    @property
    def id(self) -> FrameClockId:
        raw = _C.native_frame_clock_get_id(self._handle)
        return raw

    def set_frame_rate(self, frame_rate: float) -> bool:
        raw = _C.native_frame_clock_set_frame_rate(self._handle, frame_rate)
        return raw

    @property
    def frame_rate(self) -> float:
        raw = _C.native_frame_clock_get_frame_rate(self._handle)
        return raw

    @property
    def interval(self) -> float:
        raw = _C.native_frame_clock_get_interval(self._handle)
        return raw

    def start(self) -> bool:
        raw = _C.native_frame_clock_start(self._handle)
        return raw

    def stop(self) -> bool:
        raw = _C.native_frame_clock_stop(self._handle)
        return raw

    @property
    def is_active(self) -> bool:
        raw = _C.native_frame_clock_is_active(self._handle)
        return raw

    def add_listener(self, callback: Callable[[FrameClockEvent], None]) -> int:
        """Calls `callback` with every FrameClockEvent this FrameClock emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = FrameClockEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_frame_clock_add_listener,
            _C.native_frame_clock_event_callback_t,
            trampoline,
            self._handle,
        )

    def remove_listener(self, listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_frame_clock_remove_listener, listener_id, self._handle)
