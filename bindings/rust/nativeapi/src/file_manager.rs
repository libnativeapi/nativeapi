// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

pub type FileWatchId = u32;

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum FileReadTextStatus {
    Ok = 0,
    InvalidPath = 1,
    NotFound = 2,
    PermissionDenied = 3,
    TooLarge = 4,
    InvalidUtf8 = 5,
    NotAFile = 6,
    IoError = 7,
    Unsupported = 8,
}

impl FileReadTextStatus {
    pub(crate) fn from_raw(raw: cnativeapi::native_file_read_text_status_t) -> Self {
        match raw {
            cnativeapi::NATIVE_FILE_READ_TEXT_STATUS_OK => Self::Ok,
            cnativeapi::NATIVE_FILE_READ_TEXT_STATUS_INVALID_PATH => Self::InvalidPath,
            cnativeapi::NATIVE_FILE_READ_TEXT_STATUS_NOT_FOUND => Self::NotFound,
            cnativeapi::NATIVE_FILE_READ_TEXT_STATUS_PERMISSION_DENIED => Self::PermissionDenied,
            cnativeapi::NATIVE_FILE_READ_TEXT_STATUS_TOO_LARGE => Self::TooLarge,
            cnativeapi::NATIVE_FILE_READ_TEXT_STATUS_INVALID_UTF8 => Self::InvalidUtf8,
            cnativeapi::NATIVE_FILE_READ_TEXT_STATUS_NOT_A_FILE => Self::NotAFile,
            cnativeapi::NATIVE_FILE_READ_TEXT_STATUS_IO_ERROR => Self::IoError,
            cnativeapi::NATIVE_FILE_READ_TEXT_STATUS_UNSUPPORTED => Self::Unsupported,
            _ => Self::Ok,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_file_read_text_status_t {
        self as cnativeapi::native_file_read_text_status_t
    }
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct FileReadTextResult {
    pub status: FileReadTextStatus,
    pub content: Option<String>,
}

impl FileReadTextResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_file_read_text_result_t) -> Self {
        Self {
            status: FileReadTextStatus::from_raw(raw.status),
            content: if raw.content.is_null() { None } else { Some(CStr::from_ptr(raw.content).to_string_lossy().into_owned()) },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfFileReadTextResult {
        let mut raw = cnativeapi::native_file_read_text_result_t::default();
        raw.status = self.status.to_raw();
        let content_owned = self.content.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.content = content_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        RawOfFileReadTextResult { raw, _owned: (content_owned, ()) }
    }
}

/// `FileReadTextResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfFileReadTextResult {
    pub(crate) raw: cnativeapi::native_file_read_text_result_t,
    _owned: (Option<CString>, ()),
}

/// One `FileWatchEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum FileWatchEvent {
    Changed { watch_id: FileWatchId, path: Option<String> },
}

impl FileWatchEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_file_watch_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_FILE_WATCH_EVENT_TYPE_CHANGED => Self::Changed { watch_id: raw.watch_id, path: if raw.path.is_null() { None } else { Some(CStr::from_ptr(raw.path).to_string_lossy().into_owned()) } },
            _ => return None,
        })
    }
}

pub struct FileManager;

impl FileManager {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_file_manager_is_supported()
        }
    }

    pub fn is_directory_watching_supported() -> bool {
        unsafe {
            cnativeapi::native_file_manager_is_directory_watching_supported()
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

    pub fn watch_directory(path: &str) -> FileWatchId {
        let path_native = CString::new(path).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_file_manager_watch_directory(path_native.as_ptr())
        }
    }

    pub fn unwatch_directory(watch_id: FileWatchId) -> bool {
        unsafe {
            cnativeapi::native_file_manager_unwatch_directory(watch_id)
        }
    }

    pub fn is_watching_directory(watch_id: FileWatchId) -> bool {
        unsafe {
            cnativeapi::native_file_manager_is_watching_directory(watch_id)
        }
    }

    pub fn read_utf8_text_file(path: &str, max_bytes: std::os::raw::c_ulong) -> FileReadTextResult {
        let path_native = CString::new(path).expect("string argument contains interior nul byte");
        unsafe {
            let mut raw = cnativeapi::native_file_manager_read_utf8_text_file(path_native.as_ptr(), max_bytes);
            let result = FileReadTextResult::from_raw(&raw);
            cnativeapi::native_file_read_text_result_free(&mut raw);
            result
        }
    }

    pub fn get_user_config_directory() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_file_manager_get_user_config_directory();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn get_user_state_directory() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_file_manager_get_user_state_directory();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    /// Registers `callback` for every `FileWatchEvent` this `FileManager` emits.
    ///
    /// The closure is dropped on the main thread once the listener is removed
    /// or its emitter destroyed.
    pub fn add_listener(callback: impl Fn(&FileWatchEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_file_watch_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() {
                return;
            }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let callback = &*(user_data as *const Box<dyn Fn(&FileWatchEvent) + Send + Sync>);
                if let Some(event) = FileWatchEvent::from_raw(&*event) {
                    callback(&event);
                }
            }));
        }
        let boxed: Box<Box<dyn Fn(&FileWatchEvent) + Send + Sync>> = Box::new(Box::new(callback));
        let user_data = Box::into_raw(boxed) as *mut std::ffi::c_void;
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut Box<dyn Fn(&FileWatchEvent) + Send + Sync>));
                }));
            }
        }
        unsafe { cnativeapi::native_file_manager_add_listener(Some(trampoline), user_data, Some(release)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool {
        unsafe { cnativeapi::native_file_manager_remove_listener(listener_id) }
    }

}

