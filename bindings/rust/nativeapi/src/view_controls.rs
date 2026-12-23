// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::view::View;

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum SeparatorOrientation {
    Horizontal = 0,
    Vertical = 1,
}

impl SeparatorOrientation {
    pub(crate) fn from_raw(raw: cnativeapi::native_separator_orientation_t) -> Self {
        match raw {
            cnativeapi::NATIVE_SEPARATOR_ORIENTATION_HORIZONTAL => Self::Horizontal,
            cnativeapi::NATIVE_SEPARATOR_ORIENTATION_VERTICAL => Self::Vertical,
            _ => Self::Horizontal,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_separator_orientation_t {
        self as cnativeapi::native_separator_orientation_t
    }
}

/// Owned handle to a native `Toggle`.
///
/// Derefs to [`View`]: the C ABI resolves this handle as a `View` too, so
/// every `View` method is available and a `&Toggle` coerces to `&View`.
#[derive(Debug)]
#[repr(transparent)]
pub struct Toggle {
    handle: cnativeapi::native_toggle_t,
}

impl std::ops::Deref for Toggle {
    type Target = View;
    fn deref(&self) -> &View {
        // Both are #[repr(transparent)] over the same handle type.
        unsafe { &*(self as *const Toggle as *const View) }
    }
}

impl AsRef<View> for Toggle {
    fn as_ref(&self) -> &View {
        self
    }
}

impl Toggle {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_toggle_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_toggle_t {
        self.handle
    }

    /// Creates a new `Toggle`; returns `None` if the native side failed.
    pub fn new(is_checked: bool) -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_toggle_create(is_checked))
        }
    }

    pub fn set_checked(&self, is_checked: bool) {
        unsafe {
            cnativeapi::native_toggle_set_checked(self.handle, is_checked);
        }
    }

    pub fn is_checked(&self) -> bool {
        unsafe {
            cnativeapi::native_toggle_is_checked(self.handle)
        }
    }

    pub fn set_changed_handler(&self, handler: Option<Box<dyn Fn(bool) + Send + Sync>>) {
        unsafe extern "C" fn trampoline(arg0: bool, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0)));
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool) + Send + Sync>));
                }));
            }
        }
        let handler_user_data = handler
            .map(|value| into_user_data(std::sync::Arc::from(value)))
            .unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_toggle_set_changed_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(release));
        }
    }

}

impl Drop for Toggle {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_toggle_free(self.handle) };
        }
    }
}

/// A `Toggle` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ToggleRef(cnativeapi::native_toggle_t);

impl ToggleRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_toggle_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_toggle_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `Toggle` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&Toggle) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(Toggle { handle: self.0 });
        f(&borrowed)
    }
}

/// Owned handle to a native `Checkbox`.
///
/// Derefs to [`View`]: the C ABI resolves this handle as a `View` too, so
/// every `View` method is available and a `&Checkbox` coerces to `&View`.
#[derive(Debug)]
#[repr(transparent)]
pub struct Checkbox {
    handle: cnativeapi::native_checkbox_t,
}

impl std::ops::Deref for Checkbox {
    type Target = View;
    fn deref(&self) -> &View {
        // Both are #[repr(transparent)] over the same handle type.
        unsafe { &*(self as *const Checkbox as *const View) }
    }
}

impl AsRef<View> for Checkbox {
    fn as_ref(&self) -> &View {
        self
    }
}

impl Checkbox {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_checkbox_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_checkbox_t {
        self.handle
    }

    /// Creates a new `Checkbox`; returns `None` if the native side failed.
    pub fn new(text: &str, is_checked: bool) -> Option<Self> {
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        unsafe {
            Self::from_raw(cnativeapi::native_checkbox_create(text_native.as_ptr(), is_checked))
        }
    }

    pub fn set_text(&self, text: &str) {
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_checkbox_set_text(self.handle, text_native.as_ptr());
        }
    }

    pub fn text(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_checkbox_get_text(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_checked(&self, is_checked: bool) {
        unsafe {
            cnativeapi::native_checkbox_set_checked(self.handle, is_checked);
        }
    }

    pub fn is_checked(&self) -> bool {
        unsafe {
            cnativeapi::native_checkbox_is_checked(self.handle)
        }
    }

    pub fn set_changed_handler(&self, handler: Option<Box<dyn Fn(bool) + Send + Sync>>) {
        unsafe extern "C" fn trampoline(arg0: bool, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0)));
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool) + Send + Sync>));
                }));
            }
        }
        let handler_user_data = handler
            .map(|value| into_user_data(std::sync::Arc::from(value)))
            .unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_checkbox_set_changed_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(release));
        }
    }

}

impl Drop for Checkbox {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_checkbox_free(self.handle) };
        }
    }
}

