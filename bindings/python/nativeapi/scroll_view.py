# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from scroll_view.h."""

from __future__ import annotations

from collections.abc import Callable

from . import _capi as _C
from . import _runtime as _rt
from . import geometry as _geometry
from . import view as _view


class ScrollView(_view.View):
    """Owned reference to a native ScrollView.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()

    def __init__(self) -> None:
        handle = _C.native_scroll_view_create()
        if not handle:
            raise _rt.NativeApiError("failed to create a ScrollView")
        self._adopt(handle)

    @property
    def content_view(self) -> _view.View | None:
        raw = _C.native_scroll_view_get_content_view(self._handle)
        return _view.View._owned(raw)

    def set_content_size(self, size: _geometry.Size) -> None:
        _C.native_scroll_view_set_content_size(self._handle, size._to_c())

    @property
    def content_size(self) -> _geometry.Size:
        raw = _C.native_scroll_view_get_content_size(self._handle)
        return _geometry.Size._from_c(raw)

    def set_scroll_axes(self, horizontal: bool, vertical: bool) -> None:
        _C.native_scroll_view_set_scroll_axes(self._handle, horizontal, vertical)

    @property
    def is_horizontal_scroll_enabled(self) -> bool:
        raw = _C.native_scroll_view_is_horizontal_scroll_enabled(self._handle)
        return raw

    @property
    def is_vertical_scroll_enabled(self) -> bool:
        raw = _C.native_scroll_view_is_vertical_scroll_enabled(self._handle)
        return raw

    def set_shows_scroll_indicators(self, show: bool) -> None:
        _C.native_scroll_view_set_shows_scroll_indicators(self._handle, show)

    @property
    def shows_scroll_indicators(self) -> bool:
        raw = _C.native_scroll_view_get_shows_scroll_indicators(self._handle)
        return raw

    def set_scroll_offset(self, offset: _geometry.Point, animated: bool) -> None:
        _C.native_scroll_view_set_scroll_offset(self._handle, offset._to_c(), animated)

    @property
    def scroll_offset(self) -> _geometry.Point:
        raw = _C.native_scroll_view_get_scroll_offset(self._handle)
        return _geometry.Point._from_c(raw)

    def set_scrolled_handler(
        self,
        handler: Callable[[float, float], None] | None,
    ) -> None:
        native_handler = _C.native_double_double_callback_t()
        if handler is not None:
            native_handler = _rt.make_callback(
                _C.native_double_double_callback_t,
                lambda a0, a1, _user_data: handler(a0, a1),
            )
        _C.native_scroll_view_set_scrolled_handler(
            self._handle,
            native_handler,
            _rt.user_data(native_handler),
            _rt.release_user_data,
        )

    @content_size.setter
    def content_size(self, value: _geometry.Size) -> None:
        self.set_content_size(value)

    @shows_scroll_indicators.setter
    def shows_scroll_indicators(self, value: bool) -> None:
        self.set_shows_scroll_indicators(value)
