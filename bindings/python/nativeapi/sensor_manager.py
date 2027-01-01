# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from sensor_manager.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass

from . import _capi as _C
from . import _runtime as _rt


class SensorType(enum.IntEnum):
    UNKNOWN = 0
    ACCELEROMETER = 1
    USER_ACCELEROMETER = 2
    GYROSCOPE = 3
    MAGNETOMETER = 4
    PROXIMITY = 5
    AMBIENT_LIGHT = 6
    BAROMETER = 7
    STEP_COUNTER = 8


class SensorSamplingRate(enum.IntEnum):
    NORMAL = 0
    UI = 1
    GAME = 2
    FASTEST = 3


@dataclass(frozen=True)
class SensorEvent:
    """Base of every SensorEvent; listeners receive one of its subclasses."""

    sensor_type: SensorType
    sensor_timestamp_ns: int

    @staticmethod
    def _from_c(raw: _C.native_sensor_event_t) -> SensorEvent | None:
        if raw.type == 0:
            return SensorVectorEvent(
                _rt.to_enum(SensorType, raw.sensor_type),
                raw.sensor_timestamp_ns,
                raw.data.vector.x,
                raw.data.vector.y,
                raw.data.vector.z,
            )
        if raw.type == 1:
            return SensorProximityEvent(
                _rt.to_enum(SensorType, raw.sensor_type),
                raw.sensor_timestamp_ns,
                bool(raw.data.proximity.is_near),
                raw.data.proximity.distance_cm,
            )
        if raw.type == 2:
            return SensorScalarEvent(
                _rt.to_enum(SensorType, raw.sensor_type),
                raw.sensor_timestamp_ns,
                raw.data.scalar.value,
            )
        return None


@dataclass(frozen=True)
class SensorVectorEvent(SensorEvent):
    x: float
    y: float
    z: float


@dataclass(frozen=True)
class SensorProximityEvent(SensorEvent):
    is_near: bool
    distance_cm: float


@dataclass(frozen=True)
class SensorScalarEvent(SensorEvent):
    value: float


class SensorManager:
    """The process-wide SensorManager; every member is static."""

    def __init__(self) -> None:
        raise TypeError("SensorManager is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_sensor_manager_is_supported()
        return raw

    @staticmethod
    def is_sensor_available(type: SensorType) -> bool:
        raw = _C.native_sensor_manager_is_sensor_available(int(type))
        return raw

    @staticmethod
    def start_sensor(type: SensorType, rate: SensorSamplingRate) -> bool:
        raw = _C.native_sensor_manager_start_sensor(int(type), int(rate))
        return raw

    @staticmethod
    def stop_sensor(type: SensorType) -> bool:
        raw = _C.native_sensor_manager_stop_sensor(int(type))
        return raw

    @staticmethod
    def stop_all_sensors() -> None:
        _C.native_sensor_manager_stop_all_sensors()

    @staticmethod
    def is_sensor_active(type: SensorType) -> bool:
        raw = _C.native_sensor_manager_is_sensor_active(int(type))
        return raw

    @staticmethod
    def set_proximity_screen_off_enabled(is_enabled: bool) -> bool:
        raw = _C.native_sensor_manager_set_proximity_screen_off_enabled(is_enabled)
        return raw

    @staticmethod
    def is_proximity_screen_off_enabled() -> bool:
        raw = _C.native_sensor_manager_is_proximity_screen_off_enabled()
        return raw

    @staticmethod
    def add_listener(callback: Callable[[SensorEvent], None]) -> int:
        """Calls `callback` with every SensorEvent this SensorManager emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = SensorEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(_C.native_sensor_manager_add_listener, _C.native_sensor_event_callback_t, trampoline)

    @staticmethod
    def remove_listener(listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_sensor_manager_remove_listener, listener_id)