/// A `Checkbox` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct CheckboxRef(cnativeapi::native_checkbox_t);

impl CheckboxRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_checkbox_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_checkbox_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `Checkbox` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&Checkbox) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(Checkbox { handle: self.0 });
        f(&borrowed)
    }
}

/// Owned handle to a native `Slider`.
///
/// Derefs to [`View`]: the C ABI resolves this handle as a `View` too, so
/// every `View` method is available and a `&Slider` coerces to `&View`.
#[derive(Debug)]
#[repr(transparent)]
pub struct Slider {
    handle: cnativeapi::native_slider_t,
}

impl std::ops::Deref for Slider {
    type Target = View;
    fn deref(&self) -> &View {
        // Both are #[repr(transparent)] over the same handle type.
        unsafe { &*(self as *const Slider as *const View) }
    }
}

impl AsRef<View> for Slider {
    fn as_ref(&self) -> &View {
        self
    }
}

impl Slider {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_slider_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_slider_t {
        self.handle
    }

    /// Creates a new `Slider`; returns `None` if the native side failed.
    pub fn new(min_value: f64, max_value: f64, value: f64) -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_slider_create(min_value, max_value, value))
        }
    }

    pub fn set_value(&self, value: f64) {
        unsafe {
            cnativeapi::native_slider_set_value(self.handle, value);
        }
    }

    pub fn value(&self) -> f64 {
        unsafe {
            cnativeapi::native_slider_get_value(self.handle)
        }
    }

    pub fn set_range(&self, min_value: f64, max_value: f64) {
        unsafe {
            cnativeapi::native_slider_set_range(self.handle, min_value, max_value);
        }
    }

    pub fn minimum_value(&self) -> f64 {
        unsafe {
            cnativeapi::native_slider_get_minimum_value(self.handle)
        }
    }

    pub fn maximum_value(&self) -> f64 {
        unsafe {
            cnativeapi::native_slider_get_maximum_value(self.handle)
        }
    }

    pub fn set_step(&self, step: f64) {
        unsafe {
            cnativeapi::native_slider_set_step(self.handle, step);
        }
    }

    pub fn step(&self) -> f64 {
        unsafe {
            cnativeapi::native_slider_get_step(self.handle)
        }
    }

    pub fn set_value_changed_handler(&self, handler: Option<Box<dyn Fn(f64) + Send + Sync>>) {
        unsafe extern "C" fn trampoline(arg0: f64, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(f64) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0)));
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(f64) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(f64) + Send + Sync>));
                }));
            }
        }
        let handler_user_data = handler
            .map(|value| into_user_data(std::sync::Arc::from(value)))
            .unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_slider_set_value_changed_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(release));
        }
    }

}

impl Drop for Slider {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_slider_free(self.handle) };
        }
    }
}

/// A `Slider` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct SliderRef(cnativeapi::native_slider_t);

impl SliderRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_slider_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_slider_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `Slider` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&Slider) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(Slider { handle: self.0 });
        f(&borrowed)
    }
}

/// Owned handle to a native `Picker`.
///
/// Derefs to [`View`]: the C ABI resolves this handle as a `View` too, so
/// every `View` method is available and a `&Picker` coerces to `&View`.
#[derive(Debug)]
#[repr(transparent)]
pub struct Picker {
    handle: cnativeapi::native_picker_t,
}

impl std::ops::Deref for Picker {
    type Target = View;
    fn deref(&self) -> &View {
        // Both are #[repr(transparent)] over the same handle type.
        unsafe { &*(self as *const Picker as *const View) }
    }
}

impl AsRef<View> for Picker {
    fn as_ref(&self) -> &View {
        self
    }
}

impl Picker {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_picker_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_picker_t {
        self.handle
    }

    /// Creates a new `Picker`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_picker_create())
        }
    }

    pub fn set_items(&self, items: &[String]) {
        let items_owned: Vec<CString> = items
            .iter()
            .map(|value| CString::new(value.as_str()).unwrap_or_default())
            .collect();
        let mut items_ptrs: Vec<*mut std::os::raw::c_char> =
            items_owned.iter().map(|value| value.as_ptr() as *mut _).collect();
        let items_native = cnativeapi::native_string_list_t {
            items: items_ptrs.as_mut_ptr(),
            count: items_ptrs.len() as std::os::raw::c_long,
        };
        unsafe {
            cnativeapi::native_picker_set_items(self.handle, items_native);
        }
    }

    pub fn items(&self) -> Vec<String> {
        unsafe {
            let mut list = cnativeapi::native_picker_get_items(self.handle);
            let mut items = Vec::new();
            if !list.items.is_null() {
                for index in 0..list.count as isize {
                    let ptr = *list.items.offset(index);
                    items.push(if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() });
                }
            }
            cnativeapi::native_string_list_free(&mut list);
            items
        }
    }

    pub fn set_selected_index(&self, index: i32) {
        unsafe {
            cnativeapi::native_picker_set_selected_index(self.handle, index);
        }
    }

    pub fn selected_index(&self) -> i32 {
        unsafe {
            cnativeapi::native_picker_get_selected_index(self.handle)
        }
    }

    pub fn set_selection_changed_handler(&self, handler: Option<Box<dyn Fn(i32) + Send + Sync>>) {
        unsafe extern "C" fn trampoline(arg0: i32, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(i32) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0)));
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(i32) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(i32) + Send + Sync>));
                }));
            }
        }
        let handler_user_data = handler
            .map(|value| into_user_data(std::sync::Arc::from(value)))
            .unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_picker_set_selection_changed_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(release));
        }
    }

}

