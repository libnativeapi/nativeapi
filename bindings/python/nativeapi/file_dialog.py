# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from file_dialog.h."""

from __future__ import annotations

import enum
from collections.abc import Callable

from . import _capi as _C
from . import _runtime as _rt
from . import dialog as _dialog
from . import window as _window


class FileDialogMode(enum.IntEnum):
    OPEN_FILE = 0
    OPEN_FILES = 1
    SAVE_FILE = 2
    SELECT_FOLDER = 3
    SELECT_FOLDERS = 4


class FileDialogResult(enum.IntEnum):
    NONE = 0
    ACCEPTED = 1
    CANCELLED = 2
    FAILED = 3
    PERMISSION_DENIED = 4
    UNSUPPORTED = 5


class FileDialog(_rt.NativeObject):
    """Owned reference to a native FileDialog.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_file_dialog_free)

    def __init__(self, mode: FileDialogMode) -> None:
        handle = _C.native_file_dialog_create(int(mode))
        if not handle:
            raise _rt.NativeApiError("failed to create a FileDialog")
        self._adopt(handle)

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_file_dialog_is_supported()
        return raw

    @staticmethod
    def is_mode_supported(mode: FileDialogMode) -> bool:
        raw = _C.native_file_dialog_is_mode_supported(int(mode))
        return raw

    def set_parent_window(self, window: _window.Window | None) -> bool:
        raw = _C.native_file_dialog_set_parent_window(self._handle, _rt.handle_of(window))
        return raw

    def set_file_types(self, extensions: list[str]) -> bool:
        raw = _C.native_file_dialog_set_file_types(self._handle, _rt.str_list(extensions))
        return raw

    def set_suggested_file_name(self, name: str) -> bool:
        raw = _C.native_file_dialog_set_suggested_file_name(self._handle, _rt.encode(name))
        return raw

    def set_prompt(self, prompt: str) -> bool:
        raw = _C.native_file_dialog_set_prompt(self._handle, _rt.encode(prompt))
        return raw

    @property
    def prompt(self) -> str:
        raw = _C.native_file_dialog_get_prompt(self._handle)
        return _rt.take_str(raw)

    def set_message(self, message: str) -> bool:
        raw = _C.native_file_dialog_set_message(self._handle, _rt.encode(message))
        return raw

    @property
    def message(self) -> str:
        raw = _C.native_file_dialog_get_message(self._handle)
        return _rt.take_str(raw)

    def set_can_create_directories(self, can_create_directories: bool) -> bool:
        raw = _C.native_file_dialog_set_can_create_directories(self._handle, can_create_directories)
        return raw

    @property
    def can_create_directories(self) -> bool:
        raw = _C.native_file_dialog_get_can_create_directories(self._handle)
        return raw

    @property
    def modality(self) -> _dialog.DialogModality:
        raw = _C.native_file_dialog_get_modality(self._handle)
        return _rt.to_enum(_dialog.DialogModality, raw)

    def set_modality(self, modality: _dialog.DialogModality) -> None:
        _C.native_file_dialog_set_modality(self._handle, int(modality))

    def open(self) -> bool:
        raw = _C.native_file_dialog_open(self._handle)
        return raw

    def open_async(self, callback: Callable[[bool], None]) -> None:
        native_callback = _rt.make_callback(_C.native_bool_callback_t, lambda a0, _user_data: callback(bool(a0)))
        _C.native_file_dialog_open_async(
            self._handle,
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    def close(self) -> bool:
        raw = _C.native_file_dialog_close(self._handle)
        return raw

    @property
    def result(self) -> FileDialogResult:
        raw = _C.native_file_dialog_get_result(self._handle)
        return _rt.to_enum(FileDialogResult, raw)

    @property
    def paths(self) -> list[str]:
        raw = _C.native_file_dialog_get_paths(self._handle)
        return _rt.take_str_list(raw)

    @property
    def selected_file_count(self) -> int:
        raw = _C.native_file_dialog_get_selected_file_count(self._handle)
        return raw

    def get_selected_file_name(self, index: int) -> str:
        raw = _C.native_file_dialog_get_selected_file_name(self._handle, index)
        return _rt.take_str(raw)

    def get_selected_file_mime_type(self, index: int) -> str:
        raw = _C.native_file_dialog_get_selected_file_mime_type(self._handle, index)
        return _rt.take_str(raw)

    def get_selected_file_data_base64(self, index: int) -> str:
        raw = _C.native_file_dialog_get_selected_file_data_base64(self._handle, index)
        return _rt.take_str(raw)

    def get_selected_file_size(self, index: int) -> int:
        raw = _C.native_file_dialog_get_selected_file_size(self._handle, index)
        return raw

    def copy_selected_file_to_path_async(
        self,
        index: int,
        destination_path: str,
        callback: Callable[[bool], None],
    ) -> None:
        native_callback = _rt.make_callback(_C.native_bool_callback_t, lambda a0, _user_data: callback(bool(a0)))
        _C.native_file_dialog_copy_selected_file_to_path_async(
            self._handle,
            index,
            _rt.encode(destination_path),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    def write_saved_file_from_path_async(
        self,
        source_path: str,
        callback: Callable[[bool], None],
    ) -> None:
        native_callback = _rt.make_callback(_C.native_bool_callback_t, lambda a0, _user_data: callback(bool(a0)))
        _C.native_file_dialog_write_saved_file_from_path_async(
            self._handle,
            _rt.encode(source_path),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    def clear_selected_files(self) -> None:
        _C.native_file_dialog_clear_selected_files(self._handle)

    @property
    def last_error(self) -> str:
        raw = _C.native_file_dialog_get_last_error(self._handle)
        return _rt.take_str(raw)

    @modality.setter
    def modality(self, value: _dialog.DialogModality) -> None:
        self.set_modality(value)
