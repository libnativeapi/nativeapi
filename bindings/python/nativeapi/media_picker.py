# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from media_picker.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt
from . import geometry as _geometry
from . import image as _image


class MediaType(enum.IntEnum):
    UNKNOWN = 0
    IMAGE = 1
    VIDEO = 2
    LIVE_PHOTO = 3


class MediaFilter(enum.IntEnum):
    IMAGES = 0
    VIDEOS = 1
    IMAGES_AND_VIDEOS = 2


class CameraDevice(enum.IntEnum):
    REAR = 0
    FRONT = 1


class MediaPickStatus(enum.IntEnum):
    OK = 0
    CANCELLED = 1
    PERMISSION_DENIED = 2
    FAILED = 3
    UNSUPPORTED = 4


@dataclass
class MediaPickOptions:
    filter: MediaFilter = field(default_factory=lambda: MediaFilter.IMAGES)
    max_selection: int = 0
    include_live_photo: bool = False
    max_dimension_px: int = 0
    image_quality: float = 0.0

    @classmethod
    def _from_c(cls, raw: _C.native_media_pick_options_t) -> MediaPickOptions:
        return cls(
            _rt.to_enum(MediaFilter, raw.filter),
            raw.max_selection,
            bool(raw.include_live_photo),
            raw.max_dimension_px,
            raw.image_quality,
        )

    def _to_c(self) -> _C.native_media_pick_options_t:
        raw = _C.native_media_pick_options_t()
        raw.filter = int(self.filter)
        raw.max_selection = self.max_selection
        raw.include_live_photo = self.include_live_photo
        raw.max_dimension_px = self.max_dimension_px
        raw.image_quality = self.image_quality
        return raw


@dataclass
class CameraCaptureOptions:
    capture_type: MediaType = field(default_factory=lambda: MediaType.UNKNOWN)
    preferred_camera: CameraDevice = field(default_factory=lambda: CameraDevice.REAR)
    max_video_duration_seconds: float = 0.0
    image_quality: float = 0.0

    @classmethod
    def _from_c(cls, raw: _C.native_camera_capture_options_t) -> CameraCaptureOptions:
        return cls(
            _rt.to_enum(MediaType, raw.capture_type),
            _rt.to_enum(CameraDevice, raw.preferred_camera),
            raw.max_video_duration_seconds,
            raw.image_quality,
        )

    def _to_c(self) -> _C.native_camera_capture_options_t:
        raw = _C.native_camera_capture_options_t()
        raw.capture_type = int(self.capture_type)
        raw.preferred_camera = int(self.preferred_camera)
        raw.max_video_duration_seconds = self.max_video_duration_seconds
        raw.image_quality = self.image_quality
        return raw


@dataclass
class CameraCaptureResult:
    status: MediaPickStatus = field(default_factory=lambda: MediaPickStatus.OK)
    asset: MediaAsset | None = None
    error_message: str = ""

    @classmethod
    def _from_c(cls, raw: _C.native_camera_capture_result_t) -> CameraCaptureResult:
        return cls(
            _rt.to_enum(MediaPickStatus, raw.status),
            MediaAsset._owned(_rt.retain_handle(raw.asset)),
            _rt.decode(raw.error_message),
        )

    def _to_c(self) -> _C.native_camera_capture_result_t:
        raw = _C.native_camera_capture_result_t()
        raw.status = int(self.status)
        raw.asset = _rt.handle_of(self.asset)
        raw.error_message = _rt.encode(self.error_message)
        return raw


class MediaAsset(_rt.NativeObject):
    """Owned reference to a native MediaAsset.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_media_asset_free)

    @property
    def media_type(self) -> MediaType:
        raw = _C.native_media_asset_get_media_type(self._handle)
        return _rt.to_enum(MediaType, raw)

    @property
    def source_uri(self) -> str:
        raw = _C.native_media_asset_get_source_uri(self._handle)
        return _rt.take_str(raw)

    @property
    def local_path(self) -> str:
        raw = _C.native_media_asset_get_local_path(self._handle)
        return _rt.take_str(raw)

    @property
    def file_name(self) -> str:
        raw = _C.native_media_asset_get_file_name(self._handle)
        return _rt.take_str(raw)

    @property
    def mime_type(self) -> str:
        raw = _C.native_media_asset_get_mime_type(self._handle)
        return _rt.take_str(raw)

    @property
    def byte_size(self) -> int:
        raw = _C.native_media_asset_get_byte_size(self._handle)
        return raw

    @property
    def pixel_size(self) -> _geometry.Size:
        raw = _C.native_media_asset_get_pixel_size(self._handle)
        return _geometry.Size._from_c(raw)

    @property
    def duration(self) -> float:
        raw = _C.native_media_asset_get_duration(self._handle)
        return raw

    @property
    def paired_video_local_path(self) -> str | None:
        raw = _C.native_media_asset_get_paired_video_local_path(self._handle)
        return _rt.take_optional_str(raw)

    def load_thumbnail(
        self,
        max_dimension_px: int,
        callback: Callable[[bool, _image.Image | None], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_bool_image_payload_t,
            lambda a0, a1, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    bool(a0),
                    _image.Image._owned(_rt.retain_handle(a1))
                ),
            ),
        )
        _C.native_media_asset_load_thumbnail(
            self._handle,
            max_dimension_px,
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    def release_local_copy(self) -> bool:
        raw = _C.native_media_asset_release_local_copy(self._handle)
        return raw


class MediaPickSession(_rt.NativeObject):
    """Owned reference to a native MediaPickSession.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_media_pick_session_free)

    @property
    def status(self) -> MediaPickStatus:
        raw = _C.native_media_pick_session_get_status(self._handle)
        return _rt.to_enum(MediaPickStatus, raw)

    @property
    def error_message(self) -> str:
        raw = _C.native_media_pick_session_get_error_message(self._handle)
        return _rt.take_str(raw)

    @property
    def assets(self) -> list[MediaAsset]:
        raw = _C.native_media_pick_session_get_assets(self._handle)
        return _rt.take_handles(raw, raw.media_assets, MediaAsset, _C.native_media_asset_list_release)


class MediaPicker:
    """The process-wide MediaPicker; every member is static."""

    def __init__(self) -> None:
        raise TypeError("MediaPicker is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_media_picker_is_supported()
        return raw

    @staticmethod
    def is_camera_supported() -> bool:
        raw = _C.native_media_picker_is_camera_supported()
        return raw

    @staticmethod
    def pick_media(
        options: MediaPickOptions,
        callback: Callable[[MediaPickSession | None], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_media_pick_session_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    MediaPickSession._owned(_rt.retain_handle(a0))
                ),
            ),
        )
        _C.native_media_picker_pick_media(
            options._to_c(),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def capture_from_camera(
        options: CameraCaptureOptions,
        callback: Callable[[CameraCaptureResult], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_camera_capture_result_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    CameraCaptureResult._from_c(a0.contents) if a0 else CameraCaptureResult()
                ),
            ),
        )
        _C.native_media_picker_capture_from_camera(
            options._to_c(),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
