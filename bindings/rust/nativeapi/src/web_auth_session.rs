// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::window::Window;

define_enum!(WebAuthStatus, cnativeapi::native_web_auth_status_t, Completed, Completed => NATIVE_WEB_AUTH_STATUS_COMPLETED = 0, UserCanceled => NATIVE_WEB_AUTH_STATUS_USER_CANCELED = 1, InvalidUrl => NATIVE_WEB_AUTH_STATUS_INVALID_URL = 2, PresentationContextMissing => NATIVE_WEB_AUTH_STATUS_PRESENTATION_CONTEXT_MISSING = 3, SessionAlreadyActive => NATIVE_WEB_AUTH_STATUS_SESSION_ALREADY_ACTIVE = 4, BrowserUnavailable => NATIVE_WEB_AUTH_STATUS_BROWSER_UNAVAILABLE = 5, Failed => NATIVE_WEB_AUTH_STATUS_FAILED = 6);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct WebAuthResult {
    pub status: WebAuthStatus,
    pub callback_url: Option<String>,
    pub error_message: Option<String>,
}

impl WebAuthResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_web_auth_result_t) -> Self {
        Self {
            status: WebAuthStatus::from_raw(raw.status),
            callback_url: if raw.callback_url.is_null() { None } else { Some(CStr::from_ptr(raw.callback_url).to_string_lossy().into_owned()) },
            error_message: if raw.error_message.is_null() { None } else { Some(CStr::from_ptr(raw.error_message).to_string_lossy().into_owned()) },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfWebAuthResult {
        let mut raw = cnativeapi::native_web_auth_result_t::default();
        raw.status = self.status.to_raw();
        let callback_url_owned = self.callback_url.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.callback_url = callback_url_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let error_message_owned = self.error_message.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.error_message = error_message_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        RawOfWebAuthResult { raw, _owned: (callback_url_owned, error_message_owned) }
    }
}

/// `WebAuthResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfWebAuthResult {
    pub(crate) raw: cnativeapi::native_web_auth_result_t,
    _owned: (Option<CString>, Option<CString>),
}

define_handle!(WebAuthSession, WebAuthSessionRef, cnativeapi::native_web_auth_session_t, native_web_auth_session_free);

impl WebAuthSession {
    /// Creates a new `WebAuthSession`; returns `None` if the native side failed.
    pub fn new(auth_url: &str, callback_scheme: &str) -> Option<Self> {
        let auth_url_native = CString::new(auth_url).expect("string argument contains interior nul byte");
        let callback_scheme_native = CString::new(callback_scheme).expect("string argument contains interior nul byte");
        unsafe {
            Self::from_raw(cnativeapi::native_web_auth_session_create(auth_url_native.as_ptr(), callback_scheme_native.as_ptr()))
        }
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_web_auth_session_is_supported()
        }
    }

    pub fn is_ephemeral_supported() -> bool {
        unsafe {
            cnativeapi::native_web_auth_session_is_ephemeral_supported()
        }
    }

    pub fn auth_url(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_web_auth_session_get_auth_url(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn callback_scheme(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_web_auth_session_get_callback_scheme(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_callback_https_target(&self, host: &str, path: &str) {
        let host_native = CString::new(host).expect("string argument contains interior nul byte");
        let path_native = CString::new(path).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_web_auth_session_set_callback_https_target(self.handle, host_native.as_ptr(), path_native.as_ptr());
        }
    }

    pub fn callback_https_host(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_web_auth_session_get_callback_https_host(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn callback_https_path(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_web_auth_session_get_callback_https_path(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_prefers_ephemeral(&self, is_ephemeral: bool) {
        unsafe {
            cnativeapi::native_web_auth_session_set_prefers_ephemeral(self.handle, is_ephemeral);
        }
    }

    pub fn is_prefers_ephemeral(&self) -> bool {
        unsafe {
            cnativeapi::native_web_auth_session_is_prefers_ephemeral(self.handle)
        }
    }

    pub fn set_parent_window(&self, window: Option<&Window>) {
        unsafe {
            cnativeapi::native_web_auth_session_set_parent_window(self.handle, window.map_or(0, |value| value.as_raw()));
        }
    }

    pub fn parent_window(&self) -> Option<Window> {
        unsafe {
            Window::from_raw(cnativeapi::native_web_auth_session_get_parent_window(self.handle))
        }
    }

    pub fn is_active(&self) -> bool {
        unsafe {
            cnativeapi::native_web_auth_session_is_active(self.handle)
        }
    }

    pub fn start(&self, callback: impl Fn(WebAuthResult) + Send + Sync + 'static) -> bool {
        unsafe extern "C" fn trampoline(arg0: *const cnativeapi::native_web_auth_result_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg0.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(WebAuthResult) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(WebAuthResult::from_raw(&(*arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(WebAuthResult) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_web_auth_session_start(self.handle, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(WebAuthResult) + Send + Sync>>))
        }
    }

    pub fn cancel(&self) {
        unsafe {
            cnativeapi::native_web_auth_session_cancel(self.handle);
        }
    }

}

