# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from screen_capturer.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt
from . import capture_source as _capture_source
from . import geometry as _geometry
from . import image as _image
from . import view as _view
from . import window as _window

ViewCaptureRequestId = int


class ViewCaptureMethod(enum.IntEnum):
    AUTO = 0
    DIRECT_SNAPSHOT = 1
    WINDOW_CROP = 2


class ViewCapturePixelFormat(enum.IntEnum):
    UNKNOWN = 0
    BGRA8_PREMULTIPLIED = 1
    BGRA8_STRAIGHT = 2
    RGBA8_PREMULTIPLIED = 3
    RGBA8_STRAIGHT = 4


class ViewCaptureColorSpace(enum.IntEnum):
    UNKNOWN = 0
    SRGB = 1


class ViewCaptureOcclusionBehavior(enum.IntEnum):
    UNKNOWN = 0
    EXCLUDED = 1
    MAY_OCCLUDE = 2


class ViewCaptureStatus(enum.IntEnum):
    NONE = 0
    SUCCEEDED = 1
    NOT_MOUNTED = 2
    HIDDEN = 3
    EMPTY_REGION = 4
    INVALID_REGION = 5
    PERMISSION_DENIED = 6
    WINDOW_DESTROYED = 7
    CANCELLED = 8
    UNSUPPORTED = 9
    FAILED = 10


@dataclass
class ViewCaptureOptions:
    method: ViewCaptureMethod = field(default_factory=lambda: ViewCaptureMethod.AUTO)
    window_source: _capture_source.CaptureSource | None = None
    clip_to_ancestors: bool = False
    preserve_transparency: bool = False
    include_cursor: bool = False
    region_enabled: bool = False
    region: _geometry.Rectangle = field(default_factory=lambda: _geometry.Rectangle())

    @classmethod
    def _from_c(cls, raw: _C.native_view_capture_options_t) -> ViewCaptureOptions:
        return cls(
            _rt.to_enum(ViewCaptureMethod, raw.method),
            _capture_source.CaptureSource._owned(_rt.retain_handle(raw.window_source)),
            bool(raw.clip_to_ancestors),
            bool(raw.preserve_transparency),
            bool(raw.include_cursor),
            bool(raw.region_enabled),
            _geometry.Rectangle._from_c(raw.region),
        )

    def _to_c(self) -> _C.native_view_capture_options_t:
        raw = _C.native_view_capture_options_t()
        kept: list[object] = []
        raw.method = int(self.method)
        raw.window_source = _rt.handle_of(self.window_source)
        raw.clip_to_ancestors = self.clip_to_ancestors
        raw.preserve_transparency = self.preserve_transparency
        raw.include_cursor = self.include_cursor
        raw.region_enabled = self.region_enabled
        _region_buf = self.region._to_c()
        kept.append(_region_buf)
        raw.region = _region_buf
        raw._keep = kept
        return raw


@dataclass
class ViewCaptureResult:
    status: ViewCaptureStatus = field(default_factory=lambda: ViewCaptureStatus.NONE)
    method: ViewCaptureMethod = field(default_factory=lambda: ViewCaptureMethod.AUTO)
    view_backend: _view.ViewBackend = (
        field(default_factory=lambda: _view.ViewBackend.NATIVE)
    )
    image: _image.Image | None = None
    pixel_size: _geometry.Size = field(default_factory=lambda: _geometry.Size())
    scale_factor: float = 0.0
    pixel_format: ViewCapturePixelFormat = (
        field(default_factory=lambda: ViewCapturePixelFormat.UNKNOWN)
    )
    color_space: ViewCaptureColorSpace = (
        field(default_factory=lambda: ViewCaptureColorSpace.UNKNOWN)
    )
    occlusion_behavior: ViewCaptureOcclusionBehavior = (
        field(default_factory=lambda: ViewCaptureOcclusionBehavior.UNKNOWN)
    )
    logical_bounds: _geometry.Rectangle = (
        field(default_factory=lambda: _geometry.Rectangle())
    )
    pixel_bounds: _geometry.Rectangle = (
        field(default_factory=lambda: _geometry.Rectangle())
    )
    preserves_transparency: bool = False
    error_message: str = ""

    @classmethod
    def _from_c(cls, raw: _C.native_view_capture_result_t) -> ViewCaptureResult:
        return cls(
            _rt.to_enum(ViewCaptureStatus, raw.status),
            _rt.to_enum(ViewCaptureMethod, raw.method),
            _rt.to_enum(_view.ViewBackend, raw.view_backend),
            _image.Image._owned(_rt.retain_handle(raw.image)),
            _geometry.Size._from_c(raw.pixel_size),
            raw.scale_factor,
            _rt.to_enum(ViewCapturePixelFormat, raw.pixel_format),
            _rt.to_enum(ViewCaptureColorSpace, raw.color_space),
            _rt.to_enum(ViewCaptureOcclusionBehavior, raw.occlusion_behavior),
            _geometry.Rectangle._from_c(raw.logical_bounds),
            _geometry.Rectangle._from_c(raw.pixel_bounds),
            bool(raw.preserves_transparency),
            _rt.decode(raw.error_message),
        )

    def _to_c(self) -> _C.native_view_capture_result_t:
        raw = _C.native_view_capture_result_t()
        kept: list[object] = []
        raw.status = int(self.status)
        raw.method = int(self.method)
        raw.view_backend = int(self.view_backend)
        raw.image = _rt.handle_of(self.image)
        _pixel_size_buf = self.pixel_size._to_c()
        kept.append(_pixel_size_buf)
        raw.pixel_size = _pixel_size_buf
        raw.scale_factor = self.scale_factor
        raw.pixel_format = int(self.pixel_format)
        raw.color_space = int(self.color_space)
        raw.occlusion_behavior = int(self.occlusion_behavior)
        _logical_bounds_buf = self.logical_bounds._to_c()
        kept.append(_logical_bounds_buf)
        raw.logical_bounds = _logical_bounds_buf
        _pixel_bounds_buf = self.pixel_bounds._to_c()
        kept.append(_pixel_bounds_buf)
        raw.pixel_bounds = _pixel_bounds_buf
        raw.preserves_transparency = self.preserves_transparency
        raw.error_message = _rt.encode(self.error_message)
        raw._keep = kept
        return raw


