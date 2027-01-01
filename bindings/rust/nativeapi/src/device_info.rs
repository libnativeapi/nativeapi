// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

define_enum!(DeviceFormFactor, cnativeapi::native_device_form_factor_t, Unknown, Unknown => NATIVE_DEVICE_FORM_FACTOR_UNKNOWN = 0, Desktop => NATIVE_DEVICE_FORM_FACTOR_DESKTOP = 1, Phone => NATIVE_DEVICE_FORM_FACTOR_PHONE = 2, Tablet => NATIVE_DEVICE_FORM_FACTOR_TABLET = 3, Foldable => NATIVE_DEVICE_FORM_FACTOR_FOLDABLE = 4, Wearable => NATIVE_DEVICE_FORM_FACTOR_WEARABLE = 5, Tv => NATIVE_DEVICE_FORM_FACTOR_TV = 6);

define_enum!(DesktopEnvironment, cnativeapi::native_desktop_environment_t, Unknown, Unknown => NATIVE_DESKTOP_ENVIRONMENT_UNKNOWN = 0, Gnome => NATIVE_DESKTOP_ENVIRONMENT_GNOME = 1, Kde => NATIVE_DESKTOP_ENVIRONMENT_KDE = 2, Ubuntu => NATIVE_DESKTOP_ENVIRONMENT_UBUNTU = 3, Hyprland => NATIVE_DESKTOP_ENVIRONMENT_HYPRLAND = 4, Omarchy => NATIVE_DESKTOP_ENVIRONMENT_OMARCHY = 5, Xfce => NATIVE_DESKTOP_ENVIRONMENT_XFCE = 6, Cinnamon => NATIVE_DESKTOP_ENVIRONMENT_CINNAMON = 7, Mate => NATIVE_DESKTOP_ENVIRONMENT_MATE = 8, Lxqt => NATIVE_DESKTOP_ENVIRONMENT_LXQT = 9, Unity => NATIVE_DESKTOP_ENVIRONMENT_UNITY = 10);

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

    pub fn get_desktop_environment() -> DesktopEnvironment {
        unsafe {
            DesktopEnvironment::from_raw(cnativeapi::native_device_info_get_desktop_environment())
        }
    }

    pub fn resolve_desktop_environment(environment: &[String], os_name: &str) -> DesktopEnvironment {
        let environment_owned: Vec<CString> = environment
            .iter()
            .map(|value| CString::new(value.as_str()).unwrap_or_default())
            .collect();
        let mut environment_ptrs: Vec<*mut std::os::raw::c_char> =
            environment_owned.iter().map(|value| value.as_ptr() as *mut _).collect();
        let environment_native = cnativeapi::native_string_list_t {
            items: environment_ptrs.as_mut_ptr(),
            count: environment_ptrs.len() as std::os::raw::c_long,
        };
        let os_name_native = CString::new(os_name).expect("string argument contains interior nul byte");
        unsafe {
            DesktopEnvironment::from_raw(cnativeapi::native_device_info_resolve_desktop_environment(environment_native, os_name_native.as_ptr()))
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

