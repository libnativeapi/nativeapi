# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from system_typography.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt


class ControlSize(enum.IntEnum):
    REGULAR = 0
    MINI = 1
    SMALL = 2
    LARGE = 3
    EXTRA_LARGE = 4


@dataclass
class SystemFontInfo:
    family_name: str = ""
    size: float = 0.0
    weight: int = 0
    italic: bool = False

    @classmethod
    def _from_c(cls, raw: _C.native_system_font_info_t) -> SystemFontInfo:
        return cls(_rt.decode(raw.family_name), raw.size, raw.weight, bool(raw.italic))

    def _to_c(self) -> _C.native_system_font_info_t:
        raw = _C.native_system_font_info_t()
        raw.family_name = _rt.encode(self.family_name)
        raw.size = self.size
        raw.weight = self.weight
        raw.italic = self.italic
        return raw


@dataclass
class ControlSizingMetrics:
    control_size: ControlSize = field(default_factory=lambda: ControlSize.REGULAR)
    is_native_tier: bool = False
    font_size: float = 0.0
    standard_height: float = 0.0
    min_height: float = 0.0

    @classmethod
    def _from_c(cls, raw: _C.native_control_sizing_metrics_t) -> ControlSizingMetrics:
        return cls(
            _rt.to_enum(ControlSize, raw.control_size),
            bool(raw.is_native_tier),
            raw.font_size,
            raw.standard_height,
            raw.min_height,
        )

    def _to_c(self) -> _C.native_control_sizing_metrics_t:
        raw = _C.native_control_sizing_metrics_t()
        raw.control_size = int(self.control_size)
        raw.is_native_tier = self.is_native_tier
        raw.font_size = self.font_size
        raw.standard_height = self.standard_height
        raw.min_height = self.min_height
        return raw


@dataclass
class SystemTypographySnapshot:
    valid: bool = False
    body_font: SystemFontInfo = field(default_factory=lambda: SystemFontInfo())
    label_font: SystemFontInfo = field(default_factory=lambda: SystemFontInfo())
    monospace_font: SystemFontInfo = field(default_factory=lambda: SystemFontInfo())
    text_scale_factor: float = 0.0
    display_scale_factor: float = 0.0

    @classmethod
    def _from_c(
        cls,
        raw: _C.native_system_typography_snapshot_t,
    ) -> SystemTypographySnapshot:
        return cls(
            bool(raw.valid),
            SystemFontInfo._from_c(raw.body_font),
            SystemFontInfo._from_c(raw.label_font),
            SystemFontInfo._from_c(raw.monospace_font),
            raw.text_scale_factor,
            raw.display_scale_factor,
        )

    def _to_c(self) -> _C.native_system_typography_snapshot_t:
        raw = _C.native_system_typography_snapshot_t()
        kept: list[object] = []
        raw.valid = self.valid
        _body_font_buf = self.body_font._to_c()
        kept.append(_body_font_buf)
        raw.body_font = _body_font_buf
        _label_font_buf = self.label_font._to_c()
        kept.append(_label_font_buf)
        raw.label_font = _label_font_buf
        _monospace_font_buf = self.monospace_font._to_c()
        kept.append(_monospace_font_buf)
        raw.monospace_font = _monospace_font_buf
        raw.text_scale_factor = self.text_scale_factor
        raw.display_scale_factor = self.display_scale_factor
        raw._keep = kept
        return raw


@dataclass(frozen=True)
class SystemTypographyEvent:
    """Base of every SystemTypographyEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(
        raw: _C.native_system_typography_event_t,
    ) -> SystemTypographyEvent | None:
        if raw.type == 0:
            return SystemTypographyChangedEvent(SystemTypographySnapshot._from_c(raw.data.changed.snapshot))
        return None


@dataclass(frozen=True)
class SystemTypographyChangedEvent(SystemTypographyEvent):
    snapshot: SystemTypographySnapshot


class SystemTypography:
    """The process-wide SystemTypography; every member is static."""

    def __init__(self) -> None:
        raise TypeError("SystemTypography is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_system_typography_is_supported()
        return raw

    @staticmethod
    def get_snapshot() -> SystemTypographySnapshot:
        raw = _C.native_system_typography_get_snapshot()
        value = SystemTypographySnapshot._from_c(raw)
        _C.native_system_typography_snapshot_free(_rt.byref(raw))
        return value

    @staticmethod
    def get_body_font() -> SystemFontInfo:
        raw = _C.native_system_typography_get_body_font()
        value = SystemFontInfo._from_c(raw)
        _C.native_system_font_info_free(_rt.byref(raw))
        return value

    @staticmethod
    def get_control_sizing(size: ControlSize) -> ControlSizingMetrics:
        raw = _C.native_system_typography_get_control_sizing(int(size))
        return ControlSizingMetrics._from_c(raw)

    @staticmethod
    def get_supported_control_sizes() -> list[ControlSize]:
        raw = _C.native_system_typography_get_supported_control_sizes()
        return _rt.take_enum_list(raw, ControlSize, _C.native_control_size_list_free)

    @staticmethod
    def refresh() -> bool:
        raw = _C.native_system_typography_refresh()
        return raw

    @staticmethod
    def add_listener(callback: Callable[[SystemTypographyEvent], None]) -> int:
        """Calls `callback` with every SystemTypographyEvent
        this SystemTypography emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = SystemTypographyEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_system_typography_add_listener,
            _C.native_system_typography_event_callback_t,
            trampoline,
        )

    @staticmethod
    def remove_listener(listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_system_typography_remove_listener, listener_id)
