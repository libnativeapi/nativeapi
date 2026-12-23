// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::geometry::{Point, Rectangle};
use crate::view::View;

define_handle!(VirtualList, VirtualListRef, cnativeapi::native_virtual_list_t, native_virtual_list_free, base = View);

impl VirtualList {
    /// Creates a new `VirtualList`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_virtual_list_create())
        }
    }

    pub fn set_item_count(&self, count: i32) {
        unsafe {
            cnativeapi::native_virtual_list_set_item_count(self.handle, count);
        }
    }

    pub fn item_count(&self) -> i32 {
        unsafe {
            cnativeapi::native_virtual_list_get_item_count(self.handle)
        }
    }

    pub fn set_vertical(&self, is_vertical: bool) {
        unsafe {
            cnativeapi::native_virtual_list_set_vertical(self.handle, is_vertical);
        }
    }

    pub fn is_vertical(&self) -> bool {
        unsafe {
            cnativeapi::native_virtual_list_is_vertical(self.handle)
        }
    }

    pub fn set_spacing(&self, spacing: f64) {
        unsafe {
            cnativeapi::native_virtual_list_set_spacing(self.handle, spacing);
        }
    }

    pub fn spacing(&self) -> f64 {
        unsafe {
            cnativeapi::native_virtual_list_get_spacing(self.handle)
        }
    }

    pub fn set_estimated_item_extent(&self, extent: f64) {
        unsafe {
            cnativeapi::native_virtual_list_set_estimated_item_extent(self.handle, extent);
        }
    }

    pub fn estimated_item_extent(&self) -> f64 {
        unsafe {
            cnativeapi::native_virtual_list_get_estimated_item_extent(self.handle)
        }
    }

    pub fn set_slot_content_view(&self, slot_id: i64, content_view: Option<&View>) {
        unsafe {
            cnativeapi::native_virtual_list_set_slot_content_view(self.handle, slot_id, content_view.map_or(0, |value| value.as_raw()));
        }
    }

    pub fn set_slot_extent(&self, slot_id: i64, extent: f64) {
        unsafe {
            cnativeapi::native_virtual_list_set_slot_extent(self.handle, slot_id, extent);
        }
    }

    pub fn get_slot_frame(&self, slot_id: i64) -> Rectangle {
        unsafe {
            let raw = cnativeapi::native_virtual_list_get_slot_frame(self.handle, slot_id);
            Rectangle::from_raw(&raw)
        }
    }

    pub fn scroll_offset(&self) -> Point {
        unsafe {
            let raw = cnativeapi::native_virtual_list_get_scroll_offset(self.handle);
            Point::from_raw(&raw)
        }
    }

    pub fn scroll_to_index(&self, index: i32, animated: bool) {
        unsafe {
            cnativeapi::native_virtual_list_scroll_to_index(self.handle, index, animated);
        }
    }

    pub fn reload_data(&self) {
        unsafe {
            cnativeapi::native_virtual_list_reload_data(self.handle);
        }
    }

    pub fn set_bind_slot_handler(&self, handler: Option<Box<dyn Fn(i64, i32) + Send + Sync>>) {
        unsafe extern "C" fn trampoline(arg0: i64, arg1: i32, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(i64, i32) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0, arg1)));
        }
        let handler_user_data = handler.map(|v| crate::support::box_user_data::<std::sync::Arc<dyn Fn(i64, i32) + Send + Sync>>(std::sync::Arc::from(v))).unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_virtual_list_set_bind_slot_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(i64, i32) + Send + Sync>>));
        }
    }

    pub fn set_recycle_slot_handler(&self, handler: Option<Box<dyn Fn(i64) + Send + Sync>>) {
        unsafe extern "C" fn trampoline(arg0: i64, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(i64) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let handler_user_data = handler.map(|v| crate::support::box_user_data::<std::sync::Arc<dyn Fn(i64) + Send + Sync>>(std::sync::Arc::from(v))).unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_virtual_list_set_recycle_slot_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(i64) + Send + Sync>>));
        }
    }

    pub fn set_teardown_slot_handler(&self, handler: Option<Box<dyn Fn(i64) + Send + Sync>>) {
        unsafe extern "C" fn trampoline(arg0: i64, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(i64) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let handler_user_data = handler.map(|v| crate::support::box_user_data::<std::sync::Arc<dyn Fn(i64) + Send + Sync>>(std::sync::Arc::from(v))).unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_virtual_list_set_teardown_slot_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(i64) + Send + Sync>>));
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
            cnativeapi::native_virtual_list_set_scrolled_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(f64, f64) + Send + Sync>>));
        }
    }

}

