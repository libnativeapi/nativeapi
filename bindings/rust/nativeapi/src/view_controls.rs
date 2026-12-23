// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::view::View;

define_enum!(SeparatorOrientation, cnativeapi::native_separator_orientation_t, Horizontal, Horizontal => NATIVE_SEPARATOR_ORIENTATION_HORIZONTAL = 0, Vertical => NATIVE_SEPARATOR_ORIENTATION_VERTICAL = 1);

define_handle!(Toggle, ToggleRef, cnativeapi::native_toggle_t, native_toggle_free, base = View);

impl Toggle {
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
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let handler_user_data = handler.map(|v| crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>(std::sync::Arc::from(v))).unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_toggle_set_changed_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>));
        }
    }

}

define_handle!(Checkbox, CheckboxRef, cnativeapi::native_checkbox_t, native_checkbox_free, base = View);

impl Checkbox {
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
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let handler_user_data = handler.map(|v| crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>(std::sync::Arc::from(v))).unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_checkbox_set_changed_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>));
        }
    }

}

define_handle!(Slider, SliderRef, cnativeapi::native_slider_t, native_slider_free, base = View);

impl Slider {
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
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(f64) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let handler_user_data = handler.map(|v| crate::support::box_user_data::<std::sync::Arc<dyn Fn(f64) + Send + Sync>>(std::sync::Arc::from(v))).unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_slider_set_value_changed_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(f64) + Send + Sync>>));
        }
    }

}

define_handle!(Picker, PickerRef, cnativeapi::native_picker_t, native_picker_free, base = View);

impl Picker {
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
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(i32) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let handler_user_data = handler.map(|v| crate::support::box_user_data::<std::sync::Arc<dyn Fn(i32) + Send + Sync>>(std::sync::Arc::from(v))).unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_picker_set_selection_changed_handler(self.handle, if handler_user_data.is_null() { None } else { Some(trampoline) }, handler_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(i32) + Send + Sync>>));
        }
    }

}

define_handle!(ProgressBar, ProgressBarRef, cnativeapi::native_progress_bar_t, native_progress_bar_free, base = View);

impl ProgressBar {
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

define_handle!(Separator, SeparatorRef, cnativeapi::native_separator_t, native_separator_free, base = View);

impl Separator {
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

