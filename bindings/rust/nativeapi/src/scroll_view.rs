// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::geometry::{Point, Size};
use crate::view::View;

/// Owned handle to a native `ScrollView`.
///
/// Derefs to [`View`]: the C ABI resolves this handle as a `View` too, so
/// every `View` method is available and a `&ScrollView` coerces to `&View`.
#[derive(Debug)]
#[repr(transparent)]
pub struct ScrollView {
    handle: cnativeapi::native_scroll_view_t,
}

impl std::ops::Deref for ScrollView {
    type Target = View;
    fn deref(&self) -> &View {
        // Both are #[repr(transparent)] over the same handle type.
        unsafe { &*(self as *const ScrollView as *const View) }
    }
}

impl AsRef<View> for ScrollView {
    fn as_ref(&self) -> &View {
        self
    }
}

impl ScrollView {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_scroll_view_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_scroll_view_t {
        self.handle
    }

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
            cnativeapi::native_scroll_view_set_scrolled_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(release));
        }
    }

}

impl Drop for ScrollView {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_scroll_view_free(self.handle) };
        }
    }
}

/// A `ScrollView` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ScrollViewRef(cnativeapi::native_scroll_view_t);

impl ScrollViewRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_scroll_view_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_scroll_view_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `ScrollView` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&ScrollView) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(ScrollView { handle: self.0 });
        f(&borrowed)
    }
}

