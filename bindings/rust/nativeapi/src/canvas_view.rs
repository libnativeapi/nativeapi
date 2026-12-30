// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::color::{Color, RawOfColor};
use crate::geometry::Point;
use crate::view::View;

define_enum!(StrokeLineCap, cnativeapi::native_stroke_line_cap_t, Butt, Butt => NATIVE_STROKE_LINE_CAP_BUTT = 0, Round => NATIVE_STROKE_LINE_CAP_ROUND = 1, Square => NATIVE_STROKE_LINE_CAP_SQUARE = 2);

define_enum!(StrokeLineJoin, cnativeapi::native_stroke_line_join_t, Miter, Miter => NATIVE_STROKE_LINE_JOIN_MITER = 0, Round => NATIVE_STROKE_LINE_JOIN_ROUND = 1, Bevel => NATIVE_STROKE_LINE_JOIN_BEVEL = 2);

#[derive(Debug, Clone, PartialEq)]
pub struct PathCommand {
    pub op: i32,
    pub x1: f64,
    pub y1: f64,
    pub x2: f64,
    pub y2: f64,
    pub x3: f64,
    pub y3: f64,
}

impl PathCommand {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_path_command_t) -> Self {
        Self {
            op: raw.op,
            x1: raw.x1,
            y1: raw.y1,
            x2: raw.x2,
            y2: raw.y2,
            x3: raw.x3,
            y3: raw.y3,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfPathCommand {
        let mut raw = cnativeapi::native_path_command_t::default();
        raw.op = self.op;
        raw.x1 = self.x1;
        raw.y1 = self.y1;
        raw.x2 = self.x2;
        raw.y2 = self.y2;
        raw.x3 = self.x3;
        raw.y3 = self.y3;
        RawOfPathCommand { raw, _owned: () }
    }
}

/// `PathCommand` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfPathCommand {
    pub(crate) raw: cnativeapi::native_path_command_t,
    _owned: (),
}

#[derive(Debug, Clone, PartialEq)]
pub struct GradientStop {
    pub color: Color,
    pub location: f64,
}

impl GradientStop {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_gradient_stop_t) -> Self {
        Self {
            color: Color::from_raw(&raw.color),
            location: raw.location,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfGradientStop {
        let mut raw = cnativeapi::native_gradient_stop_t::default();
        let color_nested = self.color.to_raw();
        raw.color = color_nested.raw;
        raw.location = self.location;
        RawOfGradientStop { raw, _owned: (color_nested, ()) }
    }
}

/// `GradientStop` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfGradientStop {
    pub(crate) raw: cnativeapi::native_gradient_stop_t,
    _owned: (RawOfColor, ()),
}

#[derive(Debug, Clone, PartialEq)]
pub struct StrokeDash {
    pub length: f64,
}

impl StrokeDash {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_stroke_dash_t) -> Self {
        Self {
            length: raw.length,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfStrokeDash {
        let mut raw = cnativeapi::native_stroke_dash_t::default();
        raw.length = self.length;
        RawOfStrokeDash { raw, _owned: () }
    }
}

/// `StrokeDash` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfStrokeDash {
    pub(crate) raw: cnativeapi::native_stroke_dash_t,
    _owned: (),
}

#[derive(Debug, Clone, PartialEq)]
pub struct CanvasStrokeStyle {
    pub width: f64,
    pub line_cap: StrokeLineCap,
    pub line_join: StrokeLineJoin,
    pub miter_limit: f64,
    pub dash_phase: f64,
}

impl CanvasStrokeStyle {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_canvas_stroke_style_t) -> Self {
        Self {
            width: raw.width,
            line_cap: StrokeLineCap::from_raw(raw.line_cap),
            line_join: StrokeLineJoin::from_raw(raw.line_join),
            miter_limit: raw.miter_limit,
            dash_phase: raw.dash_phase,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfCanvasStrokeStyle {
        let mut raw = cnativeapi::native_canvas_stroke_style_t::default();
        raw.width = self.width;
        raw.line_cap = self.line_cap.to_raw();
        raw.line_join = self.line_join.to_raw();
        raw.miter_limit = self.miter_limit;
        raw.dash_phase = self.dash_phase;
        RawOfCanvasStrokeStyle { raw, _owned: () }
    }
}

/// `CanvasStrokeStyle` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfCanvasStrokeStyle {
    pub(crate) raw: cnativeapi::native_canvas_stroke_style_t,
    _owned: (),
}

define_handle!(CanvasView, CanvasViewRef, cnativeapi::native_canvas_view_t, native_canvas_view_free, base = View);

