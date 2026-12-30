# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from system_colors.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt
from . import color as _color
from . import window as _window


class SystemColorRole(enum.IntEnum):
    PRIMARY_TEXT = 0
    SECONDARY_TEXT = 1
    DISABLED_TEXT = 2
    WINDOW_BACKGROUND = 3
    CONTROL_BACKGROUND = 4
    SEPARATOR = 5
    ACCENT = 6
    SELECTED_BACKGROUND = 7
    SELECTED_TEXT = 8
    UNFOCUSED_SELECTED_BACKGROUND = 9
    UNFOCUSED_SELECTED_TEXT = 10
    FOCUS_RING = 11


class SystemColorSpace(enum.IntEnum):
    UNKNOWN = 0
    SRGB = 1


class SystemColorSource(enum.IntEnum):
    MISSING = 0
    NATIVE = 1
    HIGH_CONTRAST = 2
    DERIVED = 3
    SYSTEM_FALLBACK = 4


class SystemColorBackend(enum.IntEnum):
    AUTO = 0
    NATIVE = 1
    WIN_UI3 = 2


class SystemColorChangeReason(enum.IntEnum):
    UNKNOWN = 0
    THEME = 1
    ACCENT_COLOR = 2
    HIGH_CONTRAST = 3
    WINDOW_ACTIVATION = 4
    WINDOW_APPEARANCE = 5


@dataclass
class SystemColorEntry:
    available: bool = False
    color: _color.Color = field(default_factory=lambda: _color.Color())
    source: SystemColorSource = field(default_factory=lambda: SystemColorSource.MISSING)

    @classmethod
    def _from_c(cls, raw: _C.native_system_color_entry_t) -> SystemColorEntry:
        return cls(bool(raw.available), _color.Color._from_c(raw.color), _rt.to_enum(SystemColorSource, raw.source))

    def _to_c(self) -> _C.native_system_color_entry_t:
        raw = _C.native_system_color_entry_t()
        kept: list[object] = []
        raw.available = self.available
        _color_buf = self.color._to_c()
        kept.append(_color_buf)
        raw.color = _color_buf
        raw.source = int(self.source)
        raw._keep = kept
        return raw


