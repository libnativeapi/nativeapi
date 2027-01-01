# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from share_manager.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt
from . import geometry as _geometry
from . import image as _image
from . import window as _window


class ShareStatus(enum.IntEnum):
    NONE = 0
    COMPLETED = 1
    CANCELED = 2
    FAILED = 3
    UNSUPPORTED = 4


@dataclass
class ShareContent:
    text: str | None = None
    url: str | None = None
    title: str | None = None
    image: _image.Image | None = None
    file_paths: list[str] = field(default_factory=list)
    mime_type: str = ""
    parent_window: _window.Window | None = None

    @classmethod
    def _from_c(cls, raw: _C.native_share_content_t) -> ShareContent:
        return cls(
            None if raw.text is None else _rt.decode(raw.text),
            None if raw.url is None else _rt.decode(raw.url),
            None if raw.title is None else _rt.decode(raw.title),
            _image.Image._owned(_rt.retain_handle(raw.image)),
            _rt.read_str_list(raw.file_paths),
            _rt.decode(raw.mime_type),
            _window.Window._owned(_rt.retain_handle(raw.parent_window)),
        )

    def _to_c(self) -> _C.native_share_content_t:
        raw = _C.native_share_content_t()
        kept: list[object] = []
        raw.text = _rt.encode_optional(self.text)
        raw.url = _rt.encode_optional(self.url)
        raw.title = _rt.encode_optional(self.title)
        raw.image = _rt.handle_of(self.image)
        _file_paths_buf = _rt.str_list(self.file_paths)
        kept.append(_file_paths_buf)
        raw.file_paths = _file_paths_buf
        raw.mime_type = _rt.encode(self.mime_type)
        raw.parent_window = _rt.handle_of(self.parent_window)
        raw._keep = kept
        return raw


@dataclass
class ShareResult:
    status: ShareStatus = field(default_factory=lambda: ShareStatus.NONE)
    chosen_target: str = ""
    error_message: str = ""

    @classmethod
    def _from_c(cls, raw: _C.native_share_result_t) -> ShareResult:
        return cls(_rt.to_enum(ShareStatus, raw.status), _rt.decode(raw.chosen_target), _rt.decode(raw.error_message))

    def _to_c(self) -> _C.native_share_result_t:
        raw = _C.native_share_result_t()
        raw.status = int(self.status)
        raw.chosen_target = _rt.encode(self.chosen_target)
        raw.error_message = _rt.encode(self.error_message)
        return raw


class ShareManager:
    """The process-wide ShareManager; every member is static."""

    def __init__(self) -> None:
        raise TypeError("ShareManager is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_share_manager_is_supported()
        return raw

    @staticmethod
    def share(content: ShareContent, callback: Callable[[ShareResult], None]) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_share_result_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    ShareResult._from_c(a0.contents) if a0 else ShareResult()
                ),
            ),
        )
        _C.native_share_manager_share(
            content._to_c(),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def share_anchored(
        content: ShareContent,
        anchor_rect: _geometry.Rectangle,
        callback: Callable[[ShareResult], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_share_result_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    ShareResult._from_c(a0.contents) if a0 else ShareResult()
                ),
            ),
        )
        _C.native_share_manager_share_anchored(
            content._to_c(),
            anchor_rect._to_c(),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
