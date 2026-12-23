// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::geometry::{Point, RawOfRectangle, Rectangle, Size};
use crate::placement::Placement;
use crate::window::Window;

define_enum!(PositioningStrategyType, cnativeapi::native_positioning_strategy_type_t, Absolute, Absolute => NATIVE_POSITIONING_STRATEGY_TYPE_ABSOLUTE = 0, CursorPosition => NATIVE_POSITIONING_STRATEGY_TYPE_CURSOR_POSITION = 1, Relative => NATIVE_POSITIONING_STRATEGY_TYPE_RELATIVE = 2);

#[derive(Debug, Clone, PartialEq)]
pub struct PopupLayoutResult {
    pub bounds: Rectangle,
    pub resolved_edge: Placement,
    pub arrow_offset: f64,
    pub flipped: bool,
}

impl PopupLayoutResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_popup_layout_result_t) -> Self {
        Self {
            bounds: Rectangle::from_raw(&raw.bounds),
            resolved_edge: Placement::from_raw(raw.resolved_edge),
            arrow_offset: raw.arrow_offset,
            flipped: raw.flipped,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfPopupLayoutResult {
        let mut raw = cnativeapi::native_popup_layout_result_t::default();
        let bounds_nested = self.bounds.to_raw();
        raw.bounds = bounds_nested.raw;
        raw.resolved_edge = self.resolved_edge.to_raw();
        raw.arrow_offset = self.arrow_offset;
        raw.flipped = self.flipped;
        RawOfPopupLayoutResult { raw, _owned: (bounds_nested, ()) }
    }
}

/// `PopupLayoutResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfPopupLayoutResult {
    pub(crate) raw: cnativeapi::native_popup_layout_result_t,
    _owned: (RawOfRectangle, ()),
}

define_handle!(PositioningStrategy, PositioningStrategyRef, cnativeapi::native_positioning_strategy_t, native_positioning_strategy_free);

impl PositioningStrategy {
    pub fn absolute(point: &Point) -> Option<PositioningStrategy> {
        let point_raw = point.to_raw();
        unsafe {
            PositioningStrategy::from_raw(cnativeapi::native_positioning_strategy_absolute(point_raw.raw))
        }
    }

    pub fn cursor_position() -> Option<PositioningStrategy> {
        unsafe {
            PositioningStrategy::from_raw(cnativeapi::native_positioning_strategy_cursor_position())
        }
    }

    pub fn relative_with_rect_and_offset(rect: &Rectangle, offset: &Point) -> Option<PositioningStrategy> {
        let rect_raw = rect.to_raw();
        let offset_raw = offset.to_raw();
        unsafe {
            PositioningStrategy::from_raw(cnativeapi::native_positioning_strategy_relative_with_rect_and_offset(rect_raw.raw, offset_raw.raw))
        }
    }

    pub fn relative_with_window_and_offset(window: Option<&Window>, offset: &Point) -> Option<PositioningStrategy> {
        let offset_raw = offset.to_raw();
        unsafe {
            PositioningStrategy::from_raw(cnativeapi::native_positioning_strategy_relative_with_window_and_offset(window.map_or(0, |value| value.as_raw()), offset_raw.raw))
        }
    }

    pub fn compute_anchored_popup_layout(anchor_screen_rect: &Rectangle, popup_size: &Size, preferred_placement: Placement, work_area: &Rectangle, margin: f64, gap: f64) -> PopupLayoutResult {
        let anchor_screen_rect_raw = anchor_screen_rect.to_raw();
        let popup_size_raw = popup_size.to_raw();
        let work_area_raw = work_area.to_raw();
        unsafe {
            let mut raw = cnativeapi::native_positioning_strategy_compute_anchored_popup_layout(anchor_screen_rect_raw.raw, popup_size_raw.raw, preferred_placement.to_raw(), work_area_raw.raw, margin, gap);
            let result = PopupLayoutResult::from_raw(&raw);
            cnativeapi::native_popup_layout_result_free(&mut raw);
            result
        }
    }

    pub fn r#type(&self) -> PositioningStrategyType {
        unsafe {
            PositioningStrategyType::from_raw(cnativeapi::native_positioning_strategy_get_type(self.handle))
        }
    }

    pub fn absolute_position(&self) -> Point {
        unsafe {
            let raw = cnativeapi::native_positioning_strategy_get_absolute_position(self.handle);
            Point::from_raw(&raw)
        }
    }

    pub fn relative_rectangle(&self) -> Rectangle {
        unsafe {
            let raw = cnativeapi::native_positioning_strategy_get_relative_rectangle(self.handle);
            Rectangle::from_raw(&raw)
        }
    }

    pub fn relative_offset(&self) -> Point {
        unsafe {
            let raw = cnativeapi::native_positioning_strategy_get_relative_offset(self.handle);
            Point::from_raw(&raw)
        }
    }

    pub fn relative_window(&self) -> Option<Window> {
        unsafe {
            Window::from_raw(cnativeapi::native_positioning_strategy_get_relative_window(self.handle))
        }
    }

}

