# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
"""Generated from file_manager.h."""

from __future__ import annotations

from . import _capi as _C
from . import _runtime as _rt


class FileManager:
    """The process-wide FileManager; every member is static."""

    def __init__(self) -> None:
        raise TypeError("FileManager is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_file_manager_is_supported()
        return raw

    @staticmethod
    def reveal(path: str) -> bool:
        raw = _C.native_file_manager_reveal(_rt.encode(path))
        return raw

    @staticmethod
    def open_path(path: str) -> bool:
        raw = _C.native_file_manager_open_path(_rt.encode(path))
        return raw
