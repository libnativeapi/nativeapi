// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::geometry::{Point, Size};
use crate::view::View;

define_handle!(ScrollView, ScrollViewRef, cnativeapi::native_scroll_view_t, native_scroll_view_free, base = View);

impl ScrollView {
    /// Creates a new `ScrollView`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_scroll_view_create())
        }
    }

    pub fn content_view(&self) -> Option<View> {
        unsafe {
            View::from_raw(cnativeapi::native_scroll_view_get_content_view(self.handle))
        }
    }

    pub fn set_content_size(&self, size: &Size) {
        let size_raw = size.to_raw();
        unsafe {
            cnativeapi::native_scroll_view_set_content_size(self.handle, size_raw.raw);
        }
    }

    pub fn content_size(&self) -> Size {
        unsafe {
            let raw = cnativeapi::native_scroll_view_get_content_size(self.handle);
            Size::from_raw(&raw)
        }
    }

    pub fn set_scroll_axes(&self, horizontal: bool, vertical: bool) {
        unsafe {
            cnativeapi::native_scroll_view_set_scroll_axes(self.handle, horizontal, vertical);
        }
    }

    pub fn is_horizontal_scroll_enabled(&self) -> bool {
        unsafe {
            cnativeapi::native_scroll_view_is_horizontal_scroll_enabled(self.handle)
        }
    }

    pub fn is_vertical_scroll_enabled(&self) -> bool {
        unsafe {
            cnativeapi::native_scroll_view_is_vertical_scroll_enabled(self.handle)
        }
    }

    pub fn set_shows_scroll_indicators(&self, show: bool) {
        unsafe {
            cnativeapi::native_scroll_view_set_shows_scroll_indicators(self.handle, show);
        }
    }

    pub fn shows_scroll_indicators(&self) -> bool {
        unsafe {
            cnativeapi::native_scroll_view_get_shows_scroll_indicators(self.handle)
        }
    }

    pub fn set_scroll_offset(&self, offset: &Point, animated: bool) {
        let offset_raw = offset.to_raw();
        unsafe {
            cnativeapi::native_scroll_view_set_scroll_offset(self.handle, offset_raw.raw, animated);
        }
    }

    pub fn scroll_offset(&self) -> Point {
        unsafe {
            let raw = cnativeapi::native_scroll_view_get_scroll_offset(self.handle);
            Point::from_raw(&raw)
        }
    }

    pub fn set_scrolled_handler(&self, handler: Option<Box<dyn Fn(f64, f64) + Send + Sync>>) {
        unsafe extern "C" fn trampoline(arg0: f64, arg1: f64, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(f64, f64) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0, arg1)));
        }
        let handler_user_data = handler.map(|v| crate::support::box_user_data::<std::sync::Arc<dyn Fn(f64, f64) + Send + Sync>>(std::sync::Arc::from(v))).unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_scroll_view_set_scrolled_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(f64, f64) + Send + Sync>>));
        }
    }

}