impl CanvasView {
    /// Creates a new `CanvasView`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_canvas_view_create())
        }
    }

    pub fn is_antialiasing_control_supported() -> bool {
        unsafe {
            cnativeapi::native_canvas_view_is_antialiasing_control_supported()
        }
    }

    pub fn set_path(&self, commands: &[PathCommand], even_odd: bool) {
        let commands_owned: Vec<_> = commands.iter().map(|value| value.to_raw()).collect();
        let commands_raw: Vec<_> = commands_owned.iter().map(|value| value.raw).collect();
        unsafe {
            cnativeapi::native_canvas_view_set_path(self.handle, if commands_raw.is_empty() { std::ptr::null() } else { commands_raw.as_ptr() }, commands_raw.len(), even_odd);
        }
    }

    pub fn set_fill_color(&self, color: &Color) {
        let color_raw = color.to_raw();
        unsafe {
            cnativeapi::native_canvas_view_set_fill_color(self.handle, color_raw.raw);
        }
    }

    pub fn clear_fill(&self) {
        unsafe {
            cnativeapi::native_canvas_view_clear_fill(self.handle);
        }
    }

    pub fn set_stroke(&self, color: &Color, width: f64) {
        let color_raw = color.to_raw();
        unsafe {
            cnativeapi::native_canvas_view_set_stroke(self.handle, color_raw.raw, width);
        }
    }

    pub fn set_stroke_style(&self, color: &Color, style: &CanvasStrokeStyle, dashes: &[StrokeDash]) {
        let color_raw = color.to_raw();
        let style_raw = style.to_raw();
        let dashes_owned: Vec<_> = dashes.iter().map(|value| value.to_raw()).collect();
        let dashes_raw: Vec<_> = dashes_owned.iter().map(|value| value.raw).collect();
        unsafe {
            cnativeapi::native_canvas_view_set_stroke_style(self.handle, color_raw.raw, style_raw.raw, if dashes_raw.is_empty() { std::ptr::null() } else { dashes_raw.as_ptr() }, dashes_raw.len());
        }
    }

    pub fn stroke_style(&self) -> CanvasStrokeStyle {
        unsafe {
            let raw = cnativeapi::native_canvas_view_get_stroke_style(self.handle);
            CanvasStrokeStyle::from_raw(&raw)
        }
    }

    pub fn stroke_color(&self) -> Color {
        unsafe {
            let raw = cnativeapi::native_canvas_view_get_stroke_color(self.handle);
            Color::from_raw(&raw)
        }
    }

    pub fn has_stroke(&self) -> bool {
        unsafe {
            cnativeapi::native_canvas_view_has_stroke(self.handle)
        }
    }

    pub fn stroke_dash_count(&self) -> std::os::raw::c_ulong {
        unsafe {
            cnativeapi::native_canvas_view_get_stroke_dash_count(self.handle)
        }
    }

    pub fn get_stroke_dash_at(&self, index: std::os::raw::c_ulong) -> f64 {
        unsafe {
            cnativeapi::native_canvas_view_get_stroke_dash_at(self.handle, index)
        }
    }

    pub fn clear_stroke(&self) {
        unsafe {
            cnativeapi::native_canvas_view_clear_stroke(self.handle);
        }
    }

    pub fn set_linear_gradient(&self, start: &Point, end: &Point, stops: &[GradientStop]) {
        let start_raw = start.to_raw();
        let end_raw = end.to_raw();
        let stops_owned: Vec<_> = stops.iter().map(|value| value.to_raw()).collect();
        let stops_raw: Vec<_> = stops_owned.iter().map(|value| value.raw).collect();
        unsafe {
            cnativeapi::native_canvas_view_set_linear_gradient(self.handle, start_raw.raw, end_raw.raw, if stops_raw.is_empty() { std::ptr::null() } else { stops_raw.as_ptr() }, stops_raw.len());
        }
    }

    pub fn set_radial_gradient(&self, center: &Point, start_radius: f64, end_radius: f64, stops: &[GradientStop]) {
        let center_raw = center.to_raw();
        let stops_owned: Vec<_> = stops.iter().map(|value| value.to_raw()).collect();
        let stops_raw: Vec<_> = stops_owned.iter().map(|value| value.raw).collect();
        unsafe {
            cnativeapi::native_canvas_view_set_radial_gradient(self.handle, center_raw.raw, start_radius, end_radius, if stops_raw.is_empty() { std::ptr::null() } else { stops_raw.as_ptr() }, stops_raw.len());
        }
    }

    pub fn set_angular_gradient(&self, center: &Point, start_angle_degrees: f64, end_angle_degrees: f64, stops: &[GradientStop]) {
        let center_raw = center.to_raw();
        let stops_owned: Vec<_> = stops.iter().map(|value| value.to_raw()).collect();
        let stops_raw: Vec<_> = stops_owned.iter().map(|value| value.raw).collect();
        unsafe {
            cnativeapi::native_canvas_view_set_angular_gradient(self.handle, center_raw.raw, start_angle_degrees, end_angle_degrees, if stops_raw.is_empty() { std::ptr::null() } else { stops_raw.as_ptr() }, stops_raw.len());
        }
    }

    pub fn set_antialiased(&self, is_antialiased: bool) -> bool {
        unsafe {
            cnativeapi::native_canvas_view_set_antialiased(self.handle, is_antialiased)
        }
    }

    pub fn is_antialiased(&self) -> bool {
        unsafe {
            cnativeapi::native_canvas_view_is_antialiased(self.handle)
        }
    }

    pub fn clear_drawing(&self) {
        unsafe {
            cnativeapi::native_canvas_view_clear_drawing(self.handle);
        }
    }

}