impl Drop for Picker {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_picker_free(self.handle) };
        }
    }
}

/// A `Picker` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct PickerRef(cnativeapi::native_picker_t);

impl PickerRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_picker_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_picker_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `Picker` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&Picker) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(Picker { handle: self.0 });
        f(&borrowed)
    }
}

/// Owned handle to a native `ProgressBar`.
///
/// Derefs to [`View`]: the C ABI resolves this handle as a `View` too, so
/// every `View` method is available and a `&ProgressBar` coerces to `&View`.
#[derive(Debug)]
#[repr(transparent)]
pub struct ProgressBar {
    handle: cnativeapi::native_progress_bar_t,
}

impl std::ops::Deref for ProgressBar {
    type Target = View;
    fn deref(&self) -> &View {
        // Both are #[repr(transparent)] over the same handle type.
        unsafe { &*(self as *const ProgressBar as *const View) }
    }
}

impl AsRef<View> for ProgressBar {
    fn as_ref(&self) -> &View {
        self
    }
}

impl ProgressBar {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_progress_bar_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_progress_bar_t {
        self.handle
    }

    /// Creates a new `ProgressBar`; returns `None` if the native side failed.
    pub fn new(value: f64) -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_progress_bar_create(value))
        }
    }

    pub fn set_value(&self, value: f64) {
        unsafe {
            cnativeapi::native_progress_bar_set_value(self.handle, value);
        }
    }

    pub fn value(&self) -> f64 {
        unsafe {
            cnativeapi::native_progress_bar_get_value(self.handle)
        }
    }

    pub fn set_indeterminate(&self, is_indeterminate: bool) {
        unsafe {
            cnativeapi::native_progress_bar_set_indeterminate(self.handle, is_indeterminate);
        }
    }

    pub fn is_indeterminate(&self) -> bool {
        unsafe {
            cnativeapi::native_progress_bar_is_indeterminate(self.handle)
        }
    }

}

impl Drop for ProgressBar {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_progress_bar_free(self.handle) };
        }
    }
}

/// A `ProgressBar` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ProgressBarRef(cnativeapi::native_progress_bar_t);

impl ProgressBarRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_progress_bar_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_progress_bar_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `ProgressBar` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&ProgressBar) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(ProgressBar { handle: self.0 });
        f(&borrowed)
    }
}

/// Owned handle to a native `Separator`.
///
/// Derefs to [`View`]: the C ABI resolves this handle as a `View` too, so
/// every `View` method is available and a `&Separator` coerces to `&View`.
#[derive(Debug)]
#[repr(transparent)]
pub struct Separator {
    handle: cnativeapi::native_separator_t,
}

impl std::ops::Deref for Separator {
    type Target = View;
    fn deref(&self) -> &View {
        // Both are #[repr(transparent)] over the same handle type.
        unsafe { &*(self as *const Separator as *const View) }
    }
}

impl AsRef<View> for Separator {
    fn as_ref(&self) -> &View {
        self
    }
}

impl Separator {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_separator_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_separator_t {
        self.handle
    }

    /// Creates a new `Separator`; returns `None` if the native side failed.
    pub fn new(orientation: SeparatorOrientation) -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_separator_create(orientation.to_raw()))
        }
    }

    pub fn set_orientation(&self, orientation: SeparatorOrientation) {
        unsafe {
            cnativeapi::native_separator_set_orientation(self.handle, orientation.to_raw());
        }
    }

    pub fn orientation(&self) -> SeparatorOrientation {
        unsafe {
            SeparatorOrientation::from_raw(cnativeapi::native_separator_get_orientation(self.handle))
        }
    }

}

impl Drop for Separator {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_separator_free(self.handle) };
        }
    }
}

/// A `Separator` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct SeparatorRef(cnativeapi::native_separator_t);

impl SeparatorRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_separator_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_separator_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `Separator` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&Separator) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(Separator { handle: self.0 });
        f(&borrowed)
    }
}

