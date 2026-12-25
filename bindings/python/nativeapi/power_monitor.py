# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from power_monitor.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass

from . import _capi as _C
from . import _runtime as _rt


class BatteryState(enum.IntEnum):
    UNKNOWN = 0
    UNPLUGGED = 1
    CHARGING = 2
    FULL = 3
    NO_BATTERY = 4


class ThermalState(enum.IntEnum):
    UNKNOWN = 0
    NOMINAL = 1
    FAIR = 2
    SERIOUS = 3
    CRITICAL = 4


@dataclass(frozen=True)
class PowerEvent:
    """Base of every PowerEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_power_event_t) -> PowerEvent | None:
        if raw.type == 0:
            return PowerBatteryChangedEvent(
                raw.data.battery_changed.battery_level,
                _rt.to_enum(BatteryState, raw.data.battery_changed.battery_state),
            )
        if raw.type == 1:
            return PowerSaveModeChangedEvent(bool(raw.data.save_mode_changed.is_power_save_mode))
        if raw.type == 2:
            return PowerThermalStateChangedEvent(
                _rt.to_enum(ThermalState, raw.data.thermal_state_changed.thermal_state),
            )
        if raw.type == 3:
            return SystemSuspendedEvent()
        if raw.type == 4:
            return SystemResumedEvent()
        return None


@dataclass(frozen=True)
class PowerBatteryChangedEvent(PowerEvent):
    battery_level: int
    battery_state: BatteryState


@dataclass(frozen=True)
class PowerSaveModeChangedEvent(PowerEvent):
    is_power_save_mode: bool


@dataclass(frozen=True)
class PowerThermalStateChangedEvent(PowerEvent):
    thermal_state: ThermalState


@dataclass(frozen=True)
class SystemSuspendedEvent(PowerEvent):
    pass


@dataclass(frozen=True)
class SystemResumedEvent(PowerEvent):
    pass


class PowerMonitor:
    """The process-wide PowerMonitor; every member is static."""

    def __init__(self) -> None:
        raise TypeError("PowerMonitor is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_power_monitor_is_supported()
        return raw

    @staticmethod
    def get_battery_level() -> int:
        raw = _C.native_power_monitor_get_battery_level()
        return raw

    @staticmethod
    def get_battery_state() -> BatteryState:
        raw = _C.native_power_monitor_get_battery_state()
        return _rt.to_enum(BatteryState, raw)

    @staticmethod
    def is_power_save_mode() -> bool:
        raw = _C.native_power_monitor_is_power_save_mode()
        return raw

    @staticmethod
    def get_thermal_state() -> ThermalState:
        raw = _C.native_power_monitor_get_thermal_state()
        return _rt.to_enum(ThermalState, raw)

    @staticmethod
    def add_listener(callback: Callable[[PowerEvent], None]) -> int:
        """Calls `callback` with every PowerEvent this PowerMonitor emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = PowerEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(_C.native_power_monitor_add_listener, _C.native_power_event_callback_t, trampoline)

    @staticmethod
    def remove_listener(listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_power_monitor_remove_listener, listener_id)
