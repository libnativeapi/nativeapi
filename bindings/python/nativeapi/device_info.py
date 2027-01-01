# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from device_info.h."""

from __future__ import annotations

import enum

from . import _capi as _C
from . import _runtime as _rt


class DeviceFormFactor(enum.IntEnum):
    UNKNOWN = 0
    DESKTOP = 1
    PHONE = 2
    TABLET = 3
    FOLDABLE = 4
    WEARABLE = 5
    TV = 6


class DeviceInfo:
    """The process-wide DeviceInfo; every member is static."""

    def __init__(self) -> None:
        raise TypeError("DeviceInfo is a singleton; call its static methods")

    @staticmethod
    def get_name() -> str:
        raw = _C.native_device_info_get_name()
        return _rt.take_str(raw)

    @staticmethod
    def get_model() -> str:
        raw = _C.native_device_info_get_model()
        return _rt.take_str(raw)

    @staticmethod
    def get_manufacturer() -> str:
        raw = _C.native_device_info_get_manufacturer()
        return _rt.take_str(raw)

    @staticmethod
    def get_os_name() -> str:
        raw = _C.native_device_info_get_os_name()
        return _rt.take_str(raw)

    @staticmethod
    def get_os_version() -> str:
        raw = _C.native_device_info_get_os_version()
        return _rt.take_str(raw)

    @staticmethod
    def get_os_api_level() -> int:
        raw = _C.native_device_info_get_os_api_level()
        return raw

    @staticmethod
    def get_form_factor() -> DeviceFormFactor:
        raw = _C.native_device_info_get_form_factor()
        return _rt.to_enum(DeviceFormFactor, raw)

    @staticmethod
    def is_touch_input_detection_supported() -> bool:
        raw = _C.native_device_info_is_touch_input_detection_supported()
        return raw

    @staticmethod
    def has_touch_input() -> bool:
        raw = _C.native_device_info_has_touch_input()
        return raw

    @staticmethod
    def get_kernel_version() -> str:
        raw = _C.native_device_info_get_kernel_version()
        return _rt.take_str(raw)

    @staticmethod
    def get_architecture() -> str:
        raw = _C.native_device_info_get_architecture()
        return _rt.take_str(raw)
