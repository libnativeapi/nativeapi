# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from background_task.h."""

from __future__ import annotations

from collections.abc import Callable

from . import _capi as _C
from . import _runtime as _rt

BackgroundTaskId = int


class BackgroundTaskManager:
    """The process-wide BackgroundTaskManager; every member is static."""

    def __init__(self) -> None:
        raise TypeError("BackgroundTaskManager is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_background_task_manager_is_supported()
        return raw

    @staticmethod
    def begin_task(reason: str, on_expiration: Callable[[], None]) -> BackgroundTaskId:
        native_on_expiration = _rt.make_callback(_C.native_void_callback_t, lambda _user_data: on_expiration())
        raw = _C.native_background_task_manager_begin_task(
            _rt.encode(reason),
            native_on_expiration,
            _rt.user_data(native_on_expiration),
            _rt.release_user_data,
        )
        return raw

    @staticmethod
    def end_task(task_id: BackgroundTaskId) -> bool:
        raw = _C.native_background_task_manager_end_task(task_id)
        return raw

    @staticmethod
    def get_remaining_time_ms(task_id: BackgroundTaskId) -> int:
        raw = _C.native_background_task_manager_get_remaining_time_ms(task_id)
        return raw
