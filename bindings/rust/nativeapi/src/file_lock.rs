// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

pub type FileLockId = u32;

define_handle!(FileLock, FileLockRef, cnativeapi::native_file_lock_t, native_file_lock_free);

impl FileLock {
    /// Creates a new `FileLock`; returns `None` if the native side failed.
    pub fn new(path: &str) -> Option<Self> {
        let path_native = CString::new(path).expect("string argument contains interior nul byte");
        unsafe {
            Self::from_raw(cnativeapi::native_file_lock_create(path_native.as_ptr()))
        }
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_file_lock_is_supported()
        }
    }

    pub fn id(&self) -> FileLockId {
        unsafe {
            cnativeapi::native_file_lock_get_id(self.handle)
        }
    }

    pub fn path(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_file_lock_get_path(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn lock(&self) -> bool {
        unsafe {
            cnativeapi::native_file_lock_lock(self.handle)
        }
    }

    pub fn try_lock(&self) -> bool {
        unsafe {
            cnativeapi::native_file_lock_try_lock(self.handle)
        }
    }

    pub fn unlock(&self) -> bool {
        unsafe {
            cnativeapi::native_file_lock_unlock(self.handle)
        }
    }

    pub fn is_locked(&self) -> bool {
        unsafe {
            cnativeapi::native_file_lock_is_locked(self.handle)
        }
    }

}

