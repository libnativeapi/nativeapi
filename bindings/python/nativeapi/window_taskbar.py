# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
"""Generated from window_taskbar.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt
from . import image as _image

TaskbarThumbnailButtonId = int


class TaskbarProgressState(enum.IntEnum):
    NONE = 0
    INDETERMINATE = 1
    NORMAL = 2
    PAUSED = 3
    ERROR = 4


class TaskbarFlashTarget(enum.IntEnum):
    ALL = 0
    CAPTION = 1
    TASKBAR = 2


@dataclass
class TaskbarFlashOptions:
    target: TaskbarFlashTarget = field(default_factory=lambda: TaskbarFlashTarget.ALL)
    count: int = 0
    timeout_ms: int = 0
    stop_on_foreground: bool = False

    @classmethod
    def _from_c(cls, raw: _C.native_taskbar_flash_options_t) -> TaskbarFlashOptions:
        return cls(
            _rt.to_enum(TaskbarFlashTarget, raw.target),
            raw.count,
            raw.timeout_ms,
            bool(raw.stop_on_foreground),
        )

    def _to_c(self) -> _C.native_taskbar_flash_options_t:
        raw = _C.native_taskbar_flash_options_t()
        raw.target = int(self.target)
        raw.count = self.count
        raw.timeout_ms = self.timeout_ms
        raw.stop_on_foreground = self.stop_on_foreground
        return raw


@dataclass(frozen=True)
class TaskbarEvent:
    """Base of every TaskbarEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_taskbar_event_t) -> TaskbarEvent | None:
        if raw.type == 0:
            return TaskbarThumbnailButtonClickedEvent(
                raw.data.thumbnail_button_clicked.button_id,
            )
        return None


@dataclass(frozen=True)
class TaskbarThumbnailButtonClickedEvent(TaskbarEvent):
    button_id: TaskbarThumbnailButtonId


