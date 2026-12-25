# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from canvas_view.h."""

from __future__ import annotations

from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt
from . import color as _color
from . import geometry as _geometry
from . import view as _view


@dataclass
class PathCommand:
    op: int = 0
    x1: float = 0.0
    y1: float = 0.0
    x2: float = 0.0
    y2: float = 0.0
    x3: float = 0.0
    y3: float = 0.0

    @classmethod
    def _from_c(cls, raw: _C.native_path_command_t) -> PathCommand:
        return cls(raw.op, raw.x1, raw.y1, raw.x2, raw.y2, raw.x3, raw.y3)

    def _to_c(self) -> _C.native_path_command_t:
        raw = _C.native_path_command_t()
        raw.op = self.op
        raw.x1 = self.x1
        raw.y1 = self.y1
        raw.x2 = self.x2
        raw.y2 = self.y2
        raw.x3 = self.x3
        raw.y3 = self.y3
        return raw


@dataclass
class GradientStop:
    color: _color.Color = field(default_factory=lambda: _color.Color())
    location: float = 0.0

    @classmethod
    def _from_c(cls, raw: _C.native_gradient_stop_t) -> GradientStop:
        return cls(_color.Color._from_c(raw.color), raw.location)

    def _to_c(self) -> _C.native_gradient_stop_t:
        raw = _C.native_gradient_stop_t()
        kept: list[object] = []
        _color_buf = self.color._to_c()
        kept.append(_color_buf)
        raw.color = _color_buf
        raw.location = self.location
        raw._keep = kept
        return raw


class CanvasView(_view.View):
    """Owned reference to a native CanvasView.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()

    def __init__(self) -> None:
        handle = _C.native_canvas_view_create()
        if not handle:
            raise _rt.NativeApiError("failed to create a CanvasView")
        self._adopt(handle)

    def set_path(self, commands: list[PathCommand], even_odd: bool) -> None:
        native_commands = (
            (_C.native_path_command_t * len(commands))(
                *(item._to_c() for item in commands)
            )
            if commands
            else None
        )
        _C.native_canvas_view_set_path(self._handle, native_commands, len(commands), even_odd)

    def set_fill_color(self, color: _color.Color) -> None:
        _C.native_canvas_view_set_fill_color(self._handle, color._to_c())

    def clear_fill(self) -> None:
        _C.native_canvas_view_clear_fill(self._handle)

    def set_stroke(self, color: _color.Color, width: float) -> None:
        _C.native_canvas_view_set_stroke(self._handle, color._to_c(), width)

    def clear_stroke(self) -> None:
        _C.native_canvas_view_clear_stroke(self._handle)

    def set_linear_gradient(
        self,
        start: _geometry.Point,
        end: _geometry.Point,
        stops: list[GradientStop],
    ) -> None:
        native_stops = (
            (_C.native_gradient_stop_t * len(stops))(
                *(item._to_c() for item in stops)
            )
            if stops
            else None
        )
        _C.native_canvas_view_set_linear_gradient(self._handle, start._to_c(), end._to_c(), native_stops, len(stops))

    def set_radial_gradient(
        self,
        center: _geometry.Point,
        start_radius: float,
        end_radius: float,
        stops: list[GradientStop],
    ) -> None:
        native_stops = (
            (_C.native_gradient_stop_t * len(stops))(
                *(item._to_c() for item in stops)
            )
            if stops
            else None
        )
        _C.native_canvas_view_set_radial_gradient(
            self._handle,
            center._to_c(),
            start_radius,
            end_radius,
            native_stops,
            len(stops),
        )

    def set_angular_gradient(
        self,
        center: _geometry.Point,
        start_angle_degrees: float,
        end_angle_degrees: float,
        stops: list[GradientStop],
    ) -> None:
        native_stops = (
            (_C.native_gradient_stop_t * len(stops))(
                *(item._to_c() for item in stops)
            )
            if stops
            else None
        )
        _C.native_canvas_view_set_angular_gradient(
            self._handle,
            center._to_c(),
            start_angle_degrees,
            end_angle_degrees,
            native_stops,
            len(stops),
        )

    def clear_drawing(self) -> None:
        _C.native_canvas_view_clear_drawing(self._handle)
