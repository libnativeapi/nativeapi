# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from clipboard.h."""

from __future__ import annotations

from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt
from . import image as _image


@dataclass
class ClipboardData:
    text: str | None = None
    html: str | None = None
    rtf: str | None = None
    image: _image.Image | None = None
    file_paths: list[str] = field(default_factory=list)
    is_concealed: bool = False
    is_local_only: bool = False

    @classmethod
    def _from_c(cls, raw: _C.native_clipboard_data_t) -> ClipboardData:
        return cls(
            None if raw.text is None else _rt.decode(raw.text),
            None if raw.html is None else _rt.decode(raw.html),
            None if raw.rtf is None else _rt.decode(raw.rtf),
            _image.Image._owned(_rt.retain_handle(raw.image)),
            _rt.read_str_list(raw.file_paths),
            bool(raw.is_concealed),
            bool(raw.is_local_only),
        )

    def _to_c(self) -> _C.native_clipboard_data_t:
        raw = _C.native_clipboard_data_t()
        kept: list[object] = []
        raw.text = _rt.encode_optional(self.text)
        raw.html = _rt.encode_optional(self.html)
        raw.rtf = _rt.encode_optional(self.rtf)
        raw.image = _rt.handle_of(self.image)
        _file_paths_buf = _rt.str_list(self.file_paths)
        kept.append(_file_paths_buf)
        raw.file_paths = _file_paths_buf
        raw.is_concealed = self.is_concealed
        raw.is_local_only = self.is_local_only
        raw._keep = kept
        return raw


