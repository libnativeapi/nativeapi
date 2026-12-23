// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::color::{Color, RawOfColor};
use crate::geometry::Point;
use crate::view::View;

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

define_handle!(CanvasView, CanvasViewRef, cnativeapi::native_canvas_view_t, native_canvas_view_free, base = View);

impl CanvasView {
    /// Creates a new `CanvasView`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_canvas_view_create())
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

    pub fn clear_drawing(&self) {
        unsafe {
            cnativeapi::native_canvas_view_clear_drawing(self.handle);
        }
    }

}

