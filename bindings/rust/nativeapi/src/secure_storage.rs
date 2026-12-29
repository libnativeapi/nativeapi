// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

define_enum!(SecureStorageAccessibility, cnativeapi::native_secure_storage_accessibility_t, AfterFirstUnlock, AfterFirstUnlock => NATIVE_SECURE_STORAGE_ACCESSIBILITY_AFTER_FIRST_UNLOCK = 0, WhenUnlocked => NATIVE_SECURE_STORAGE_ACCESSIBILITY_WHEN_UNLOCKED = 1, AfterFirstUnlockThisDeviceOnly => NATIVE_SECURE_STORAGE_ACCESSIBILITY_AFTER_FIRST_UNLOCK_THIS_DEVICE_ONLY = 2, WhenUnlockedThisDeviceOnly => NATIVE_SECURE_STORAGE_ACCESSIBILITY_WHEN_UNLOCKED_THIS_DEVICE_ONLY = 3);

define_enum!(SecureStorageStatus, cnativeapi::native_secure_storage_status_t, Ok, Ok => NATIVE_SECURE_STORAGE_STATUS_OK = 0, NotFound => NATIVE_SECURE_STORAGE_STATUS_NOT_FOUND = 1, AccessDenied => NATIVE_SECURE_STORAGE_STATUS_ACCESS_DENIED = 2, DeviceLocked => NATIVE_SECURE_STORAGE_STATUS_DEVICE_LOCKED = 3, InvalidArgument => NATIVE_SECURE_STORAGE_STATUS_INVALID_ARGUMENT = 4, TooLarge => NATIVE_SECURE_STORAGE_STATUS_TOO_LARGE = 5, IoError => NATIVE_SECURE_STORAGE_STATUS_IO_ERROR = 6, Unsupported => NATIVE_SECURE_STORAGE_STATUS_UNSUPPORTED = 7);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct SecureReadResult {
    pub status: SecureStorageStatus,
    pub value: Option<String>,
}

impl SecureReadResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_secure_read_result_t) -> Self {
        Self {
            status: SecureStorageStatus::from_raw(raw.status),
            value: if raw.value.is_null() { None } else { Some(CStr::from_ptr(raw.value).to_string_lossy().into_owned()) },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfSecureReadResult {
        let mut raw = cnativeapi::native_secure_read_result_t::default();
        raw.status = self.status.to_raw();
        let value_owned = self.value.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.value = value_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        RawOfSecureReadResult { raw, _owned: (value_owned, ()) }
    }
}

/// `SecureReadResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfSecureReadResult {
    pub(crate) raw: cnativeapi::native_secure_read_result_t,
    _owned: (Option<CString>, ()),
}

define_handle!(SecureStorage, SecureStorageRef, cnativeapi::native_secure_storage_t, native_secure_storage_free);

impl SecureStorage {
    /// Creates a new `SecureStorage`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_secure_storage_create())
        }
    }

    /// Creates a new `SecureStorage`; returns `None` if the native side failed.
    pub fn with_scope(scope: &str) -> Option<Self> {
        let scope_native = CString::new(scope).expect("string argument contains interior nul byte");
        unsafe {
            Self::from_raw(cnativeapi::native_secure_storage_create_with_scope(scope_native.as_ptr()))
        }
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_secure_storage_is_supported()
        }
    }

    pub fn is_available() -> bool {
        unsafe {
            cnativeapi::native_secure_storage_is_available()
        }
    }

    pub fn set_accessibility(&self, accessibility: SecureStorageAccessibility) {
        unsafe {
            cnativeapi::native_secure_storage_set_accessibility(self.handle, accessibility.to_raw());
        }
    }

    pub fn accessibility(&self) -> SecureStorageAccessibility {
        unsafe {
            SecureStorageAccessibility::from_raw(cnativeapi::native_secure_storage_get_accessibility(self.handle))
        }
    }

    pub fn set_interaction_allowed(&self, is_interaction_allowed: bool) {
        unsafe {
            cnativeapi::native_secure_storage_set_interaction_allowed(self.handle, is_interaction_allowed);
        }
    }

    pub fn is_interaction_allowed(&self) -> bool {
        unsafe {
            cnativeapi::native_secure_storage_is_interaction_allowed(self.handle)
        }
    }

    pub fn set(&self, key: &str, value: &str) -> bool {
        let key_native = CString::new(key).expect("string argument contains interior nul byte");
        let value_native = CString::new(value).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_secure_storage_set(self.handle, key_native.as_ptr(), value_native.as_ptr())
        }
    }

    pub fn get(&self, key: &str, default_value: &str) -> Option<String> {
        let key_native = CString::new(key).expect("string argument contains interior nul byte");
        let default_value_native = CString::new(default_value).expect("string argument contains interior nul byte");
        unsafe {
            let ptr = cnativeapi::native_secure_storage_get(self.handle, key_native.as_ptr(), default_value_native.as_ptr());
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
            cnativeapi::native_secure_storage_remove(self.handle, key_native.as_ptr())
        }
    }

    pub fn clear(&self) -> bool {
        unsafe {
            cnativeapi::native_secure_storage_clear(self.handle)
        }
    }

    pub fn contains(&self, key: &str) -> bool {
        let key_native = CString::new(key).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_secure_storage_contains(self.handle, key_native.as_ptr())
        }
    }

    pub fn keys(&self) -> Vec<String> {
        unsafe {
            let mut list = cnativeapi::native_secure_storage_get_keys(self.handle);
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
            cnativeapi::native_secure_storage_get_size(self.handle)
        }
    }

    pub fn all(&self) -> std::collections::HashMap<String, String> {
        unsafe {
            let mut raw = cnativeapi::native_secure_storage_get_all(self.handle);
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

    pub fn read(&self, key: &str) -> SecureReadResult {
        let key_native = CString::new(key).expect("string argument contains interior nul byte");
        unsafe {
            let mut raw = cnativeapi::native_secure_storage_read(self.handle, key_native.as_ptr());
            let result = SecureReadResult::from_raw(&raw);
            cnativeapi::native_secure_read_result_free(&mut raw);
            result
        }
    }

    pub fn write_base64(&self, key: &str, base64_data: &str) -> bool {
        let key_native = CString::new(key).expect("string argument contains interior nul byte");
        let base64_data_native = CString::new(base64_data).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_secure_storage_write_base64(self.handle, key_native.as_ptr(), base64_data_native.as_ptr())
        }
    }

    pub fn read_base64(&self, key: &str) -> SecureReadResult {
        let key_native = CString::new(key).expect("string argument contains interior nul byte");
        unsafe {
            let mut raw = cnativeapi::native_secure_storage_read_base64(self.handle, key_native.as_ptr());
            let result = SecureReadResult::from_raw(&raw);
            cnativeapi::native_secure_read_result_free(&mut raw);
            result
        }
    }

    pub fn get_keys_with_prefix(&self, prefix: &str) -> Vec<String> {
        let prefix_native = CString::new(prefix).expect("string argument contains interior nul byte");
        unsafe {
            let mut list = cnativeapi::native_secure_storage_get_keys_with_prefix(self.handle, prefix_native.as_ptr());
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

    pub fn scope(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_secure_storage_get_scope(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

}

