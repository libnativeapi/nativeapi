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


class DesktopEnvironment(enum.IntEnum):
    UNKNOWN = 0
    GNOME = 1
    KDE = 2
    UBUNTU = 3
    HYPRLAND = 4
    OMARCHY = 5
    XFCE = 6
    CINNAMON = 7
    MATE = 8
    LXQT = 9
    UNITY = 10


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
    def get_desktop_environment() -> DesktopEnvironment:
        raw = _C.native_device_info_get_desktop_environment()
        return _rt.to_enum(DesktopEnvironment, raw)

    @staticmethod
    def resolve_desktop_environment(
        environment: list[str],
        os_name: str,
    ) -> DesktopEnvironment:
        raw = _C.native_device_info_resolve_desktop_environment(_rt.str_list(environment), _rt.encode(os_name))
        return _rt.to_enum(DesktopEnvironment, raw)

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
