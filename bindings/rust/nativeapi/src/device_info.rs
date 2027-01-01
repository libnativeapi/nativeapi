// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

define_enum!(DeviceFormFactor, cnativeapi::native_device_form_factor_t, Unknown, Unknown => NATIVE_DEVICE_FORM_FACTOR_UNKNOWN = 0, Desktop => NATIVE_DEVICE_FORM_FACTOR_DESKTOP = 1, Phone => NATIVE_DEVICE_FORM_FACTOR_PHONE = 2, Tablet => NATIVE_DEVICE_FORM_FACTOR_TABLET = 3, Foldable => NATIVE_DEVICE_FORM_FACTOR_FOLDABLE = 4, Wearable => NATIVE_DEVICE_FORM_FACTOR_WEARABLE = 5, Tv => NATIVE_DEVICE_FORM_FACTOR_TV = 6);

pub struct DeviceInfo;

impl DeviceInfo {
    pub fn get_name() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_device_info_get_name();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn get_model() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_device_info_get_model();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn get_manufacturer() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_device_info_get_manufacturer();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn get_os_name() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_device_info_get_os_name();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn get_os_version() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_device_info_get_os_version();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn get_os_api_level() -> i32 {
        unsafe {
            cnativeapi::native_device_info_get_os_api_level()
        }
    }

    pub fn get_form_factor() -> DeviceFormFactor {
        unsafe {
            DeviceFormFactor::from_raw(cnativeapi::native_device_info_get_form_factor())
        }
    }

    pub fn is_touch_input_detection_supported() -> bool {
        unsafe {
            cnativeapi::native_device_info_is_touch_input_detection_supported()
        }
    }

    pub fn has_touch_input() -> bool {
        unsafe {
            cnativeapi::native_device_info_has_touch_input()
        }
    }

    pub fn get_kernel_version() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_device_info_get_kernel_version();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn get_architecture() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_device_info_get_architecture();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

}

