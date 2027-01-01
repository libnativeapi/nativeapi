# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from http_client.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt

HttpClientId = int


class HttpMethod(enum.IntEnum):
    GET = 0
    HEAD = 1


class HttpErrorCode(enum.IntEnum):
    NONE = 0
    CANCELLED = 1
    TIMEOUT = 2
    CONNECTION_FAILED = 3
    INVALID_URL = 4
    RESPONSE_TOO_LARGE = 5
    IO_ERROR = 6
    UNSUPPORTED = 7


@dataclass
class HttpRequestOptions:
    method: HttpMethod = field(default_factory=lambda: HttpMethod.GET)
    headers: dict[str, str] = field(default_factory=dict)
    range_start: int = 0
    range_end: int = 0
    timeout_ms: int = 0
    max_response_bytes: int = 0

    @classmethod
    def _from_c(cls, raw: _C.native_http_request_options_t) -> HttpRequestOptions:
        return cls(
            _rt.to_enum(HttpMethod, raw.method),
            _rt.read_str_map(raw.headers),
            raw.range_start,
            raw.range_end,
            raw.timeout_ms,
            raw.max_response_bytes,
        )

    def _to_c(self) -> _C.native_http_request_options_t:
        raw = _C.native_http_request_options_t()
        kept: list[object] = []
        raw.method = int(self.method)
        _headers_buf = _rt.str_map(self.headers)
        kept.append(_headers_buf)
        raw.headers = _headers_buf
        raw.range_start = self.range_start
        raw.range_end = self.range_end
        raw.timeout_ms = self.timeout_ms
        raw.max_response_bytes = self.max_response_bytes
        raw._keep = kept
        return raw


@dataclass
class HttpResponse:
    status_code: int = 0
    headers: dict[str, str] = field(default_factory=dict)
    body: bytes = b""
    content_length: int = 0
    bytes_received: int = 0
    error: HttpErrorCode = field(default_factory=lambda: HttpErrorCode.NONE)
    error_message: str = ""

    @classmethod
    def _from_c(cls, raw: _C.native_http_response_t) -> HttpResponse:
        return cls(
            raw.status_code,
            _rt.read_str_map(raw.headers),
            _rt.read_bytes(raw.body),
            raw.content_length,
            raw.bytes_received,
            _rt.to_enum(HttpErrorCode, raw.error),
            _rt.decode(raw.error_message),
        )

    def _to_c(self) -> _C.native_http_response_t:
        raw = _C.native_http_response_t()
        kept: list[object] = []
        raw.status_code = self.status_code
        _headers_buf = _rt.str_map(self.headers)
        kept.append(_headers_buf)
        raw.headers = _headers_buf
        _body_buf = _rt.bytes_owned(self.body)
        kept.append(_body_buf)
        raw.body = _body_buf
        raw.content_length = self.content_length
        raw.bytes_received = self.bytes_received
        raw.error = int(self.error)
        raw.error_message = _rt.encode(self.error_message)
        raw._keep = kept
        return raw


@dataclass(frozen=True)
class HttpClientEvent:
    """Base of every HttpClientEvent; listeners receive one of its subclasses."""

    client_id: HttpClientId

    @staticmethod
    def _from_c(raw: _C.native_http_client_event_t) -> HttpClientEvent | None:
        if raw.type == 0:
            return HttpClientProgressEvent(
                raw.client_id,
                raw.data.progress.bytes_received,
                raw.data.progress.content_length,
            )
        if raw.type == 1:
            return HttpClientResponseEvent(
                raw.client_id,
                raw.data.response.status_code,
                _rt.read_str_map(raw.data.response.headers),
                _rt.read_bytes(raw.data.response.body),
                raw.data.response.content_length,
                raw.data.response.bytes_received,
                _rt.to_enum(HttpErrorCode, raw.data.response.error),
                _rt.decode(raw.data.response.error_message),
                HttpResponse._from_c(raw.data.response.response),
            )
        return None


@dataclass(frozen=True)
class HttpClientProgressEvent(HttpClientEvent):
    bytes_received: int
    content_length: int


@dataclass(frozen=True)
class HttpClientResponseEvent(HttpClientEvent):
    status_code: int
    headers: dict[str, str]
    body: bytes
    content_length: int
    bytes_received: int
    error: HttpErrorCode
    error_message: str
    response: HttpResponse


class HttpClient(_rt.NativeObject):
    """Owned reference to a native HttpClient.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_http_client_free)

    def __init__(self) -> None:
        handle = _C.native_http_client_create()
        if not handle:
            raise _rt.NativeApiError("failed to create a HttpClient")
        self._adopt(handle)

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_http_client_is_supported()
        return raw

    @property
    def id(self) -> HttpClientId:
        raw = _C.native_http_client_get_id(self._handle)
        return raw

    def start(self, url: str, options: HttpRequestOptions) -> bool:
        raw = _C.native_http_client_start(self._handle, _rt.encode(url), options._to_c())
        return raw

    def cancel(self) -> None:
        _C.native_http_client_cancel(self._handle)

    @property
    def is_active(self) -> bool:
        raw = _C.native_http_client_is_active(self._handle)
        return raw

    @property
    def url(self) -> str:
        raw = _C.native_http_client_get_url(self._handle)
        return _rt.take_str(raw)

    def add_listener(self, callback: Callable[[HttpClientEvent], None]) -> int:
        """Calls `callback` with every HttpClientEvent this HttpClient emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = HttpClientEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_http_client_add_listener,
            _C.native_http_client_event_callback_t,
            trampoline,
            self._handle,
        )

    def remove_listener(self, listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_http_client_remove_listener, listener_id, self._handle)