@dataclass(frozen=True)
class ClipboardEvent:
    """Base of every ClipboardEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_clipboard_event_t) -> ClipboardEvent | None:
        if raw.type == 0:
            return ClipboardChangedEvent()
        return None


@dataclass(frozen=True)
class ClipboardChangedEvent(ClipboardEvent):
    pass


class Clipboard:
    """The process-wide Clipboard; every member is static."""

    def __init__(self) -> None:
        raise TypeError("Clipboard is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_clipboard_is_supported()
        return raw

    @staticmethod
    def is_change_monitoring_supported() -> bool:
        raw = _C.native_clipboard_is_change_monitoring_supported()
        return raw

    @staticmethod
    def read(callback: Callable[[bool, ClipboardData], None]) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_bool_clipboard_data_payload_t,
            lambda a0, a1, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    bool(a0),
                    (ClipboardData._from_c(a1.contents) if a1 else ClipboardData())
                ),
            ),
        )
        _C.native_clipboard_read(native_callback, _rt.user_data(native_callback), _rt.release_user_data)

    @staticmethod
    async def read_async() -> ClipboardData:
        return await _rt.read_async(Clipboard.read)

    @staticmethod
    def read_text(callback: Callable[[bool, str | None], None]) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_bool_std_optional_std_string_payload_t,
            lambda a0, a1, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    bool(a0),
                    None if a1 is None else _rt.decode(a1)
                ),
            ),
        )
        _C.native_clipboard_read_text(native_callback, _rt.user_data(native_callback), _rt.release_user_data)

    @staticmethod
    async def read_text_async() -> str | None:
        return await _rt.read_async(Clipboard.read_text)

    @staticmethod
    def read_html(callback: Callable[[bool, str | None], None]) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_bool_std_optional_std_string_payload_t,
            lambda a0, a1, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    bool(a0),
                    None if a1 is None else _rt.decode(a1)
                ),
            ),
        )
        _C.native_clipboard_read_html(native_callback, _rt.user_data(native_callback), _rt.release_user_data)

    @staticmethod
    async def read_html_async() -> str | None:
        return await _rt.read_async(Clipboard.read_html)

    @staticmethod
    def read_rtf(callback: Callable[[bool, str | None], None]) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_bool_std_optional_std_string_payload_t,
            lambda a0, a1, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    bool(a0),
                    None if a1 is None else _rt.decode(a1)
                ),
            ),
        )
        _C.native_clipboard_read_rtf(native_callback, _rt.user_data(native_callback), _rt.release_user_data)

    @staticmethod
    async def read_rtf_async() -> str | None:
        return await _rt.read_async(Clipboard.read_rtf)

    @staticmethod
    def read_image(callback: Callable[[bool, _image.Image | None], None]) -> None:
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
        _C.native_clipboard_read_image(native_callback, _rt.user_data(native_callback), _rt.release_user_data)

    @staticmethod
    async def read_image_async() -> _image.Image | None:
        return await _rt.read_async(Clipboard.read_image)

    @staticmethod
    def read_file_paths(callback: Callable[[bool, list[str]], None]) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_bool_std_vector_std_string_payload_t,
            lambda a0, a1, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    bool(a0),
                    (_rt.read_str_list(a1.contents) if a1 else [])
                ),
            ),
        )
        _C.native_clipboard_read_file_paths(native_callback, _rt.user_data(native_callback), _rt.release_user_data)

    @staticmethod
    async def read_file_paths_async() -> list[str]:
        return await _rt.read_async(Clipboard.read_file_paths)

    @staticmethod
    def read_format_base64(
        format: str,
        callback: Callable[[bool, str | None], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_bool_std_optional_std_string_payload_t,
            lambda a0, a1, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    bool(a0),
                    None if a1 is None else _rt.decode(a1)
                ),
            ),
        )
        _C.native_clipboard_read_format_base64(
            _rt.encode(format),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def write(data: ClipboardData) -> bool:
        if (
            not _rt.valid_clipboard_text(data.text)
            or not _rt.valid_clipboard_text(data.html)
            or not _rt.valid_clipboard_text(data.rtf)
            or any(not _rt.valid_clipboard_text(path) for path in data.file_paths)
        ):
            return False
        raw = _C.native_clipboard_write(data._to_c())
        return raw

    @staticmethod
    def write_text(text: str) -> bool:
        if not _rt.valid_clipboard_text(text):
            return False
        raw = _C.native_clipboard_write_text(_rt.encode(text))
        return raw

    @staticmethod
    def write_async(data: ClipboardData, callback: Callable[[bool], None]) -> None:
        if (
            not _rt.valid_clipboard_text(data.text)
            or not _rt.valid_clipboard_text(data.html)
            or not _rt.valid_clipboard_text(data.rtf)
            or any(not _rt.valid_clipboard_text(path) for path in data.file_paths)
        ):
            callback(False)
            return
        native_callback = _rt.make_callback(_C.native_bool_callback_t, lambda a0, _user_data: callback(bool(a0)))
        _C.native_clipboard_write_async(
            data._to_c(),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def write_text_async(text: str, callback: Callable[[bool], None]) -> None:
        if not _rt.valid_clipboard_text(text):
            callback(False)
            return
        native_callback = _rt.make_callback(_C.native_bool_callback_t, lambda a0, _user_data: callback(bool(a0)))
        _C.native_clipboard_write_text_async(
            _rt.encode(text),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def write_html(html: str) -> bool:
        if not _rt.valid_clipboard_text(html):
            return False
        raw = _C.native_clipboard_write_html(_rt.encode(html))
        return raw

    @staticmethod
    def write_rtf(rtf: str) -> bool:
        if not _rt.valid_clipboard_text(rtf):
            return False
        raw = _C.native_clipboard_write_rtf(_rt.encode(rtf))
        return raw

    @staticmethod
    def write_image(image: _image.Image | None) -> bool:
        raw = _C.native_clipboard_write_image(_rt.handle_of(image))
        return raw

    @staticmethod
    def write_file_paths(file_paths: list[str]) -> bool:
        if any(not _rt.valid_clipboard_text(path) for path in file_paths):
            return False
        raw = _C.native_clipboard_write_file_paths(_rt.str_list(file_paths))
        return raw

    @staticmethod
    def write_format_base64(format: str, base64_data: str) -> bool:
        if not _rt.valid_clipboard_text(format) or not _rt.valid_clipboard_text(base64_data):
            return False
        raw = _C.native_clipboard_write_format_base64(_rt.encode(format), _rt.encode(base64_data))
        return raw

    @staticmethod
    def clear() -> bool:
        raw = _C.native_clipboard_clear()
        return raw

    @staticmethod
    def get_change_count() -> int:
        raw = _C.native_clipboard_get_change_count()
        return raw

    @staticmethod
    def is_concealed() -> bool:
        raw = _C.native_clipboard_is_concealed()
        return raw

    @staticmethod
    def has_text() -> bool:
        raw = _C.native_clipboard_has_text()
        return raw

    @staticmethod
    def has_html() -> bool:
        raw = _C.native_clipboard_has_html()
        return raw

    @staticmethod
    def has_rtf() -> bool:
        raw = _C.native_clipboard_has_rtf()
        return raw

    @staticmethod
    def has_image() -> bool:
        raw = _C.native_clipboard_has_image()
        return raw

    @staticmethod
    def has_file_paths() -> bool:
        raw = _C.native_clipboard_has_file_paths()
        return raw

    @staticmethod
    def has_image_file() -> bool:
        raw = _C.native_clipboard_has_image_file()
        return raw

    @staticmethod
    def has_format(format: str) -> bool:
        raw = _C.native_clipboard_has_format(_rt.encode(format))
        return raw

    @staticmethod
    def is_monitoring() -> bool:
        raw = _C.native_clipboard_is_monitoring()
        return raw

    @staticmethod
    def add_listener(callback: Callable[[ClipboardEvent], None]) -> int:
        """Calls `callback` with every ClipboardEvent this Clipboard emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = ClipboardEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(_C.native_clipboard_add_listener, _C.native_clipboard_event_callback_t, trampoline)

    @staticmethod
    def remove_listener(listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_clipboard_remove_listener, listener_id)


