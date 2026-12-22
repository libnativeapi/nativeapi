# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
"""Generated from virtual_list.h."""

from __future__ import annotations

from collections.abc import Callable

from . import _capi as _C
from . import _runtime as _rt
from . import geometry as _geometry
from . import view as _view


class VirtualList(_view.View):
    """Owned reference to a native VirtualList.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()

    def __init__(self) -> None:
        handle = _C.native_virtual_list_create()
        if not handle:
            raise _rt.NativeApiError("failed to create a VirtualList")
        self._adopt(handle)

    def set_item_count(self, count: int) -> None:
        _C.native_virtual_list_set_item_count(self._handle, count)

    @property
    def item_count(self) -> int:
        raw = _C.native_virtual_list_get_item_count(self._handle)
        return raw

    def set_vertical(self, is_vertical: bool) -> None:
        _C.native_virtual_list_set_vertical(self._handle, is_vertical)

    @property
    def is_vertical(self) -> bool:
        raw = _C.native_virtual_list_is_vertical(self._handle)
        return raw

    def set_spacing(self, spacing: float) -> None:
        _C.native_virtual_list_set_spacing(self._handle, spacing)

    @property
    def spacing(self) -> float:
        raw = _C.native_virtual_list_get_spacing(self._handle)
        return raw

    def set_estimated_item_extent(self, extent: float) -> None:
        _C.native_virtual_list_set_estimated_item_extent(self._handle, extent)

    @property
    def estimated_item_extent(self) -> float:
        raw = _C.native_virtual_list_get_estimated_item_extent(self._handle)
        return raw

    def set_slot_content_view(
        self,
        slot_id: int,
        content_view: _view.View | None,
    ) -> None:
        _C.native_virtual_list_set_slot_content_view(
            self._handle,
            slot_id,
            _rt.handle_of(content_view),
        )

    def set_slot_extent(self, slot_id: int, extent: float) -> None:
        _C.native_virtual_list_set_slot_extent(self._handle, slot_id, extent)

    def get_slot_frame(self, slot_id: int) -> _geometry.Rectangle:
        raw = _C.native_virtual_list_get_slot_frame(self._handle, slot_id)
        return _geometry.Rectangle._from_c(raw)

    @property
    def scroll_offset(self) -> _geometry.Point:
        raw = _C.native_virtual_list_get_scroll_offset(self._handle)
        return _geometry.Point._from_c(raw)

    def scroll_to_index(self, index: int, animated: bool) -> None:
        _C.native_virtual_list_scroll_to_index(self._handle, index, animated)

    def reload_data(self) -> None:
        _C.native_virtual_list_reload_data(self._handle)

    def set_bind_slot_handler(self, handler: Callable[[int, int], None] | None) -> None:
        native_handler = _C.native_longlong_int_callback_t()
        if handler is not None:
            native_handler = _rt.make_callback(
                _C.native_longlong_int_callback_t,
                lambda a0, a1, _user_data: handler(a0, a1),
            )
        _C.native_virtual_list_set_bind_slot_handler(
            self._handle,
            native_handler,
            _rt.user_data(native_handler),
            _rt.release_user_data,
        )

    def set_recycle_slot_handler(self, handler: Callable[[int], None] | None) -> None:
        native_handler = _C.native_longlong_callback_t()
        if handler is not None:
            native_handler = _rt.make_callback(
                _C.native_longlong_callback_t,
                lambda a0, _user_data: handler(a0),
            )
        _C.native_virtual_list_set_recycle_slot_handler(
            self._handle,
            native_handler,
            _rt.user_data(native_handler),
            _rt.release_user_data,
        )

    def set_teardown_slot_handler(self, handler: Callable[[int], None] | None) -> None:
        native_handler = _C.native_longlong_callback_t()
        if handler is not None:
            native_handler = _rt.make_callback(
                _C.native_longlong_callback_t,
                lambda a0, _user_data: handler(a0),
            )
        _C.native_virtual_list_set_teardown_slot_handler(
            self._handle,
            native_handler,
            _rt.user_data(native_handler),
            _rt.release_user_data,
        )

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
        _C.native_virtual_list_set_scrolled_handler(
            self._handle,
            native_handler,
            _rt.user_data(native_handler),
            _rt.release_user_data,
        )

    @item_count.setter
    def item_count(self, value: int) -> None:
        self.set_item_count(value)

    @spacing.setter
    def spacing(self, value: float) -> None:
        self.set_spacing(value)

    @estimated_item_extent.setter
    def estimated_item_extent(self, value: float) -> None:
        self.set_estimated_item_extent(value)
