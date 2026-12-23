// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::geometry::Size;

define_handle!(Image, ImageRef, cnativeapi::native_image_t, native_image_free, native_object = native_image_get_native_object);

impl Image {
    pub fn from_file(file_path: &str) -> Option<Image> {
        let file_path_native = CString::new(file_path).expect("string argument contains interior nul byte");
        unsafe {
            Image::from_raw(cnativeapi::native_image_from_file(file_path_native.as_ptr()))
        }
    }

    pub fn from_base64(base64_data: &str) -> Option<Image> {
        let base64_data_native = CString::new(base64_data).expect("string argument contains interior nul byte");
        unsafe {
            Image::from_raw(cnativeapi::native_image_from_base64(base64_data_native.as_ptr()))
        }
    }

    pub fn size(&self) -> Size {
        unsafe {
            let raw = cnativeapi::native_image_get_size(self.handle);
            Size::from_raw(&raw)
        }
    }

    pub fn format(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_image_get_format(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn to_base64(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_image_to_base64(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn save_to_file(&self, file_path: &str) -> bool {
        let file_path_native = CString::new(file_path).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_image_save_to_file(self.handle, file_path_native.as_ptr())
        }
    }

}

