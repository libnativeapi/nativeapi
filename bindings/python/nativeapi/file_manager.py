# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from file_manager.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt

FileWatchId = int


class FilePathKind(enum.IntEnum):
    UNKNOWN = 0
    FILE = 1
    DIRECTORY = 2


class FileReadTextStatus(enum.IntEnum):
    OK = 0
    INVALID_PATH = 1
    NOT_FOUND = 2
    PERMISSION_DENIED = 3
    TOO_LARGE = 4
    INVALID_UTF8 = 5
    NOT_A_FILE = 6
    IO_ERROR = 7
    UNSUPPORTED = 8


@dataclass
class FileReadTextResult:
    status: FileReadTextStatus = field(default_factory=lambda: FileReadTextStatus.OK)
    content: str = ""

    @classmethod
    def _from_c(cls, raw: _C.native_file_read_text_result_t) -> FileReadTextResult:
        return cls(_rt.to_enum(FileReadTextStatus, raw.status), _rt.decode(raw.content))

    def _to_c(self) -> _C.native_file_read_text_result_t:
        raw = _C.native_file_read_text_result_t()
        raw.status = int(self.status)
        raw.content = _rt.encode(self.content)
        return raw


@dataclass
class DiskSpace:
    success: bool = False
    total_bytes: int = 0
    used_bytes: int = 0
    available_bytes: int = 0

    @classmethod
    def _from_c(cls, raw: _C.native_disk_space_t) -> DiskSpace:
        return cls(bool(raw.success), raw.total_bytes, raw.used_bytes, raw.available_bytes)

    def _to_c(self) -> _C.native_disk_space_t:
        raw = _C.native_disk_space_t()
        raw.success = self.success
        raw.total_bytes = self.total_bytes
        raw.used_bytes = self.used_bytes
        raw.available_bytes = self.available_bytes
        return raw


@dataclass
class FileImportResult:
    status: FileReadTextStatus = field(default_factory=lambda: FileReadTextStatus.OK)
    local_path: str = ""
    display_name: str = ""
    mime_type: str = ""
    byte_size: int = 0

    @classmethod
    def _from_c(cls, raw: _C.native_file_import_result_t) -> FileImportResult:
        return cls(
            _rt.to_enum(FileReadTextStatus, raw.status),
            _rt.decode(raw.local_path),
            _rt.decode(raw.display_name),
            _rt.decode(raw.mime_type),
            raw.byte_size,
        )

    def _to_c(self) -> _C.native_file_import_result_t:
        raw = _C.native_file_import_result_t()
        raw.status = int(self.status)
        raw.local_path = _rt.encode(self.local_path)
        raw.display_name = _rt.encode(self.display_name)
        raw.mime_type = _rt.encode(self.mime_type)
        raw.byte_size = self.byte_size
        return raw


@dataclass(frozen=True)
class FileWatchEvent:
    """Base of every FileWatchEvent; listeners receive one of its subclasses."""

    watch_id: FileWatchId
    path: str

    @staticmethod
    def _from_c(raw: _C.native_file_watch_event_t) -> FileWatchEvent | None:
        if raw.type == 0:
            return FileWatchChangedEvent(raw.watch_id, _rt.decode(raw.path))
        return None


@dataclass(frozen=True)
class FileWatchChangedEvent(FileWatchEvent):
    pass


