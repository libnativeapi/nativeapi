# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from image.h."""

from __future__ import annotations

from dataclasses import dataclass

from . import _capi as _C
from . import _runtime as _rt
from . import geometry as _geometry


@dataclass
class ImageRGBABuffer:
    width: int = 0
    height: int = 0
    pixels: bytes = b""

    @classmethod
    def _from_c(cls, raw: _C.native_image_rgba_buffer_t) -> ImageRGBABuffer:
        return cls(raw.width, raw.height, _rt.read_bytes(raw.pixels))

    def _to_c(self) -> _C.native_image_rgba_buffer_t:
        raw = _C.native_image_rgba_buffer_t()
        kept: list[object] = []
        raw.width = self.width
        raw.height = self.height
        _pixels_buf = _rt.bytes_owned(self.pixels)
        kept.append(_pixels_buf)
        raw.pixels = _pixels_buf
        raw._keep = kept
        return raw


class Image(_rt.NativeObject):
    """Owned reference to a native Image.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_image_free)

    @staticmethod
    def from_file(file_path: str) -> Image | None:
        raw = _C.native_image_from_file(_rt.encode(file_path))
        return Image._owned(raw)

    @staticmethod
    def from_base64(base64_data: str) -> Image | None:
        raw = _C.native_image_from_base64(_rt.encode(base64_data))
        return Image._owned(raw)

    @staticmethod
    def from_bytes(data: bytes) -> Image | None:
        raw = _C.native_image_from_bytes(_rt.bytes_view(data))
        return Image._owned(raw)

    @property
    def size(self) -> _geometry.Size:
        raw = _C.native_image_get_size(self._handle)
        return _geometry.Size._from_c(raw)

    @property
    def format(self) -> str:
        raw = _C.native_image_get_format(self._handle)
        return _rt.take_str(raw)

    def to_base64(self) -> str:
        raw = _C.native_image_to_base64(self._handle)
        return _rt.take_str(raw)

    def to_png_data(self) -> bytes:
        raw = _C.native_image_to_png_data(self._handle)
        return _rt.take_bytes(raw)

    def make_thumbnail(self, max_pixel_size: int) -> Image | None:
        raw = _C.native_image_make_thumbnail(self._handle, max_pixel_size)
        return Image._owned(raw)

    def decode_oriented_rgba(self, max_dimension: int) -> ImageRGBABuffer:
        raw = _C.native_image_decode_oriented_rgba(self._handle, max_dimension)
        value = ImageRGBABuffer._from_c(raw)
        _C.native_image_rgba_buffer_free(_rt.byref(raw))
        return value

    def save_to_file(self, file_path: str) -> bool:
        raw = _C.native_image_save_to_file(self._handle, _rt.encode(file_path))
        return raw

    @property
    def native_object(self) -> int | None:
        """The platform object behind this handle (NSWindow*, HWND, ...)."""
        return _C.native_image_get_native_object(self._handle)
