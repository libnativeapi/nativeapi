# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from web_auth_session.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt
from . import window as _window


class WebAuthStatus(enum.IntEnum):
    COMPLETED = 0
    USER_CANCELED = 1
    INVALID_URL = 2
    PRESENTATION_CONTEXT_MISSING = 3
    SESSION_ALREADY_ACTIVE = 4
    BROWSER_UNAVAILABLE = 5
    FAILED = 6


@dataclass
class WebAuthResult:
    status: WebAuthStatus = field(default_factory=lambda: WebAuthStatus.COMPLETED)
    callback_url: str = ""
    error_message: str = ""

    @classmethod
    def _from_c(cls, raw: _C.native_web_auth_result_t) -> WebAuthResult:
        return cls(_rt.to_enum(WebAuthStatus, raw.status), _rt.decode(raw.callback_url), _rt.decode(raw.error_message))

    def _to_c(self) -> _C.native_web_auth_result_t:
        raw = _C.native_web_auth_result_t()
        raw.status = int(self.status)
        raw.callback_url = _rt.encode(self.callback_url)
        raw.error_message = _rt.encode(self.error_message)
        return raw


class WebAuthSession(_rt.NativeObject):
    """Owned reference to a native WebAuthSession.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_web_auth_session_free)

    def __init__(self, auth_url: str, callback_scheme: str) -> None:
        handle = _C.native_web_auth_session_create(_rt.encode(auth_url), _rt.encode(callback_scheme))
        if not handle:
            raise _rt.NativeApiError("failed to create a WebAuthSession")
        self._adopt(handle)

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_web_auth_session_is_supported()
        return raw

    @staticmethod
    def is_ephemeral_supported() -> bool:
        raw = _C.native_web_auth_session_is_ephemeral_supported()
        return raw

    @property
    def auth_url(self) -> str:
        raw = _C.native_web_auth_session_get_auth_url(self._handle)
        return _rt.take_str(raw)

    @property
    def callback_scheme(self) -> str:
        raw = _C.native_web_auth_session_get_callback_scheme(self._handle)
        return _rt.take_str(raw)

    def set_callback_https_target(self, host: str, path: str) -> None:
        _C.native_web_auth_session_set_callback_https_target(self._handle, _rt.encode(host), _rt.encode(path))

    @property
    def callback_https_host(self) -> str:
        raw = _C.native_web_auth_session_get_callback_https_host(self._handle)
        return _rt.take_str(raw)

    @property
    def callback_https_path(self) -> str:
        raw = _C.native_web_auth_session_get_callback_https_path(self._handle)
        return _rt.take_str(raw)

    def set_prefers_ephemeral(self, is_ephemeral: bool) -> None:
        _C.native_web_auth_session_set_prefers_ephemeral(self._handle, is_ephemeral)

    @property
    def is_prefers_ephemeral(self) -> bool:
        raw = _C.native_web_auth_session_is_prefers_ephemeral(self._handle)
        return raw

    def set_parent_window(self, window: _window.Window | None) -> None:
        _C.native_web_auth_session_set_parent_window(self._handle, _rt.handle_of(window))

    @property
    def parent_window(self) -> _window.Window | None:
        raw = _C.native_web_auth_session_get_parent_window(self._handle)
        return _window.Window._owned(raw)

    @property
    def is_active(self) -> bool:
        raw = _C.native_web_auth_session_is_active(self._handle)
        return raw

    def start(self, callback: Callable[[WebAuthResult], None]) -> bool:
        native_callback = _rt.make_callback(
            _C.native_callback_web_auth_result_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    WebAuthResult._from_c(a0.contents) if a0 else WebAuthResult()
                ),
            ),
        )
        raw = _C.native_web_auth_session_start(
            self._handle,
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
        return raw

    def cancel(self) -> None:
        _C.native_web_auth_session_cancel(self._handle)

    @parent_window.setter
    def parent_window(self, value: _window.Window | None) -> None:
        self.set_parent_window(value)