class FileManager:
    """The process-wide FileManager; every member is static."""

    def __init__(self) -> None:
        raise TypeError("FileManager is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_file_manager_is_supported()
        return raw

    @staticmethod
    def get_path_kind(path: str) -> FilePathKind:
        if "\x00" in path or any(0xD800 <= ord(ch) <= 0xDFFF for ch in path):
            return FilePathKind.UNKNOWN
        raw = _C.native_file_manager_get_path_kind(_rt.encode(path))
        return _rt.to_enum(FilePathKind, raw)

    @staticmethod
    def is_disk_space_supported() -> bool:
        raw = _C.native_file_manager_is_disk_space_supported()
        return raw

    @staticmethod
    def get_disk_mount_points() -> list[str]:
        raw = _C.native_file_manager_get_disk_mount_points()
        return _rt.take_str_list(raw)

    @staticmethod
    def get_disk_space_for_path(path: str) -> DiskSpace:
        raw = _C.native_file_manager_get_disk_space_for_path(_rt.encode(path))
        return DiskSpace._from_c(raw)

    @staticmethod
    def is_directory_watching_supported() -> bool:
        raw = _C.native_file_manager_is_directory_watching_supported()
        return raw

    @staticmethod
    def reveal(path: str) -> bool:
        raw = _C.native_file_manager_reveal(_rt.encode(path))
        return raw

    @staticmethod
    def open_path(path: str) -> bool:
        raw = _C.native_file_manager_open_path(_rt.encode(path))
        return raw

    @staticmethod
    def move_to_trash(path: str) -> bool:
        raw = _C.native_file_manager_move_to_trash(_rt.encode(path))
        return raw

    @staticmethod
    def open_path_with_application(path: str, application_path: str) -> bool:
        raw = _C.native_file_manager_open_path_with_application(_rt.encode(path), _rt.encode(application_path))
        return raw

    @staticmethod
    def watch_directory(path: str) -> FileWatchId:
        raw = _C.native_file_manager_watch_directory(_rt.encode(path))
        return raw

    @staticmethod
    def unwatch_directory(watch_id: FileWatchId) -> bool:
        raw = _C.native_file_manager_unwatch_directory(watch_id)
        return raw

    @staticmethod
    def is_watching_directory(watch_id: FileWatchId) -> bool:
        raw = _C.native_file_manager_is_watching_directory(watch_id)
        return raw

    @staticmethod
    def read_utf8_text_file(path: str, max_bytes: int) -> FileReadTextResult:
        raw = _C.native_file_manager_read_utf8_text_file(_rt.encode(path), max_bytes)
        value = FileReadTextResult._from_c(raw)
        _C.native_file_read_text_result_free(_rt.byref(raw))
        return value

    @staticmethod
    def write_private_utf8_text_file_atomically(path: str, text: str) -> bool:
        raw = _C.native_file_manager_write_private_utf8_text_file_atomically(_rt.encode(path), _rt.encode(text))
        return raw

    @staticmethod
    def get_user_config_directory() -> str:
        raw = _C.native_file_manager_get_user_config_directory()
        return _rt.take_str(raw)

    @staticmethod
    def get_user_state_directory() -> str:
        raw = _C.native_file_manager_get_user_state_directory()
        return _rt.take_str(raw)

    @staticmethod
    def get_documents_directory() -> str:
        raw = _C.native_file_manager_get_documents_directory()
        return _rt.take_str(raw)

    @staticmethod
    def get_cache_directory() -> str:
        raw = _C.native_file_manager_get_cache_directory()
        return _rt.take_str(raw)

    @staticmethod
    def get_temp_directory() -> str:
        raw = _C.native_file_manager_get_temp_directory()
        return _rt.take_str(raw)

    @staticmethod
    def import_uri_to_cache_async(
        uri: str,
        callback: Callable[[FileImportResult], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_file_import_result_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    FileImportResult._from_c(a0.contents) if a0 else FileImportResult()
                ),
            ),
        )
        _C.native_file_manager_import_uri_to_cache_async(
            _rt.encode(uri),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def export_file_to_uri_async(
        source_path: str,
        destination_uri: str,
        callback: Callable[[bool], None],
    ) -> None:
        native_callback = _rt.make_callback(_C.native_bool_callback_t, lambda a0, _user_data: callback(bool(a0)))
        _C.native_file_manager_export_file_to_uri_async(
            _rt.encode(source_path),
            _rt.encode(destination_uri),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def add_listener(callback: Callable[[FileWatchEvent], None]) -> int:
        """Calls `callback` with every FileWatchEvent this FileManager emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = FileWatchEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(_C.native_file_manager_add_listener, _C.native_file_watch_event_callback_t, trampoline)

    @staticmethod
    def remove_listener(listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_file_manager_remove_listener, listener_id)
