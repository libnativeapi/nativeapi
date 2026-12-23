// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::color::Color;
use crate::geometry::Point;

define_handle!(WindowShadow, WindowShadowRef, cnativeapi::native_window_shadow_t, native_window_shadow_free);

impl WindowShadow {
    /// Creates a new `WindowShadow`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_window_shadow_create())
        }
    }

    pub fn set_color(&self, color: &Color) {
        let color_raw = color.to_raw();
        unsafe {
            cnativeapi::native_window_shadow_set_color(self.handle, color_raw.raw);
        }
    }

    pub fn color(&self) -> Color {
        unsafe {
            let raw = cnativeapi::native_window_shadow_get_color(self.handle);
            Color::from_raw(&raw)
        }
    }

    pub fn set_blur_radius(&self, radius: f64) -> bool {
        unsafe {
            cnativeapi::native_window_shadow_set_blur_radius(self.handle, radius)
        }
    }

    pub fn blur_radius(&self) -> f64 {
        unsafe {
            cnativeapi::native_window_shadow_get_blur_radius(self.handle)
        }
    }

    pub fn set_offset(&self, offset: &Point) -> bool {
        let offset_raw = offset.to_raw();
        unsafe {
            cnativeapi::native_window_shadow_set_offset(self.handle, offset_raw.raw)
        }
    }

    pub fn offset(&self) -> Point {
        unsafe {
            let raw = cnativeapi::native_window_shadow_get_offset(self.handle);
            Point::from_raw(&raw)
        }
    }

}

