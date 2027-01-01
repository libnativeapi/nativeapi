# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from file_lock.h."""

from __future__ import annotations

from . import _capi as _C
from . import _runtime as _rt

FileLockId = int


class FileLock(_rt.NativeObject):
    """Owned reference to a native FileLock.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_file_lock_free)

    def __init__(self, path: str) -> None:
        handle = _C.native_file_lock_create(_rt.encode(path))
        if not handle:
            raise _rt.NativeApiError("failed to create a FileLock")
        self._adopt(handle)

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_file_lock_is_supported()
        return raw

    @property
    def id(self) -> FileLockId:
        raw = _C.native_file_lock_get_id(self._handle)
        return raw

    @property
    def path(self) -> str:
        raw = _C.native_file_lock_get_path(self._handle)
        return _rt.take_str(raw)

    def lock(self) -> bool:
        raw = _C.native_file_lock_lock(self._handle)
        return raw

    def try_lock(self) -> bool:
        raw = _C.native_file_lock_try_lock(self._handle)
        return raw

    def unlock(self) -> bool:
        raw = _C.native_file_lock_unlock(self._handle)
        return raw

    @property
    def is_locked(self) -> bool:
        raw = _C.native_file_lock_is_locked(self._handle)
        return raw
