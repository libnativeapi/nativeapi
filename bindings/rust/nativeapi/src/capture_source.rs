// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::display::Display;
use crate::window::Window;

define_enum!(CaptureSourceType, cnativeapi::native_capture_source_type_t, None, None => NATIVE_CAPTURE_SOURCE_TYPE_NONE = 0, Display => NATIVE_CAPTURE_SOURCE_TYPE_DISPLAY = 1, Window => NATIVE_CAPTURE_SOURCE_TYPE_WINDOW = 2, Unknown => NATIVE_CAPTURE_SOURCE_TYPE_UNKNOWN = 3);

define_handle!(CaptureSource, CaptureSourceRef, cnativeapi::native_capture_source_t, native_capture_source_free);

impl CaptureSource {
    pub fn from_display(display: Option<&Display>) -> Option<CaptureSource> {
        unsafe {
            CaptureSource::from_raw(cnativeapi::native_capture_source_from_display(display.map_or(0, |value| value.as_raw())))
        }
    }

    pub fn from_window(window: Option<&Window>) -> Option<CaptureSource> {
        unsafe {
            CaptureSource::from_raw(cnativeapi::native_capture_source_from_window(window.map_or(0, |value| value.as_raw())))
        }
    }

    pub fn r#type(&self) -> CaptureSourceType {
        unsafe {
            CaptureSourceType::from_raw(cnativeapi::native_capture_source_get_type(self.handle))
        }
    }

    pub fn name(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_capture_source_get_name(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

}