class ClipboardScope(_rt.NativeObject):
    """Owned reference to a native ClipboardScope.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_clipboard_scope_free)

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_clipboard_scope_is_supported()
        return raw

    @staticmethod
    def create_unique() -> ClipboardScope | None:
        raw = _C.native_clipboard_scope_create_unique()
        return ClipboardScope._owned(raw)

    @staticmethod
    def from_name(name: str) -> ClipboardScope | None:
        raw = _C.native_clipboard_scope_from_name(_rt.encode(name))
        return ClipboardScope._owned(raw)

    @property
    def name(self) -> str:
        raw = _C.native_clipboard_scope_get_name(self._handle)
        return _rt.take_str(raw)

    @property
    def is_unique(self) -> bool:
        raw = _C.native_clipboard_scope_is_unique(self._handle)
        return raw

    @property
    def is_released(self) -> bool:
        raw = _C.native_clipboard_scope_is_released(self._handle)
        return raw

    def release(self) -> None:
        _C.native_clipboard_scope_release(self._handle)

    def read(self, callback: Callable[[bool, ClipboardData], None]) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_bool_clipboard_data_payload_t,
            lambda a0, a1, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    bool(a0),
                    (ClipboardData._from_c(a1.contents) if a1 else ClipboardData())
                ),
            ),
        )
        _C.native_clipboard_scope_read(
            self._handle,
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
    async def read_async(self) -> ClipboardData:
        return await _rt.read_async(self.read)

    def read_text(self, callback: Callable[[bool, str | None], None]) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_bool_std_optional_std_string_payload_t,
            lambda a0, a1, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    bool(a0),
                    None if a1 is None else _rt.decode(a1)
                ),
            ),
        )
        _C.native_clipboard_scope_read_text(
            self._handle,
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
    async def read_text_async(self) -> str | None:
        return await _rt.read_async(self.read_text)

    def read_html(self, callback: Callable[[bool, str | None], None]) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_bool_std_optional_std_string_payload_t,
            lambda a0, a1, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    bool(a0),
                    None if a1 is None else _rt.decode(a1)
                ),
            ),
        )
        _C.native_clipboard_scope_read_html(
            self._handle,
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
    async def read_html_async(self) -> str | None:
        return await _rt.read_async(self.read_html)

    def read_rtf(self, callback: Callable[[bool, str | None], None]) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_bool_std_optional_std_string_payload_t,
            lambda a0, a1, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    bool(a0),
                    None if a1 is None else _rt.decode(a1)
                ),
            ),
        )
        _C.native_clipboard_scope_read_rtf(
            self._handle,
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
    async def read_rtf_async(self) -> str | None:
        return await _rt.read_async(self.read_rtf)

    def read_image(self, callback: Callable[[bool, _image.Image | None], None]) -> None:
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
        _C.native_clipboard_scope_read_image(
            self._handle,
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
    async def read_image_async(self) -> _image.Image | None:
        return await _rt.read_async(self.read_image)

    def read_file_paths(self, callback: Callable[[bool, list[str]], None]) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_bool_std_vector_std_string_payload_t,
            lambda a0, a1, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    bool(a0),
                    (_rt.read_str_list(a1.contents) if a1 else [])
                ),
            ),
        )
        _C.native_clipboard_scope_read_file_paths(
            self._handle,
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
    async def read_file_paths_async(self) -> list[str]:
        return await _rt.read_async(self.read_file_paths)

    def read_format_base64(
        self,
        format: str,
        callback: Callable[[bool, str | None], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_bool_std_optional_std_string_payload_t,
            lambda a0, a1, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    bool(a0),
                    None if a1 is None else _rt.decode(a1)
                ),
            ),
        )
        _C.native_clipboard_scope_read_format_base64(
            self._handle,
            _rt.encode(format),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    def write(self, data: ClipboardData) -> bool:
        if (
            not _rt.valid_clipboard_text(data.text)
            or not _rt.valid_clipboard_text(data.html)
            or not _rt.valid_clipboard_text(data.rtf)
            or any(not _rt.valid_clipboard_text(path) for path in data.file_paths)
        ):
            return False
        raw = _C.native_clipboard_scope_write(self._handle, data._to_c())
        return raw

    def write_text(self, text: str) -> bool:
        if not _rt.valid_clipboard_text(text):
            return False
        raw = _C.native_clipboard_scope_write_text(self._handle, _rt.encode(text))
        return raw

    def write_html(self, html: str) -> bool:
        if not _rt.valid_clipboard_text(html):
            return False
        raw = _C.native_clipboard_scope_write_html(self._handle, _rt.encode(html))
        return raw

    def write_rtf(self, rtf: str) -> bool:
        if not _rt.valid_clipboard_text(rtf):
            return False
        raw = _C.native_clipboard_scope_write_rtf(self._handle, _rt.encode(rtf))
        return raw

    def write_image(self, image: _image.Image | None) -> bool:
        raw = _C.native_clipboard_scope_write_image(self._handle, _rt.handle_of(image))
        return raw

    def write_file_paths(self, file_paths: list[str]) -> bool:
        if any(not _rt.valid_clipboard_text(path) for path in file_paths):
            return False
        raw = _C.native_clipboard_scope_write_file_paths(self._handle, _rt.str_list(file_paths))
        return raw

    def write_format_base64(self, format: str, base64_data: str) -> bool:
        if not _rt.valid_clipboard_text(format) or not _rt.valid_clipboard_text(base64_data):
            return False
        raw = _C.native_clipboard_scope_write_format_base64(self._handle, _rt.encode(format), _rt.encode(base64_data))
        return raw

    def clear(self) -> bool:
        raw = _C.native_clipboard_scope_clear(self._handle)
        return raw

    @property
    def change_count(self) -> int:
        raw = _C.native_clipboard_scope_get_change_count(self._handle)
        return raw

    @property
    def is_concealed(self) -> bool:
        raw = _C.native_clipboard_scope_is_concealed(self._handle)
        return raw

    @property
    def has_text(self) -> bool:
        raw = _C.native_clipboard_scope_has_text(self._handle)
        return raw

    @property
    def has_html(self) -> bool:
        raw = _C.native_clipboard_scope_has_html(self._handle)
        return raw

    @property
    def has_rtf(self) -> bool:
        raw = _C.native_clipboard_scope_has_rtf(self._handle)
        return raw

    @property
    def has_image(self) -> bool:
        raw = _C.native_clipboard_scope_has_image(self._handle)
        return raw

    @property
    def has_file_paths(self) -> bool:
        raw = _C.native_clipboard_scope_has_file_paths(self._handle)
        return raw

    @property
    def has_image_file(self) -> bool:
        raw = _C.native_clipboard_scope_has_image_file(self._handle)
        return raw

    def has_format(self, format: str) -> bool:
        raw = _C.native_clipboard_scope_has_format(self._handle, _rt.encode(format))
        return raw

    @property
    def is_monitoring(self) -> bool:
        raw = _C.native_clipboard_scope_is_monitoring(self._handle)
        return raw

    def add_listener(self, callback: Callable[[ClipboardEvent], None]) -> int:
        """Calls `callback` with every ClipboardEvent this ClipboardScope emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = ClipboardEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_clipboard_scope_add_listener,
            _C.native_clipboard_event_callback_t,
            trampoline,
            self._handle,
        )

    def remove_listener(self, listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_clipboard_scope_remove_listener, listener_id, self._handle)
