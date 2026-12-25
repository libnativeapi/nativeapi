// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::dialog::DialogModality;
use crate::window::Window;

define_enum!(FileDialogMode, cnativeapi::native_file_dialog_mode_t, OpenFile, OpenFile => NATIVE_FILE_DIALOG_MODE_OPEN_FILE = 0, OpenFiles => NATIVE_FILE_DIALOG_MODE_OPEN_FILES = 1, SaveFile => NATIVE_FILE_DIALOG_MODE_SAVE_FILE = 2, SelectFolder => NATIVE_FILE_DIALOG_MODE_SELECT_FOLDER = 3, SelectFolders => NATIVE_FILE_DIALOG_MODE_SELECT_FOLDERS = 4);

define_enum!(FileDialogResult, cnativeapi::native_file_dialog_result_t, None, None => NATIVE_FILE_DIALOG_RESULT_NONE = 0, Accepted => NATIVE_FILE_DIALOG_RESULT_ACCEPTED = 1, Cancelled => NATIVE_FILE_DIALOG_RESULT_CANCELLED = 2, Failed => NATIVE_FILE_DIALOG_RESULT_FAILED = 3, PermissionDenied => NATIVE_FILE_DIALOG_RESULT_PERMISSION_DENIED = 4, Unsupported => NATIVE_FILE_DIALOG_RESULT_UNSUPPORTED = 5);

define_handle!(FileDialog, FileDialogRef, cnativeapi::native_file_dialog_t, native_file_dialog_free);

impl FileDialog {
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
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_file_dialog_open_async(self.handle, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>));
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

    pub fn get_selected_file_size(&self, index: std::os::raw::c_ulong) -> i64 {
        unsafe {
            cnativeapi::native_file_dialog_get_selected_file_size(self.handle, index)
        }
    }

    pub fn copy_selected_file_to_path_async(&self, index: std::os::raw::c_ulong, destination_path: &str, callback: impl Fn(bool) + Send + Sync + 'static) {
        let destination_path_native = CString::new(destination_path).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(arg0: bool, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_file_dialog_copy_selected_file_to_path_async(self.handle, index, destination_path_native.as_ptr(), Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>));
        }
    }

    pub fn write_saved_file_from_path_async(&self, source_path: &str, callback: impl Fn(bool) + Send + Sync + 'static) {
        let source_path_native = CString::new(source_path).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(arg0: bool, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_file_dialog_write_saved_file_from_path_async(self.handle, source_path_native.as_ptr(), Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>));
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

