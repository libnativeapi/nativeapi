// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::dialog::DialogModality;
use crate::window::Window;

define_enum!(MessageDialogResult, cnativeapi::native_message_dialog_result_t, None, None => NATIVE_MESSAGE_DIALOG_RESULT_NONE = 0, Primary => NATIVE_MESSAGE_DIALOG_RESULT_PRIMARY = 1, Secondary => NATIVE_MESSAGE_DIALOG_RESULT_SECONDARY = 2, Close => NATIVE_MESSAGE_DIALOG_RESULT_CLOSE = 3);

define_handle!(MessageDialog, MessageDialogRef, cnativeapi::native_message_dialog_t, native_message_dialog_free);

impl MessageDialog {
    /// Creates a new `MessageDialog`; returns `None` if the native side failed.
    pub fn new(title: &str, message: &str) -> Option<Self> {
        let title_native = CString::new(title).expect("string argument contains interior nul byte");
        let message_native = CString::new(message).expect("string argument contains interior nul byte");
        unsafe {
            Self::from_raw(cnativeapi::native_message_dialog_create(title_native.as_ptr(), message_native.as_ptr()))
        }
    }

    pub fn is_extended_supported() -> bool {
        unsafe {
            cnativeapi::native_message_dialog_is_extended_supported()
        }
    }

    pub fn set_buttons(&self, primary: &str, secondary: &str, close: &str) -> bool {
        let primary_native = CString::new(primary).expect("string argument contains interior nul byte");
        let secondary_native = CString::new(secondary).expect("string argument contains interior nul byte");
        let close_native = CString::new(close).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_message_dialog_set_buttons(self.handle, primary_native.as_ptr(), secondary_native.as_ptr(), close_native.as_ptr())
        }
    }

    pub fn set_default_button(&self, button: MessageDialogResult) -> bool {
        unsafe {
            cnativeapi::native_message_dialog_set_default_button(self.handle, button.to_raw())
        }
    }

    pub fn set_parent_window(&self, window: Option<&Window>) -> bool {
        unsafe {
            cnativeapi::native_message_dialog_set_parent_window(self.handle, window.map_or(0, |value| value.as_raw()))
        }
    }

    pub fn result(&self) -> MessageDialogResult {
        unsafe {
            MessageDialogResult::from_raw(cnativeapi::native_message_dialog_get_result(self.handle))
        }
    }

    pub fn is_open(&self) -> bool {
        unsafe {
            cnativeapi::native_message_dialog_is_open(self.handle)
        }
    }

    pub fn set_input_enabled(&self, enabled: bool) -> bool {
        unsafe {
            cnativeapi::native_message_dialog_set_input_enabled(self.handle, enabled)
        }
    }

    pub fn set_input_text(&self, text: &str) -> bool {
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_message_dialog_set_input_text(self.handle, text_native.as_ptr())
        }
    }

    pub fn input_text(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_message_dialog_get_input_text(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_checkbox(&self, label: &str, checked: bool) -> bool {
        let label_native = CString::new(label).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_message_dialog_set_checkbox(self.handle, label_native.as_ptr(), checked)
        }
    }

    pub fn is_checkbox_checked(&self) -> bool {
        unsafe {
            cnativeapi::native_message_dialog_is_checkbox_checked(self.handle)
        }
    }

    pub fn set_progress(&self, value: f64) -> bool {
        unsafe {
            cnativeapi::native_message_dialog_set_progress(self.handle, value)
        }
    }

    pub fn set_title(&self, title: &str) {
        let title_native = CString::new(title).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_message_dialog_set_title(self.handle, title_native.as_ptr());
        }
    }

    pub fn title(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_message_dialog_get_title(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_message(&self, message: &str) {
        let message_native = CString::new(message).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_message_dialog_set_message(self.handle, message_native.as_ptr());
        }
    }

    pub fn message(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_message_dialog_get_message(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn modality(&self) -> DialogModality {
        unsafe {
            DialogModality::from_raw(cnativeapi::native_message_dialog_get_modality(self.handle))
        }
    }

    pub fn set_modality(&self, modality: DialogModality) {
        unsafe {
            cnativeapi::native_message_dialog_set_modality(self.handle, modality.to_raw());
        }
    }

    pub fn open(&self) -> bool {
        unsafe {
            cnativeapi::native_message_dialog_open(self.handle)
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
            cnativeapi::native_message_dialog_open_async(self.handle, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>));
        }
    }

    pub fn close(&self) -> bool {
        unsafe {
            cnativeapi::native_message_dialog_close(self.handle)
        }
    }

}

