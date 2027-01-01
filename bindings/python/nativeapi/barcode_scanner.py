# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from barcode_scanner.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass

from . import _capi as _C
from . import _runtime as _rt
from . import geometry as _geometry
from . import image as _image


class BarcodeFormat(enum.IntFlag):
    UNKNOWN = 0
    QR_CODE = 1
    AZTEC = 2
    DATA_MATRIX = 4
    PDF417 = 8
    CODE128 = 16
    CODE39 = 32
    CODE93 = 64
    CODABAR = 128
    EAN13 = 256
    EAN8 = 512
    ITF = 1024
    UPC_A = 2048
    UPC_E = 4096


class BarcodeScanStatus(enum.IntEnum):
    OK = 0
    CANCELLED = 1
    PERMISSION_DENIED = 2
    FAILED = 3
    UNSUPPORTED = 4


@dataclass
class BarcodeScanOptions:
    format_mask: int = 0
    allow_gallery_import: bool = False
    enable_auto_zoom: bool = False

    @classmethod
    def _from_c(cls, raw: _C.native_barcode_scan_options_t) -> BarcodeScanOptions:
        return cls(raw.format_mask, bool(raw.allow_gallery_import), bool(raw.enable_auto_zoom))

    def _to_c(self) -> _C.native_barcode_scan_options_t:
        raw = _C.native_barcode_scan_options_t()
        raw.format_mask = self.format_mask
        raw.allow_gallery_import = self.allow_gallery_import
        raw.enable_auto_zoom = self.enable_auto_zoom
        return raw


class Barcode(_rt.NativeObject):
    """Owned reference to a native Barcode.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_barcode_free)

    @property
    def format(self) -> BarcodeFormat:
        raw = _C.native_barcode_get_format(self._handle)
        return _rt.to_enum(BarcodeFormat, raw)

    @property
    def text(self) -> str:
        raw = _C.native_barcode_get_text(self._handle)
        return _rt.take_str(raw)

    @property
    def raw_bytes_base64(self) -> str:
        raw = _C.native_barcode_get_raw_bytes_base64(self._handle)
        return _rt.take_str(raw)

    @property
    def bounds(self) -> _geometry.Rectangle:
        raw = _C.native_barcode_get_bounds(self._handle)
        return _geometry.Rectangle._from_c(raw)


class BarcodeScanSession(_rt.NativeObject):
    """Owned reference to a native BarcodeScanSession.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_barcode_scan_session_free)

    @property
    def status(self) -> BarcodeScanStatus:
        raw = _C.native_barcode_scan_session_get_status(self._handle)
        return _rt.to_enum(BarcodeScanStatus, raw)

    @property
    def error_message(self) -> str:
        raw = _C.native_barcode_scan_session_get_error_message(self._handle)
        return _rt.take_str(raw)

    @property
    def barcodes(self) -> list[Barcode]:
        raw = _C.native_barcode_scan_session_get_barcodes(self._handle)
        return _rt.take_handles(raw, raw.barcodes, Barcode, _C.native_barcode_list_release)


class BarcodeScanner:
    """The process-wide BarcodeScanner; every member is static."""

    def __init__(self) -> None:
        raise TypeError("BarcodeScanner is a singleton; call its static methods")

    @staticmethod
    def is_system_scanner_supported() -> bool:
        raw = _C.native_barcode_scanner_is_system_scanner_supported()
        return raw

    @staticmethod
    def is_image_detection_supported() -> bool:
        raw = _C.native_barcode_scanner_is_image_detection_supported()
        return raw

    @staticmethod
    def scan_with_system_ui(
        options: BarcodeScanOptions,
        callback: Callable[[BarcodeScanSession | None], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_barcode_scan_session_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    BarcodeScanSession._owned(_rt.retain_handle(a0))
                ),
            ),
        )
        _C.native_barcode_scanner_scan_with_system_ui(
            options._to_c(),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def detect_in_image(
        image: _image.Image | None,
        format_mask: int,
        callback: Callable[[BarcodeScanSession | None], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_barcode_scan_session_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    BarcodeScanSession._owned(_rt.retain_handle(a0))
                ),
            ),
        )
        _C.native_barcode_scanner_detect_in_image(
            _rt.handle_of(image),
            format_mask,
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def generate_barcode(
        content: str,
        format: BarcodeFormat,
        pixel_size: _geometry.Size,
    ) -> _image.Image | None:
        raw = _C.native_barcode_scanner_generate_barcode(_rt.encode(content), int(format), pixel_size._to_c())
        return _image.Image._owned(raw)
