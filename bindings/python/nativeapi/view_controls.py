# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
"""Generated from view_controls.h."""

from __future__ import annotations

import enum
from collections.abc import Callable

from . import _capi as _C
from . import _runtime as _rt
from . import view as _view


class SeparatorOrientation(enum.IntEnum):
    HORIZONTAL = 0
    VERTICAL = 1


class Toggle(_view.View):
    """Owned reference to a native Toggle.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()

    def __init__(self, is_checked: bool) -> None:
        handle = _C.native_toggle_create(is_checked)
        if not handle:
            raise _rt.NativeApiError("failed to create a Toggle")
        self._adopt(handle)

    def set_checked(self, is_checked: bool) -> None:
        _C.native_toggle_set_checked(self._handle, is_checked)

    @property
    def is_checked(self) -> bool:
        raw = _C.native_toggle_is_checked(self._handle)
        return raw

    def set_changed_handler(self, handler: Callable[[bool], None] | None) -> None:
        native_handler = _C.native_bool_callback_t()
        if handler is not None:
            native_handler = _rt.make_callback(
                _C.native_bool_callback_t,
                lambda a0, _user_data: handler(bool(a0)),
            )
        _C.native_toggle_set_changed_handler(
            self._handle,
            native_handler,
            _rt.user_data(native_handler),
            _rt.release_user_data,
        )


class Checkbox(_view.View):
    """Owned reference to a native Checkbox.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()

    def __init__(self, text: str, is_checked: bool) -> None:
        handle = _C.native_checkbox_create(_rt.encode(text), is_checked)
        if not handle:
            raise _rt.NativeApiError("failed to create a Checkbox")
        self._adopt(handle)

    def set_text(self, text: str) -> None:
        _C.native_checkbox_set_text(self._handle, _rt.encode(text))

    @property
    def text(self) -> str:
        raw = _C.native_checkbox_get_text(self._handle)
        return _rt.take_str(raw)

    def set_checked(self, is_checked: bool) -> None:
        _C.native_checkbox_set_checked(self._handle, is_checked)

    @property
    def is_checked(self) -> bool:
        raw = _C.native_checkbox_is_checked(self._handle)
        return raw

    def set_changed_handler(self, handler: Callable[[bool], None] | None) -> None:
        native_handler = _C.native_bool_callback_t()
        if handler is not None:
            native_handler = _rt.make_callback(
                _C.native_bool_callback_t,
                lambda a0, _user_data: handler(bool(a0)),
            )
        _C.native_checkbox_set_changed_handler(
            self._handle,
            native_handler,
            _rt.user_data(native_handler),
            _rt.release_user_data,
        )

    @text.setter
    def text(self, value: str) -> None:
        self.set_text(value)


class Slider(_view.View):
    """Owned reference to a native Slider.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()

    def __init__(self, min_value: float, max_value: float, value: float) -> None:
        handle = _C.native_slider_create(min_value, max_value, value)
        if not handle:
            raise _rt.NativeApiError("failed to create a Slider")
        self._adopt(handle)

    def set_value(self, value: float) -> None:
        _C.native_slider_set_value(self._handle, value)

    @property
    def value(self) -> float:
        raw = _C.native_slider_get_value(self._handle)
        return raw

    def set_range(self, min_value: float, max_value: float) -> None:
        _C.native_slider_set_range(self._handle, min_value, max_value)

    @property
    def minimum_value(self) -> float:
        raw = _C.native_slider_get_minimum_value(self._handle)
        return raw

    @property
    def maximum_value(self) -> float:
        raw = _C.native_slider_get_maximum_value(self._handle)
        return raw

    def set_step(self, step: float) -> None:
        _C.native_slider_set_step(self._handle, step)

    @property
    def step(self) -> float:
        raw = _C.native_slider_get_step(self._handle)
        return raw

    def set_value_changed_handler(
        self,
        handler: Callable[[float], None] | None,
    ) -> None:
        native_handler = _C.native_double_callback_t()
        if handler is not None:
            native_handler = _rt.make_callback(
                _C.native_double_callback_t,
                lambda a0, _user_data: handler(a0),
            )
        _C.native_slider_set_value_changed_handler(
            self._handle,
            native_handler,
            _rt.user_data(native_handler),
            _rt.release_user_data,
        )

    @value.setter
    def value(self, value: float) -> None:
        self.set_value(value)

    @step.setter
    def step(self, value: float) -> None:
        self.set_step(value)


class Picker(_view.View):
    """Owned reference to a native Picker.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()

    def __init__(self) -> None:
        handle = _C.native_picker_create()
        if not handle:
            raise _rt.NativeApiError("failed to create a Picker")
        self._adopt(handle)

    def set_items(self, items: list[str]) -> None:
        _C.native_picker_set_items(self._handle, _rt.str_list(items))

    @property
    def items(self) -> list[str]:
        raw = _C.native_picker_get_items(self._handle)
        return _rt.take_str_list(raw)

    def set_selected_index(self, index: int) -> None:
        _C.native_picker_set_selected_index(self._handle, index)

    @property
    def selected_index(self) -> int:
        raw = _C.native_picker_get_selected_index(self._handle)
        return raw

    def set_selection_changed_handler(
        self,
        handler: Callable[[int], None] | None,
    ) -> None:
        native_handler = _C.native_int_callback_t()
        if handler is not None:
            native_handler = _rt.make_callback(
                _C.native_int_callback_t,
                lambda a0, _user_data: handler(a0),
            )
        _C.native_picker_set_selection_changed_handler(
            self._handle,
            native_handler,
            _rt.user_data(native_handler),
            _rt.release_user_data,
        )

    @items.setter
    def items(self, value: list[str]) -> None:
        self.set_items(value)

    @selected_index.setter
    def selected_index(self, value: int) -> None:
        self.set_selected_index(value)


class ProgressBar(_view.View):
    """Owned reference to a native ProgressBar.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()

    def __init__(self, value: float) -> None:
        handle = _C.native_progress_bar_create(value)
        if not handle:
            raise _rt.NativeApiError("failed to create a ProgressBar")
        self._adopt(handle)

    def set_value(self, value: float) -> None:
        _C.native_progress_bar_set_value(self._handle, value)

    @property
    def value(self) -> float:
        raw = _C.native_progress_bar_get_value(self._handle)
        return raw

    def set_indeterminate(self, is_indeterminate: bool) -> None:
        _C.native_progress_bar_set_indeterminate(self._handle, is_indeterminate)

    @property
    def is_indeterminate(self) -> bool:
        raw = _C.native_progress_bar_is_indeterminate(self._handle)
        return raw

    @value.setter
    def value(self, value: float) -> None:
        self.set_value(value)


class Separator(_view.View):
    """Owned reference to a native Separator.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()

    def __init__(self, orientation: SeparatorOrientation) -> None:
        handle = _C.native_separator_create(int(orientation))
        if not handle:
            raise _rt.NativeApiError("failed to create a Separator")
        self._adopt(handle)

    def set_orientation(self, orientation: SeparatorOrientation) -> None:
        _C.native_separator_set_orientation(self._handle, int(orientation))

    @property
    def orientation(self) -> SeparatorOrientation:
        raw = _C.native_separator_get_orientation(self._handle)
        return _rt.to_enum(SeparatorOrientation, raw)

    @orientation.setter
    def orientation(self, value: SeparatorOrientation) -> None:
        self.set_orientation(value)
