# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from secure_storage.h."""

from __future__ import annotations

import enum
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt


class SecureStorageAccessibility(enum.IntEnum):
    AFTER_FIRST_UNLOCK = 0
    WHEN_UNLOCKED = 1
    AFTER_FIRST_UNLOCK_THIS_DEVICE_ONLY = 2
    WHEN_UNLOCKED_THIS_DEVICE_ONLY = 3


class SecureStorageStatus(enum.IntEnum):
    OK = 0
    NOT_FOUND = 1
    ACCESS_DENIED = 2
    DEVICE_LOCKED = 3
    INVALID_ARGUMENT = 4
    TOO_LARGE = 5
    IO_ERROR = 6
    UNSUPPORTED = 7


@dataclass
class SecureReadResult:
    status: SecureStorageStatus = field(default_factory=lambda: SecureStorageStatus.OK)
    value: str = ""

    @classmethod
    def _from_c(cls, raw: _C.native_secure_read_result_t) -> SecureReadResult:
        return cls(_rt.to_enum(SecureStorageStatus, raw.status), _rt.decode(raw.value))

    def _to_c(self) -> _C.native_secure_read_result_t:
        raw = _C.native_secure_read_result_t()
        raw.status = int(self.status)
        raw.value = _rt.encode(self.value)
        return raw


class SecureStorage(_rt.NativeObject):
    """Owned reference to a native SecureStorage.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_secure_storage_free)

    def __init__(self) -> None:
        handle = _C.native_secure_storage_create()
        if not handle:
            raise _rt.NativeApiError("failed to create a SecureStorage")
        self._adopt(handle)

    @classmethod
    def with_scope(cls, scope: str) -> SecureStorage:
        handle = _C.native_secure_storage_create_with_scope(_rt.encode(scope))
        if not handle:
            raise _rt.NativeApiError("failed to create a SecureStorage")
        return cls._owned(handle)

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_secure_storage_is_supported()
        return raw

    @staticmethod
    def is_available() -> bool:
        raw = _C.native_secure_storage_is_available()
        return raw

    def set_accessibility(self, accessibility: SecureStorageAccessibility) -> None:
        _C.native_secure_storage_set_accessibility(self._handle, int(accessibility))

    @property
    def accessibility(self) -> SecureStorageAccessibility:
        raw = _C.native_secure_storage_get_accessibility(self._handle)
        return _rt.to_enum(SecureStorageAccessibility, raw)

    def set_interaction_allowed(self, is_interaction_allowed: bool) -> None:
        _C.native_secure_storage_set_interaction_allowed(self._handle, is_interaction_allowed)

    @property
    def is_interaction_allowed(self) -> bool:
        raw = _C.native_secure_storage_is_interaction_allowed(self._handle)
        return raw

    def set(self, key: str, value: str) -> bool:
        raw = _C.native_secure_storage_set(self._handle, _rt.encode(key), _rt.encode(value))
        return raw

    def get(self, key: str, default_value: str) -> str:
        raw = _C.native_secure_storage_get(self._handle, _rt.encode(key), _rt.encode(default_value))
        return _rt.take_str(raw)

    def remove(self, key: str) -> bool:
        raw = _C.native_secure_storage_remove(self._handle, _rt.encode(key))
        return raw

    def clear(self) -> bool:
        raw = _C.native_secure_storage_clear(self._handle)
        return raw

    def contains(self, key: str) -> bool:
        raw = _C.native_secure_storage_contains(self._handle, _rt.encode(key))
        return raw

    @property
    def keys(self) -> list[str]:
        raw = _C.native_secure_storage_get_keys(self._handle)
        return _rt.take_str_list(raw)

    @property
    def size(self) -> int:
        raw = _C.native_secure_storage_get_size(self._handle)
        return raw

    @property
    def all(self) -> dict[str, str]:
        raw = _C.native_secure_storage_get_all(self._handle)
        return _rt.take_str_map(raw)

    def read(self, key: str) -> SecureReadResult:
        raw = _C.native_secure_storage_read(self._handle, _rt.encode(key))
        value = SecureReadResult._from_c(raw)
        _C.native_secure_read_result_free(_rt.byref(raw))
        return value

    def write_base64(self, key: str, base64_data: str) -> bool:
        raw = _C.native_secure_storage_write_base64(self._handle, _rt.encode(key), _rt.encode(base64_data))
        return raw

    def read_base64(self, key: str) -> SecureReadResult:
        raw = _C.native_secure_storage_read_base64(self._handle, _rt.encode(key))
        value = SecureReadResult._from_c(raw)
        _C.native_secure_read_result_free(_rt.byref(raw))
        return value

    def get_keys_with_prefix(self, prefix: str) -> list[str]:
        raw = _C.native_secure_storage_get_keys_with_prefix(self._handle, _rt.encode(prefix))
        return _rt.take_str_list(raw)

    @property
    def scope(self) -> str:
        raw = _C.native_secure_storage_get_scope(self._handle)
        return _rt.take_str(raw)

    @accessibility.setter
    def accessibility(self, value: SecureStorageAccessibility) -> None:
        self.set_accessibility(value)
