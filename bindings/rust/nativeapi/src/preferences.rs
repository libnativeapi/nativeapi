// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

define_handle!(Preferences, PreferencesRef, cnativeapi::native_preferences_t, native_preferences_free);

impl Preferences {
    /// Creates a new `Preferences`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_preferences_create())
        }
    }

    /// Creates a new `Preferences`; returns `None` if the native side failed.
    pub fn with_scope(scope: &str) -> Option<Self> {
        let scope_native = CString::new(scope).expect("string argument contains interior nul byte");
        unsafe {
            Self::from_raw(cnativeapi::native_preferences_create_with_scope(scope_native.as_ptr()))
        }
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_preferences_is_supported()
        }
    }

    pub fn set(&self, key: &str, value: &str) -> bool {
        let key_native = CString::new(key).expect("string argument contains interior nul byte");
        let value_native = CString::new(value).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_preferences_set(self.handle, key_native.as_ptr(), value_native.as_ptr())
        }
    }

    pub fn get(&self, key: &str, default_value: &str) -> Option<String> {
        let key_native = CString::new(key).expect("string argument contains interior nul byte");
        let default_value_native = CString::new(default_value).expect("string argument contains interior nul byte");
        unsafe {
            let ptr = cnativeapi::native_preferences_get(self.handle, key_native.as_ptr(), default_value_native.as_ptr());
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn get_optional(&self, key: &str) -> Option<String> {
        let key_native = CString::new(key).expect("string argument contains interior nul byte");
        unsafe {
            let ptr = cnativeapi::native_preferences_get_optional(self.handle, key_native.as_ptr());
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn remove(&self, key: &str) -> bool {
        let key_native = CString::new(key).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_preferences_remove(self.handle, key_native.as_ptr())
        }
    }

    pub fn clear(&self) -> bool {
        unsafe {
            cnativeapi::native_preferences_clear(self.handle)
        }
    }

    pub fn contains(&self, key: &str) -> bool {
        let key_native = CString::new(key).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_preferences_contains(self.handle, key_native.as_ptr())
        }
    }

    pub fn keys(&self) -> Vec<String> {
        unsafe {
            let mut list = cnativeapi::native_preferences_get_keys(self.handle);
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

    pub fn size(&self) -> std::os::raw::c_ulong {
        unsafe {
            cnativeapi::native_preferences_get_size(self.handle)
        }
    }

    pub fn all(&self) -> std::collections::HashMap<String, String> {
        unsafe {
            let mut raw = cnativeapi::native_preferences_get_all(self.handle);
            let mut entries = std::collections::HashMap::new();
            if !raw.keys.is_null() && !raw.values.is_null() {
                for index in 0..raw.count as isize {
                    let key = *raw.keys.offset(index);
                    let value = *raw.values.offset(index);
                    if key.is_null() {
                        continue;
                    }
                    entries.insert(
                        CStr::from_ptr(key).to_string_lossy().into_owned(),
                        if value.is_null() { String::new() } else { CStr::from_ptr(value).to_string_lossy().into_owned() },
                    );
                }
            }
            cnativeapi::native_string_map_free(&mut raw);
            entries
        }
    }

    pub fn scope(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_preferences_get_scope(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

}

