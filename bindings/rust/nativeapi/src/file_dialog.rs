// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::dialog::DialogModality;
use crate::window::Window;

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum FileDialogMode {
    OpenFile = 0,
    OpenFiles = 1,
    SaveFile = 2,
    SelectFolder = 3,
    SelectFolders = 4,
}

impl FileDialogMode {
    pub(crate) fn from_raw(raw: cnativeapi::native_file_dialog_mode_t) -> Self {
        match raw {
            cnativeapi::NATIVE_FILE_DIALOG_MODE_OPEN_FILE => Self::OpenFile,
            cnativeapi::NATIVE_FILE_DIALOG_MODE_OPEN_FILES => Self::OpenFiles,
            cnativeapi::NATIVE_FILE_DIALOG_MODE_SAVE_FILE => Self::SaveFile,
            cnativeapi::NATIVE_FILE_DIALOG_MODE_SELECT_FOLDER => Self::SelectFolder,
            cnativeapi::NATIVE_FILE_DIALOG_MODE_SELECT_FOLDERS => Self::SelectFolders,
            _ => Self::OpenFile,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_file_dialog_mode_t {
        self as cnativeapi::native_file_dialog_mode_t
    }
}

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum FileDialogResult {
    None = 0,
    Accepted = 1,
    Cancelled = 2,
    Failed = 3,
    PermissionDenied = 4,
    Unsupported = 5,
}

impl FileDialogResult {
    pub(crate) fn from_raw(raw: cnativeapi::native_file_dialog_result_t) -> Self {
        match raw {
            cnativeapi::NATIVE_FILE_DIALOG_RESULT_NONE => Self::None,
            cnativeapi::NATIVE_FILE_DIALOG_RESULT_ACCEPTED => Self::Accepted,
            cnativeapi::NATIVE_FILE_DIALOG_RESULT_CANCELLED => Self::Cancelled,
            cnativeapi::NATIVE_FILE_DIALOG_RESULT_FAILED => Self::Failed,
            cnativeapi::NATIVE_FILE_DIALOG_RESULT_PERMISSION_DENIED => Self::PermissionDenied,
            cnativeapi::NATIVE_FILE_DIALOG_RESULT_UNSUPPORTED => Self::Unsupported,
            _ => Self::None,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_file_dialog_result_t {
        self as cnativeapi::native_file_dialog_result_t
    }
}

/// Owned handle to a native `FileDialog`.
#[derive(Debug)]
#[repr(transparent)]
pub struct FileDialog {
    handle: cnativeapi::native_file_dialog_t,
}

impl FileDialog {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_file_dialog_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_file_dialog_t {
        self.handle
    }

    /// Creates a new `FileDialog`; returns `None` if the native side failed.
    pub fn new(mode: FileDialogMode) -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_file_dialog_create(mode.to_raw()))
        }
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_file_dialog_is_supported()
        }
    }

    pub fn is_mode_supported(mode: FileDialogMode) -> bool {
        unsafe {
            cnativeapi::native_file_dialog_is_mode_supported(mode.to_raw())
        }
    }

    pub fn set_parent_window(&self, window: Option<&Window>) -> bool {
        unsafe {
            cnativeapi::native_file_dialog_set_parent_window(self.handle, window.map_or(0, |value| value.as_raw()))
        }
    }

    pub fn set_file_types(&self, extensions: &[String]) -> bool {
        let extensions_owned: Vec<CString> = extensions
            .iter()
            .map(|value| CString::new(value.as_str()).unwrap_or_default())
            .collect();
        let mut extensions_ptrs: Vec<*mut std::os::raw::c_char> =
            extensions_owned.iter().map(|value| value.as_ptr() as *mut _).collect();
        let extensions_native = cnativeapi::native_string_list_t {
            items: extensions_ptrs.as_mut_ptr(),
            count: extensions_ptrs.len() as std::os::raw::c_long,
        };
        unsafe {
            cnativeapi::native_file_dialog_set_file_types(self.handle, extensions_native)
        }
    }

    pub fn set_suggested_file_name(&self, name: &str) -> bool {
        let name_native = CString::new(name).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_file_dialog_set_suggested_file_name(self.handle, name_native.as_ptr())
        }
    }

    pub fn set_prompt(&self, prompt: &str) -> bool {
        let prompt_native = CString::new(prompt).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_file_dialog_set_prompt(self.handle, prompt_native.as_ptr())
        }
    }

    pub fn prompt(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_file_dialog_get_prompt(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_message(&self, message: &str) -> bool {
        let message_native = CString::new(message).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_file_dialog_set_message(self.handle, message_native.as_ptr())
        }
    }

    pub fn message(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_file_dialog_get_message(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_can_create_directories(&self, can_create_directories: bool) -> bool {
        unsafe {
            cnativeapi::native_file_dialog_set_can_create_directories(self.handle, can_create_directories)
        }
    }

    pub fn can_create_directories(&self) -> bool {
        unsafe {
            cnativeapi::native_file_dialog_get_can_create_directories(self.handle)
        }
    }

    pub fn modality(&self) -> DialogModality {
        unsafe {
            DialogModality::from_raw(cnativeapi::native_file_dialog_get_modality(self.handle))
        }
    }

    pub fn set_modality(&self, modality: DialogModality) {
        unsafe {
            cnativeapi::native_file_dialog_set_modality(self.handle, modality.to_raw());
        }
    }

    pub fn open(&self) -> bool {
        unsafe {
            cnativeapi::native_file_dialog_open(self.handle)
        }
    }

    pub fn open_async(&self, callback: impl Fn(bool) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: bool, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0)));
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool) + Send + Sync>));
                }));
            }
        }
        let callback_user_data = into_user_data(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_file_dialog_open_async(self.handle, Some(trampoline), callback_user_data, Some(release));
        }
    }

    pub fn close(&self) -> bool {
        unsafe {
            cnativeapi::native_file_dialog_close(self.handle)
        }
    }

    pub fn result(&self) -> FileDialogResult {
        unsafe {
            FileDialogResult::from_raw(cnativeapi::native_file_dialog_get_result(self.handle))
        }
    }

    pub fn paths(&self) -> Vec<String> {
        unsafe {
            let mut list = cnativeapi::native_file_dialog_get_paths(self.handle);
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

    pub fn selected_file_count(&self) -> std::os::raw::c_ulong {
        unsafe {
            cnativeapi::native_file_dialog_get_selected_file_count(self.handle)
        }
    }

    pub fn get_selected_file_name(&self, index: std::os::raw::c_ulong) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_file_dialog_get_selected_file_name(self.handle, index);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn get_selected_file_mime_type(&self, index: std::os::raw::c_ulong) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_file_dialog_get_selected_file_mime_type(self.handle, index);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn get_selected_file_data_base64(&self, index: std::os::raw::c_ulong) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_file_dialog_get_selected_file_data_base64(self.handle, index);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn clear_selected_files(&self) {
        unsafe {
            cnativeapi::native_file_dialog_clear_selected_files(self.handle);
        }
    }

    pub fn last_error(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_file_dialog_get_last_error(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

}

impl Drop for FileDialog {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_file_dialog_free(self.handle) };
        }
    }
}

/// A `FileDialog` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct FileDialogRef(cnativeapi::native_file_dialog_t);

impl FileDialogRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_file_dialog_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_file_dialog_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `FileDialog` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&FileDialog) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(FileDialog { handle: self.0 });
        f(&borrowed)
    }
}