class TaskbarThumbnailButton(_rt.NativeObject):
    """Owned reference to a native TaskbarThumbnailButton.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_taskbar_thumbnail_button_free)

    def __init__(self, icon: _image.Image | None, tooltip: str) -> None:
        handle = _C.native_taskbar_thumbnail_button_create(
            _rt.handle_of(icon),
            _rt.encode(tooltip),
        )
        if not handle:
            raise _rt.NativeApiError("failed to create a TaskbarThumbnailButton")
        self._adopt(handle)

    @property
    def id(self) -> TaskbarThumbnailButtonId:
        raw = _C.native_taskbar_thumbnail_button_get_id(self._handle)
        return raw

    def set_icon(self, icon: _image.Image | None) -> None:
        _C.native_taskbar_thumbnail_button_set_icon(self._handle, _rt.handle_of(icon))

    @property
    def icon(self) -> _image.Image | None:
        raw = _C.native_taskbar_thumbnail_button_get_icon(self._handle)
        return _image.Image._owned(raw)

    def set_tooltip(self, tooltip: str) -> None:
        _C.native_taskbar_thumbnail_button_set_tooltip(
            self._handle,
            _rt.encode(tooltip),
        )

    @property
    def tooltip(self) -> str:
        raw = _C.native_taskbar_thumbnail_button_get_tooltip(self._handle)
        return _rt.take_str(raw)

    def set_enabled(self, is_enabled: bool) -> None:
        _C.native_taskbar_thumbnail_button_set_enabled(self._handle, is_enabled)

    @property
    def is_enabled(self) -> bool:
        raw = _C.native_taskbar_thumbnail_button_is_enabled(self._handle)
        return raw

    def set_visible(self, is_visible: bool) -> None:
        _C.native_taskbar_thumbnail_button_set_visible(self._handle, is_visible)

    @property
    def is_visible(self) -> bool:
        raw = _C.native_taskbar_thumbnail_button_is_visible(self._handle)
        return raw

    def set_interactive(self, is_interactive: bool) -> None:
        _C.native_taskbar_thumbnail_button_set_interactive(self._handle, is_interactive)

    @property
    def is_interactive(self) -> bool:
        raw = _C.native_taskbar_thumbnail_button_is_interactive(self._handle)
        return raw

    def set_has_background(self, has_background: bool) -> None:
        _C.native_taskbar_thumbnail_button_set_has_background(
            self._handle,
            has_background,
        )

    @property
    def has_background(self) -> bool:
        raw = _C.native_taskbar_thumbnail_button_has_background(self._handle)
        return raw

    def set_dismiss_on_click(self, is_dismiss_on_click: bool) -> None:
        _C.native_taskbar_thumbnail_button_set_dismiss_on_click(
            self._handle,
            is_dismiss_on_click,
        )

    @property
    def is_dismiss_on_click(self) -> bool:
        raw = _C.native_taskbar_thumbnail_button_is_dismiss_on_click(self._handle)
        return raw

    @icon.setter
    def icon(self, value: _image.Image | None) -> None:
        self.set_icon(value)

    @tooltip.setter
    def tooltip(self, value: str) -> None:
        self.set_tooltip(value)

    def add_listener(self, callback: Callable[[TaskbarEvent], None]) -> int:
        """Calls `callback` with every TaskbarEvent this TaskbarThumbnailButton emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = TaskbarEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_taskbar_thumbnail_button_add_listener,
            _C.native_taskbar_event_callback_t,
            trampoline,
            self._handle,
        )

    def remove_listener(self, listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(
            _C.native_taskbar_thumbnail_button_remove_listener,
            listener_id,
            self._handle,
        )


class WindowTaskbar(_rt.NativeObject):
    """Owned reference to a native WindowTaskbar.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_window_taskbar_free)

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_window_taskbar_is_supported()
        return raw

    @staticmethod
    def get_max_thumbnail_button_count() -> int:
        raw = _C.native_window_taskbar_get_max_thumbnail_button_count()
        return raw

    def set_progress_state(self, state: TaskbarProgressState) -> bool:
        raw = _C.native_window_taskbar_set_progress_state(self._handle, int(state))
        return raw

    @property
    def progress_state(self) -> TaskbarProgressState:
        raw = _C.native_window_taskbar_get_progress_state(self._handle)
        return _rt.to_enum(TaskbarProgressState, raw)

    def set_progress_value(self, progress: float) -> bool:
        raw = _C.native_window_taskbar_set_progress_value(self._handle, progress)
        return raw

    @property
    def progress_value(self) -> float:
        raw = _C.native_window_taskbar_get_progress_value(self._handle)
        return raw

    def set_overlay_icon(self, icon: _image.Image | None, description: str) -> bool:
        raw = _C.native_window_taskbar_set_overlay_icon(
            self._handle,
            _rt.handle_of(icon),
            _rt.encode(description),
        )
        return raw

    @property
    def overlay_icon(self) -> _image.Image | None:
        raw = _C.native_window_taskbar_get_overlay_icon(self._handle)
        return _image.Image._owned(raw)

    @property
    def overlay_icon_description(self) -> str:
        raw = _C.native_window_taskbar_get_overlay_icon_description(self._handle)
        return _rt.take_str(raw)

    def set_thumbnail(self, thumbnail: _image.Image | None) -> bool:
        raw = _C.native_window_taskbar_set_thumbnail(
            self._handle,
            _rt.handle_of(thumbnail),
        )
        return raw

    @property
    def thumbnail(self) -> _image.Image | None:
        raw = _C.native_window_taskbar_get_thumbnail(self._handle)
        return _image.Image._owned(raw)

    def reset_thumbnail(self) -> bool:
        raw = _C.native_window_taskbar_reset_thumbnail(self._handle)
        return raw

    def add_thumbnail_button(self, button: TaskbarThumbnailButton | None) -> bool:
        raw = _C.native_window_taskbar_add_thumbnail_button(
            self._handle,
            _rt.handle_of(button),
        )
        return raw

    def insert_thumbnail_button(
        self,
        index: int,
        button: TaskbarThumbnailButton | None,
    ) -> bool:
        raw = _C.native_window_taskbar_insert_thumbnail_button(
            self._handle,
            index,
            _rt.handle_of(button),
        )
        return raw

    def remove_thumbnail_button(self, button: TaskbarThumbnailButton | None) -> bool:
        raw = _C.native_window_taskbar_remove_thumbnail_button(
            self._handle,
            _rt.handle_of(button),
        )
        return raw

    def remove_thumbnail_button_by_id(
        self,
        button_id: TaskbarThumbnailButtonId,
    ) -> bool:
        raw = _C.native_window_taskbar_remove_thumbnail_button_by_id(
            self._handle,
            button_id,
        )
        return raw

    def remove_thumbnail_button_at(self, index: int) -> bool:
        raw = _C.native_window_taskbar_remove_thumbnail_button_at(self._handle, index)
        return raw

    def clear_thumbnail_buttons(self) -> None:
        _C.native_window_taskbar_clear_thumbnail_buttons(self._handle)

    @property
    def thumbnail_button_count(self) -> int:
        raw = _C.native_window_taskbar_get_thumbnail_button_count(self._handle)
        return raw

    def get_thumbnail_button_at(self, index: int) -> TaskbarThumbnailButton | None:
        raw = _C.native_window_taskbar_get_thumbnail_button_at(self._handle, index)
        return TaskbarThumbnailButton._owned(raw)

    def get_thumbnail_button_by_id(
        self,
        button_id: TaskbarThumbnailButtonId,
    ) -> TaskbarThumbnailButton | None:
        raw = _C.native_window_taskbar_get_thumbnail_button_by_id(
            self._handle,
            button_id,
        )
        return TaskbarThumbnailButton._owned(raw)

    @property
    def all_thumbnail_buttons(self) -> list[TaskbarThumbnailButton]:
        raw = _C.native_window_taskbar_get_all_thumbnail_buttons(self._handle)
        return _rt.take_handles(
            raw,
            raw.taskbar_thumbnail_buttons,
            TaskbarThumbnailButton,
            _C.native_taskbar_thumbnail_button_list_release,
        )

    def start_flashing(self, options: TaskbarFlashOptions) -> bool:
        raw = _C.native_window_taskbar_start_flashing(self._handle, options._to_c())
        return raw

    def stop_flashing(self) -> bool:
        raw = _C.native_window_taskbar_stop_flashing(self._handle)
        return raw

    def add_listener(self, callback: Callable[[TaskbarEvent], None]) -> int:
        """Calls `callback` with every TaskbarEvent this WindowTaskbar emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = TaskbarEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_window_taskbar_add_listener,
            _C.native_taskbar_event_callback_t,
            trampoline,
            self._handle,
        )

    def remove_listener(self, listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(
            _C.native_window_taskbar_remove_listener,
            listener_id,
            self._handle,
        )
