// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::geometry::Point;

define_handle!(WindowShape, WindowShapeRef, cnativeapi::native_window_shape_t, native_window_shape_free);

impl WindowShape {
    /// Creates a new `WindowShape`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_window_shape_create())
        }
    }

    pub fn add_point(&self, point: &Point) -> bool {
        let point_raw = point.to_raw();
        unsafe {
            cnativeapi::native_window_shape_add_point(self.handle, point_raw.raw)
        }
    }

    pub fn clear(&self) {
        unsafe {
            cnativeapi::native_window_shape_clear(self.handle);
        }
    }

    pub fn point_count(&self) -> std::os::raw::c_ulong {
        unsafe {
            cnativeapi::native_window_shape_get_point_count(self.handle)
        }
    }

    pub fn get_point_at(&self, index: std::os::raw::c_ulong) -> Point {
        unsafe {
            let raw = cnativeapi::native_window_shape_get_point_at(self.handle, index);
            Point::from_raw(&raw)
        }
    }

}