@dataclass
class CaptureSourceSelectionOptions:
    allow_displays: bool = False
    allow_windows: bool = False
    parent_window: _window.Window | None = None

    @classmethod
    def _from_c(
        cls,
        raw: _C.native_capture_source_selection_options_t,
    ) -> CaptureSourceSelectionOptions:
        return cls(
            bool(raw.allow_displays),
            bool(raw.allow_windows),
            _window.Window._owned(_rt.retain_handle(raw.parent_window)),
        )

    def _to_c(self) -> _C.native_capture_source_selection_options_t:
        raw = _C.native_capture_source_selection_options_t()
        raw.allow_displays = self.allow_displays
        raw.allow_windows = self.allow_windows
        raw.parent_window = _rt.handle_of(self.parent_window)
        return raw


@dataclass
class ScreenCaptureOptions:
    include_cursor: bool = False
    exclude_own_windows: bool = False
    crop_enabled: bool = False
    crop: _geometry.Rectangle = field(default_factory=lambda: _geometry.Rectangle())

    @classmethod
    def _from_c(cls, raw: _C.native_screen_capture_options_t) -> ScreenCaptureOptions:
        return cls(
            bool(raw.include_cursor),
            bool(raw.exclude_own_windows),
            bool(raw.crop_enabled),
            _geometry.Rectangle._from_c(raw.crop),
        )

    def _to_c(self) -> _C.native_screen_capture_options_t:
        raw = _C.native_screen_capture_options_t()
        kept: list[object] = []
        raw.include_cursor = self.include_cursor
        raw.exclude_own_windows = self.exclude_own_windows
        raw.crop_enabled = self.crop_enabled
        _crop_buf = self.crop._to_c()
        kept.append(_crop_buf)
        raw.crop = _crop_buf
        raw._keep = kept
        return raw


class ScreenCapturer:
    def __init__(self) -> None:
        raise TypeError("ScreenCapturer contains only static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_screen_capturer_is_supported()
        return raw

    @staticmethod
    def has_permission() -> bool:
        raw = _C.native_screen_capturer_has_permission()
        return raw

    @staticmethod
    def request_permission() -> bool:
        raw = _C.native_screen_capturer_request_permission()
        return raw

    @staticmethod
    def open_permission_settings() -> bool:
        raw = _C.native_screen_capturer_open_permission_settings()
        return raw

    @staticmethod
    def is_source_selection_supported() -> bool:
        raw = _C.native_screen_capturer_is_source_selection_supported()
        return raw

    @staticmethod
    def is_direct_capture_supported(type: _capture_source.CaptureSourceType) -> bool:
        raw = _C.native_screen_capturer_is_direct_capture_supported(int(type))
        return raw

    @staticmethod
    def select_source(
        options: CaptureSourceSelectionOptions,
        callback: Callable[[bool, _capture_source.CaptureSource | None], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_bool_capture_source_payload_t,
            lambda a0, a1, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    bool(a0),
                    _capture_source.CaptureSource._owned(_rt.retain_handle(a1))
                ),
            ),
        )
        _C.native_screen_capturer_select_source(
            options._to_c(),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def capture(
        source: _capture_source.CaptureSource | None,
        options: ScreenCaptureOptions,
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
        _C.native_screen_capturer_capture(
            _rt.handle_of(source),
            options._to_c(),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def is_view_capture_supported(method: ViewCaptureMethod) -> bool:
        raw = _C.native_screen_capturer_is_view_capture_supported(int(method))
        return raw

    @staticmethod
    def is_view_capture_supported_for_backend(
        backend: _view.ViewBackend,
        method: ViewCaptureMethod,
    ) -> bool:
        raw = _C.native_screen_capturer_is_view_capture_supported_for_backend(int(backend), int(method))
        return raw

    @staticmethod
    def capture_view(
        view: _view.View | None,
        options: ViewCaptureOptions,
        callback: Callable[[ViewCaptureResult], None],
    ) -> ViewCaptureRequestId:
        native_callback = _rt.make_callback(
            _C.native_callback_view_capture_result_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    ViewCaptureResult._from_c(a0.contents) if a0 else ViewCaptureResult()
                ),
            ),
        )
        raw = _C.native_screen_capturer_capture_view(
            _rt.handle_of(view),
            options._to_c(),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
        return raw

    @staticmethod
    def cancel_view_capture(request_id: ViewCaptureRequestId) -> bool:
        raw = _C.native_screen_capturer_cancel_view_capture(request_id)
        return raw

    @staticmethod
    def is_view_capture_pending(request_id: ViewCaptureRequestId) -> bool:
        raw = _C.native_screen_capturer_is_view_capture_pending(request_id)
        return raw
