// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

pub struct FileManager;

impl FileManager {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_file_manager_is_supported()
        }
    }

    pub fn reveal(path: &str) -> bool {
        let path_native = CString::new(path).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_file_manager_reveal(path_native.as_ptr())
        }
    }

    pub fn open_path(path: &str) -> bool {
        let path_native = CString::new(path).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_file_manager_open_path(path_native.as_ptr())
        }
    }

}