@dataclass
class SystemColorsSnapshot:
    valid: bool = False
    window_id: _window.WindowId = 0
    backend: SystemColorBackend = field(default_factory=lambda: SystemColorBackend.AUTO)
    color_space: SystemColorSpace = (
        field(default_factory=lambda: SystemColorSpace.UNKNOWN)
    )
    effective_brightness: _window.Brightness = (
        field(default_factory=lambda: _window.Brightness.SYSTEM)
    )
    high_contrast: bool = False
    window_active: bool = False
    per_window_appearance_supported: bool = False
    primary_text: SystemColorEntry = field(default_factory=lambda: SystemColorEntry())
    secondary_text: SystemColorEntry = field(default_factory=lambda: SystemColorEntry())
    disabled_text: SystemColorEntry = field(default_factory=lambda: SystemColorEntry())
    window_background: SystemColorEntry = (
        field(default_factory=lambda: SystemColorEntry())
    )
    control_background: SystemColorEntry = (
        field(default_factory=lambda: SystemColorEntry())
    )
    separator: SystemColorEntry = field(default_factory=lambda: SystemColorEntry())
    accent: SystemColorEntry = field(default_factory=lambda: SystemColorEntry())
    selected_background: SystemColorEntry = (
        field(default_factory=lambda: SystemColorEntry())
    )
    selected_text: SystemColorEntry = field(default_factory=lambda: SystemColorEntry())
    unfocused_selected_background: SystemColorEntry = (
        field(default_factory=lambda: SystemColorEntry())
    )
    unfocused_selected_text: SystemColorEntry = (
        field(default_factory=lambda: SystemColorEntry())
    )
    focus_ring: SystemColorEntry = field(default_factory=lambda: SystemColorEntry())

    @classmethod
    def _from_c(cls, raw: _C.native_system_colors_snapshot_t) -> SystemColorsSnapshot:
        return cls(
            bool(raw.valid),
            raw.window_id,
            _rt.to_enum(SystemColorBackend, raw.backend),
            _rt.to_enum(SystemColorSpace, raw.color_space),
            _rt.to_enum(_window.Brightness, raw.effective_brightness),
            bool(raw.high_contrast),
            bool(raw.window_active),
            bool(raw.per_window_appearance_supported),
            SystemColorEntry._from_c(raw.primary_text),
            SystemColorEntry._from_c(raw.secondary_text),
            SystemColorEntry._from_c(raw.disabled_text),
            SystemColorEntry._from_c(raw.window_background),
            SystemColorEntry._from_c(raw.control_background),
            SystemColorEntry._from_c(raw.separator),
            SystemColorEntry._from_c(raw.accent),
            SystemColorEntry._from_c(raw.selected_background),
            SystemColorEntry._from_c(raw.selected_text),
            SystemColorEntry._from_c(raw.unfocused_selected_background),
            SystemColorEntry._from_c(raw.unfocused_selected_text),
            SystemColorEntry._from_c(raw.focus_ring),
        )

    def _to_c(self) -> _C.native_system_colors_snapshot_t:
        raw = _C.native_system_colors_snapshot_t()
        kept: list[object] = []
        raw.valid = self.valid
        raw.window_id = self.window_id
        raw.backend = int(self.backend)
        raw.color_space = int(self.color_space)
        raw.effective_brightness = int(self.effective_brightness)
        raw.high_contrast = self.high_contrast
        raw.window_active = self.window_active
        raw.per_window_appearance_supported = self.per_window_appearance_supported
        _primary_text_buf = self.primary_text._to_c()
        kept.append(_primary_text_buf)
        raw.primary_text = _primary_text_buf
        _secondary_text_buf = self.secondary_text._to_c()
        kept.append(_secondary_text_buf)
        raw.secondary_text = _secondary_text_buf
        _disabled_text_buf = self.disabled_text._to_c()
        kept.append(_disabled_text_buf)
        raw.disabled_text = _disabled_text_buf
        _window_background_buf = self.window_background._to_c()
        kept.append(_window_background_buf)
        raw.window_background = _window_background_buf
        _control_background_buf = self.control_background._to_c()
        kept.append(_control_background_buf)
        raw.control_background = _control_background_buf
        _separator_buf = self.separator._to_c()
        kept.append(_separator_buf)
        raw.separator = _separator_buf
        _accent_buf = self.accent._to_c()
        kept.append(_accent_buf)
        raw.accent = _accent_buf
        _selected_background_buf = self.selected_background._to_c()
        kept.append(_selected_background_buf)
        raw.selected_background = _selected_background_buf
        _selected_text_buf = self.selected_text._to_c()
        kept.append(_selected_text_buf)
        raw.selected_text = _selected_text_buf
        _unfocused_selected_background_buf = self.unfocused_selected_background._to_c()
        kept.append(_unfocused_selected_background_buf)
        raw.unfocused_selected_background = _unfocused_selected_background_buf
        _unfocused_selected_text_buf = self.unfocused_selected_text._to_c()
        kept.append(_unfocused_selected_text_buf)
        raw.unfocused_selected_text = _unfocused_selected_text_buf
        _focus_ring_buf = self.focus_ring._to_c()
        kept.append(_focus_ring_buf)
        raw.focus_ring = _focus_ring_buf
        raw._keep = kept
        return raw

    def get_color(self, role: SystemColorRole) -> SystemColorEntry:
        raw = _C.native_system_colors_snapshot_get_color(self._to_c(), int(role))
        value = SystemColorEntry._from_c(raw)
        _C.native_system_color_entry_free(_rt.byref(raw))
        return value


