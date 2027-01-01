# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from permission_manager.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt


class Permission(enum.IntEnum):
    UNKNOWN = 0
    CAMERA = 1
    MICROPHONE = 2
    PHOTOS_READ = 3
    PHOTOS_ADD = 4
    AUDIO_MEDIA_READ = 5
    LOCATION_WHEN_IN_USE = 6
    LOCATION_ALWAYS = 7
    LOCATION_COARSE = 8
    NOTIFICATIONS = 9
    BLUETOOTH = 10
    CONTACTS = 11
    CALENDAR = 12
    REMINDERS = 13
    SENSORS = 14
    PASTEBOARD_READ = 15


class PermissionStatus(enum.IntEnum):
    NOT_DETERMINED = 0
    GRANTED = 1
    LIMITED = 2
    DENIED = 3
    PERMANENTLY_DENIED = 4
    RESTRICTED = 5


@dataclass
class PermissionRequestItem:
    permission: Permission = field(default_factory=lambda: Permission.UNKNOWN)

    @classmethod
    def _from_c(cls, raw: _C.native_permission_request_item_t) -> PermissionRequestItem:
        return cls(_rt.to_enum(Permission, raw.permission))

    def _to_c(self) -> _C.native_permission_request_item_t:
        raw = _C.native_permission_request_item_t()
        raw.permission = int(self.permission)
        return raw


@dataclass
class PermissionResult:
    permission: Permission = field(default_factory=lambda: Permission.UNKNOWN)
    status: PermissionStatus = (
        field(default_factory=lambda: PermissionStatus.NOT_DETERMINED)
    )
    error_message: str = ""

    @classmethod
    def _from_c(cls, raw: _C.native_permission_result_t) -> PermissionResult:
        return cls(
            _rt.to_enum(Permission, raw.permission),
            _rt.to_enum(PermissionStatus, raw.status),
            _rt.decode(raw.error_message),
        )

    def _to_c(self) -> _C.native_permission_result_t:
        raw = _C.native_permission_result_t()
        raw.permission = int(self.permission)
        raw.status = int(self.status)
        raw.error_message = _rt.encode(self.error_message)
        return raw


class PermissionBatchResult(_rt.NativeObject):
    """Owned reference to a native PermissionBatchResult.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_permission_batch_result_free)

    @property
    def permissions(self) -> list[Permission]:
        raw = _C.native_permission_batch_result_get_permissions(self._handle)
        return _rt.take_enum_list(raw, Permission, _C.native_permission_list_free)

    @property
    def statuses(self) -> list[PermissionStatus]:
        raw = _C.native_permission_batch_result_get_statuses(self._handle)
        return _rt.take_enum_list(raw, PermissionStatus, _C.native_permission_status_list_free)

    def get_status_for(self, permission: Permission) -> PermissionStatus:
        raw = _C.native_permission_batch_result_get_status_for(self._handle, int(permission))
        return _rt.to_enum(PermissionStatus, raw)

    @property
    def is_all_granted(self) -> bool:
        raw = _C.native_permission_batch_result_is_all_granted(self._handle)
        return raw

    @property
    def error_message(self) -> str:
        raw = _C.native_permission_batch_result_get_error_message(self._handle)
        return _rt.take_str(raw)


class PermissionManager:
    """The process-wide PermissionManager; every member is static."""

    def __init__(self) -> None:
        raise TypeError("PermissionManager is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_permission_manager_is_supported()
        return raw

    @staticmethod
    def is_permission_supported(permission: Permission) -> bool:
        raw = _C.native_permission_manager_is_permission_supported(int(permission))
        return raw

    @staticmethod
    def get_status(permission: Permission) -> PermissionStatus:
        raw = _C.native_permission_manager_get_status(int(permission))
        return _rt.to_enum(PermissionStatus, raw)

    @staticmethod
    def is_rationale_recommended(permission: Permission) -> bool:
        raw = _C.native_permission_manager_is_rationale_recommended(int(permission))
        return raw

    @staticmethod
    def request(
        permission: Permission,
        callback: Callable[[PermissionResult], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_permission_result_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    PermissionResult._from_c(a0.contents) if a0 else PermissionResult()
                ),
            ),
        )
        _C.native_permission_manager_request(
            int(permission),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def request_multiple(
        items: list[PermissionRequestItem],
        callback: Callable[[PermissionBatchResult | None], None],
    ) -> None:
        native_items = (
            (_C.native_permission_request_item_t * len(items))(
                *(item._to_c() for item in items)
            )
            if items
            else None
        )
        native_callback = _rt.make_callback(
            _C.native_callback_permission_batch_result_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    PermissionBatchResult._owned(_rt.retain_handle(a0))
                ),
            ),
        )
        _C.native_permission_manager_request_multiple(
            native_items,
            len(items),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def open_app_settings_async(callback: Callable[[bool], None]) -> None:
        native_callback = _rt.make_callback(_C.native_bool_callback_t, lambda a0, _user_data: callback(bool(a0)))
        _C.native_permission_manager_open_app_settings_async(
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
