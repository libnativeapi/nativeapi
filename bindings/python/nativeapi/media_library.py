# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from media_library.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt
from . import image as _image


class MediaSaveStatus(enum.IntEnum):
    OK = 0
    CANCELLED = 1
    PERMISSION_DENIED = 2
    IO_ERROR = 3
    UNSUPPORTED = 4


@dataclass
class MediaSaveResult:
    status: MediaSaveStatus = field(default_factory=lambda: MediaSaveStatus.OK)
    asset_uri: str = ""
    error_message: str = ""

    @classmethod
    def _from_c(cls, raw: _C.native_media_save_result_t) -> MediaSaveResult:
        return cls(_rt.to_enum(MediaSaveStatus, raw.status), _rt.decode(raw.asset_uri), _rt.decode(raw.error_message))

    def _to_c(self) -> _C.native_media_save_result_t:
        raw = _C.native_media_save_result_t()
        raw.status = int(self.status)
        raw.asset_uri = _rt.encode(self.asset_uri)
        raw.error_message = _rt.encode(self.error_message)
        return raw


class MediaLibrary:
    """The process-wide MediaLibrary; every member is static."""

    def __init__(self) -> None:
        raise TypeError("MediaLibrary is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_media_library_is_supported()
        return raw

    @staticmethod
    def save_image(
        image: _image.Image | None,
        album_name: str,
        callback: Callable[[MediaSaveResult], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_media_save_result_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    MediaSaveResult._from_c(a0.contents) if a0 else MediaSaveResult()
                ),
            ),
        )
        _C.native_media_library_save_image(
            _rt.handle_of(image),
            _rt.encode(album_name),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def save_image_file(
        file_path: str,
        album_name: str,
        callback: Callable[[MediaSaveResult], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_media_save_result_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    MediaSaveResult._from_c(a0.contents) if a0 else MediaSaveResult()
                ),
            ),
        )
        _C.native_media_library_save_image_file(
            _rt.encode(file_path),
            _rt.encode(album_name),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def save_video_file(
        file_path: str,
        album_name: str,
        callback: Callable[[MediaSaveResult], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_media_save_result_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    MediaSaveResult._from_c(a0.contents) if a0 else MediaSaveResult()
                ),
            ),
        )
        _C.native_media_library_save_video_file(
            _rt.encode(file_path),
            _rt.encode(album_name),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
