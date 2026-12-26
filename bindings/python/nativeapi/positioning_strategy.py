# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from positioning_strategy.h."""

from __future__ import annotations

import enum
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt
from . import geometry as _geometry
from . import placement as _placement
from . import window as _window


class PositioningStrategyType(enum.IntEnum):
    ABSOLUTE = 0
    CURSOR_POSITION = 1
    RELATIVE = 2


@dataclass
class PopupLayoutResult:
    bounds: _geometry.Rectangle = field(default_factory=lambda: _geometry.Rectangle())
    resolved_edge: _placement.Placement = (
        field(default_factory=lambda: _placement.Placement.TOP)
    )
    arrow_offset: float = 0.0
    flipped: bool = False

    @classmethod
    def _from_c(cls, raw: _C.native_popup_layout_result_t) -> PopupLayoutResult:
        return cls(
            _geometry.Rectangle._from_c(raw.bounds),
            _rt.to_enum(_placement.Placement, raw.resolved_edge),
            raw.arrow_offset,
            bool(raw.flipped),
        )

    def _to_c(self) -> _C.native_popup_layout_result_t:
        raw = _C.native_popup_layout_result_t()
        kept: list[object] = []
        _bounds_buf = self.bounds._to_c()
        kept.append(_bounds_buf)
        raw.bounds = _bounds_buf
        raw.resolved_edge = int(self.resolved_edge)
        raw.arrow_offset = self.arrow_offset
        raw.flipped = self.flipped
        raw._keep = kept
        return raw


class PositioningStrategy(_rt.NativeObject):
    """Owned reference to a native PositioningStrategy.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_positioning_strategy_free)

    @staticmethod
    def absolute(point: _geometry.Point) -> PositioningStrategy | None:
        raw = _C.native_positioning_strategy_absolute(point._to_c())
        return PositioningStrategy._owned(raw)

    @staticmethod
    def cursor_position() -> PositioningStrategy | None:
        raw = _C.native_positioning_strategy_cursor_position()
        return PositioningStrategy._owned(raw)

    @staticmethod
    def relative_with_rect_and_offset(
        rect: _geometry.Rectangle,
        offset: _geometry.Point,
    ) -> PositioningStrategy | None:
        raw = _C.native_positioning_strategy_relative_with_rect_and_offset(rect._to_c(), offset._to_c())
        return PositioningStrategy._owned(raw)

    @staticmethod
    def relative_with_window_and_offset(
        window: _window.Window | None,
        offset: _geometry.Point,
    ) -> PositioningStrategy | None:
        raw = _C.native_positioning_strategy_relative_with_window_and_offset(_rt.handle_of(window), offset._to_c())
        return PositioningStrategy._owned(raw)

    @staticmethod
    def compute_anchored_popup_layout(
        anchor_screen_rect: _geometry.Rectangle,
        popup_size: _geometry.Size,
        preferred_placement: _placement.Placement,
        work_area: _geometry.Rectangle,
        margin: float,
        gap: float,
    ) -> PopupLayoutResult:
        raw = _C.native_positioning_strategy_compute_anchored_popup_layout(
            anchor_screen_rect._to_c(),
            popup_size._to_c(),
            int(preferred_placement),
            work_area._to_c(),
            margin,
            gap,
        )
        value = PopupLayoutResult._from_c(raw)
        _C.native_popup_layout_result_free(_rt.byref(raw))
        return value

    @property
    def type(self) -> PositioningStrategyType:
        raw = _C.native_positioning_strategy_get_type(self._handle)
        return _rt.to_enum(PositioningStrategyType, raw)

    @property
    def absolute_position(self) -> _geometry.Point:
        raw = _C.native_positioning_strategy_get_absolute_position(self._handle)
        return _geometry.Point._from_c(raw)

    @property
    def relative_rectangle(self) -> _geometry.Rectangle:
        raw = _C.native_positioning_strategy_get_relative_rectangle(self._handle)
        return _geometry.Rectangle._from_c(raw)

    @property
    def relative_offset(self) -> _geometry.Point:
        raw = _C.native_positioning_strategy_get_relative_offset(self._handle)
        return _geometry.Point._from_c(raw)

    @property
    def relative_window(self) -> _window.Window | None:
        raw = _C.native_positioning_strategy_get_relative_window(self._handle)
        return _window.Window._owned(raw)
