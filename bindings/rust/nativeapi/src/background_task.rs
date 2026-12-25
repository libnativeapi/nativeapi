// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

pub type BackgroundTaskId = u64;

pub struct BackgroundTaskManager;

impl BackgroundTaskManager {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_background_task_manager_is_supported()
        }
    }

    pub fn begin_task(reason: &str, on_expiration: impl Fn() + Send + Sync + 'static) -> BackgroundTaskId {
        let reason_native = CString::new(reason).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(user_data: *mut std::ffi::c_void) {
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn() + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb()));
        }
        let on_expiration_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn() + Send + Sync>>(std::sync::Arc::new(on_expiration));
        unsafe {
            cnativeapi::native_background_task_manager_begin_task(reason_native.as_ptr(), Some(trampoline), on_expiration_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn() + Send + Sync>>))
        }
    }

    pub fn end_task(task_id: BackgroundTaskId) -> bool {
        unsafe {
            cnativeapi::native_background_task_manager_end_task(task_id)
        }
    }

    pub fn get_remaining_time_ms(task_id: BackgroundTaskId) -> i64 {
        unsafe {
            cnativeapi::native_background_task_manager_get_remaining_time_ms(task_id)
        }
    }

}

