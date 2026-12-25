# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from haptics.h."""

from __future__ import annotations

import enum

from . import _capi as _C


class HapticImpactStyle(enum.IntEnum):
    MEDIUM = 0
    LIGHT = 1
    HEAVY = 2
    SOFT = 3
    RIGID = 4


class HapticNotificationType(enum.IntEnum):
    SUCCESS = 0
    WARNING = 1
    ERROR = 2


class Haptics:
    """The process-wide Haptics; every member is static."""

    def __init__(self) -> None:
        raise TypeError("Haptics is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_haptics_is_supported()
        return raw

    @staticmethod
    def is_custom_vibration_supported() -> bool:
        raw = _C.native_haptics_is_custom_vibration_supported()
        return raw

    @staticmethod
    def prepare() -> None:
        _C.native_haptics_prepare()

    @staticmethod
    def impact(style: HapticImpactStyle) -> bool:
        raw = _C.native_haptics_impact(int(style))
        return raw

    @staticmethod
    def notify(type: HapticNotificationType) -> bool:
        raw = _C.native_haptics_notify(int(type))
        return raw

    @staticmethod
    def selection_changed() -> bool:
        raw = _C.native_haptics_selection_changed()
        return raw

    @staticmethod
    def vibrate(duration_ms: int, intensity: float) -> bool:
        raw = _C.native_haptics_vibrate(duration_ms, intensity)
        return raw

    @staticmethod
    def cancel() -> None:
        _C.native_haptics_cancel()
