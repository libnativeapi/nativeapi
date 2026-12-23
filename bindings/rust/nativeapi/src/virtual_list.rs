// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::geometry::{Point, Rectangle};
use crate::view::View;

/// Owned handle to a native `VirtualList`.
///
/// Derefs to [`View`]: the C ABI resolves this handle as a `View` too, so
/// every `View` method is available and a `&VirtualList` coerces to `&View`.
#[derive(Debug)]
#[repr(transparent)]
pub struct VirtualList {
    handle: cnativeapi::native_virtual_list_t,
}

impl std::ops::Deref for VirtualList {
    type Target = View;
    fn deref(&self) -> &View {
        // Both are #[repr(transparent)] over the same handle type.
        unsafe { &*(self as *const VirtualList as *const View) }
    }
}

impl AsRef<View> for VirtualList {
    fn as_ref(&self) -> &View {
        self
    }
}

impl VirtualList {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_virtual_list_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_virtual_list_t {
        self.handle
    }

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
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(i64, i32) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0, arg1)));
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(i64, i32) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(i64, i32) + Send + Sync>));
                }));
            }
        }
        let handler_user_data = handler
            .map(|value| into_user_data(std::sync::Arc::from(value)))
            .unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_virtual_list_set_bind_slot_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(release));
        }
    }

    pub fn set_recycle_slot_handler(&self, handler: Option<Box<dyn Fn(i64) + Send + Sync>>) {
        unsafe extern "C" fn trampoline(arg0: i64, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(i64) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0)));
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(i64) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(i64) + Send + Sync>));
                }));
            }
        }
        let handler_user_data = handler
            .map(|value| into_user_data(std::sync::Arc::from(value)))
            .unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_virtual_list_set_recycle_slot_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(release));
        }
    }

    pub fn set_teardown_slot_handler(&self, handler: Option<Box<dyn Fn(i64) + Send + Sync>>) {
        unsafe extern "C" fn trampoline(arg0: i64, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(i64) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0)));
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(i64) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(i64) + Send + Sync>));
                }));
            }
        }
        let handler_user_data = handler
            .map(|value| into_user_data(std::sync::Arc::from(value)))
            .unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_virtual_list_set_teardown_slot_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(release));
        }
    }

    pub fn set_scrolled_handler(&self, handler: Option<Box<dyn Fn(f64, f64) + Send + Sync>>) {
        unsafe extern "C" fn trampoline(arg0: f64, arg1: f64, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(f64, f64) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0, arg1)));
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(f64, f64) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(f64, f64) + Send + Sync>));
                }));
            }
        }
        let handler_user_data = handler
            .map(|value| into_user_data(std::sync::Arc::from(value)))
            .unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_virtual_list_set_scrolled_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(release));
        }
    }

}

impl Drop for VirtualList {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_virtual_list_free(self.handle) };
        }
    }
}

/// A `VirtualList` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct VirtualListRef(cnativeapi::native_virtual_list_t);

impl VirtualListRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_virtual_list_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_virtual_list_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `VirtualList` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&VirtualList) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(VirtualList { handle: self.0 });
        f(&borrowed)
    }
}