@dataclass(frozen=True)
class SystemColorsEvent:
    """Base of every SystemColorsEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_system_colors_event_t) -> SystemColorsEvent | None:
        if raw.type == 0:
            return SystemColorsChangedEvent(
                raw.data.changed.window_id,
                _rt.to_enum(SystemColorChangeReason, raw.data.changed.change_reason),
                SystemColorsSnapshot._from_c(raw.data.changed.snapshot),
            )
        return None


@dataclass(frozen=True)
class SystemColorsChangedEvent(SystemColorsEvent):
    window_id: _window.WindowId
    change_reason: SystemColorChangeReason
    snapshot: SystemColorsSnapshot


class SystemColors:
    """The process-wide SystemColors; every member is static."""

    def __init__(self) -> None:
        raise TypeError("SystemColors is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_system_colors_is_supported()
        return raw

    @staticmethod
    def is_backend_supported(backend: SystemColorBackend) -> bool:
        raw = _C.native_system_colors_is_backend_supported(int(backend))
        return raw

    @staticmethod
    def is_per_window_appearance_supported(backend: SystemColorBackend) -> bool:
        raw = _C.native_system_colors_is_per_window_appearance_supported(int(backend))
        return raw

    @staticmethod
    def get_system_snapshot(backend: SystemColorBackend) -> SystemColorsSnapshot:
        raw = _C.native_system_colors_get_system_snapshot(int(backend))
        value = SystemColorsSnapshot._from_c(raw)
        _C.native_system_colors_snapshot_free(_rt.byref(raw))
        return value

    @staticmethod
    def get_window_snapshot(
        window: _window.Window | None,
        backend: SystemColorBackend,
    ) -> SystemColorsSnapshot:
        raw = _C.native_system_colors_get_window_snapshot(_rt.handle_of(window), int(backend))
        value = SystemColorsSnapshot._from_c(raw)
        _C.native_system_colors_snapshot_free(_rt.byref(raw))
        return value

    @staticmethod
    def get_system_color(
        role: SystemColorRole,
        backend: SystemColorBackend,
    ) -> SystemColorEntry:
        raw = _C.native_system_colors_get_system_color(int(role), int(backend))
        value = SystemColorEntry._from_c(raw)
        _C.native_system_color_entry_free(_rt.byref(raw))
        return value

    @staticmethod
    def get_window_color(
        window: _window.Window | None,
        role: SystemColorRole,
        backend: SystemColorBackend,
    ) -> SystemColorEntry:
        raw = _C.native_system_colors_get_window_color(_rt.handle_of(window), int(role), int(backend))
        value = SystemColorEntry._from_c(raw)
        _C.native_system_color_entry_free(_rt.byref(raw))
        return value

    @staticmethod
    def observe_window(
        window: _window.Window | None,
        backend: SystemColorBackend,
    ) -> bool:
        raw = _C.native_system_colors_observe_window(_rt.handle_of(window), int(backend))
        return raw

    @staticmethod
    def unobserve_window(window_id: _window.WindowId) -> bool:
        raw = _C.native_system_colors_unobserve_window(window_id)
        return raw

    @staticmethod
    def is_observing_window(window_id: _window.WindowId) -> bool:
        raw = _C.native_system_colors_is_observing_window(window_id)
        return raw

    @staticmethod
    def refresh() -> bool:
        raw = _C.native_system_colors_refresh()
        return raw

    @staticmethod
    def refresh_window(
        window: _window.Window | None,
        backend: SystemColorBackend,
    ) -> bool:
        raw = _C.native_system_colors_refresh_window(_rt.handle_of(window), int(backend))
        return raw

    @staticmethod
    def add_listener(callback: Callable[[SystemColorsEvent], None]) -> int:
        """Calls `callback` with every SystemColorsEvent this SystemColors emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = SystemColorsEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_system_colors_add_listener,
            _C.native_system_colors_event_callback_t,
            trampoline,
        )

    @staticmethod
    def remove_listener(listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_system_colors_remove_listener, listener_id)
