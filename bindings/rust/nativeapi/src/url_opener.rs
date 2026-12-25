// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

define_enum!(UrlOpenErrorCode, cnativeapi::native_url_open_error_code_t, None, None => NATIVE_URL_OPEN_ERROR_CODE_NONE = 0, InvalidUrlEmpty => NATIVE_URL_OPEN_ERROR_CODE_INVALID_URL_EMPTY = 1, InvalidUrlMissingScheme => NATIVE_URL_OPEN_ERROR_CODE_INVALID_URL_MISSING_SCHEME = 2, InvalidUrlUnsupportedScheme => NATIVE_URL_OPEN_ERROR_CODE_INVALID_URL_UNSUPPORTED_SCHEME = 3, UnsupportedPlatform => NATIVE_URL_OPEN_ERROR_CODE_UNSUPPORTED_PLATFORM = 4, InvocationFailed => NATIVE_URL_OPEN_ERROR_CODE_INVOCATION_FAILED = 5);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct UrlOpenResult {
    pub success: bool,
    pub error_code: UrlOpenErrorCode,
    pub error_message: Option<String>,
}

impl UrlOpenResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_url_open_result_t) -> Self {
        Self {
            success: raw.success,
            error_code: UrlOpenErrorCode::from_raw(raw.error_code),
            error_message: if raw.error_message.is_null() { None } else { Some(CStr::from_ptr(raw.error_message).to_string_lossy().into_owned()) },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfUrlOpenResult {
        let mut raw = cnativeapi::native_url_open_result_t::default();
        raw.success = self.success;
        raw.error_code = self.error_code.to_raw();
        let error_message_owned = self.error_message.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.error_message = error_message_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        RawOfUrlOpenResult { raw, _owned: (error_message_owned, ()) }
    }
}

/// `UrlOpenResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfUrlOpenResult {
    pub(crate) raw: cnativeapi::native_url_open_result_t,
    _owned: (Option<CString>, ()),
}

pub struct UrlOpener;

impl UrlOpener {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_url_opener_is_supported()
        }
    }

    pub fn can_open(url: &str) -> bool {
        let url_native = CString::new(url).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_url_opener_can_open(url_native.as_ptr())
        }
    }

    pub fn open(url: &str) -> UrlOpenResult {
        let url_native = CString::new(url).expect("string argument contains interior nul byte");
        unsafe {
            let mut raw = cnativeapi::native_url_opener_open(url_native.as_ptr());
            let result = UrlOpenResult::from_raw(&raw);
            cnativeapi::native_url_open_result_free(&mut raw);
            result
        }
    }

    pub fn open_async(url: &str, callback: impl Fn(UrlOpenResult) + Send + Sync + 'static) {
        let url_native = CString::new(url).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(arg0: *const cnativeapi::native_url_open_result_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg0.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(UrlOpenResult) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(UrlOpenResult::from_raw(&(*arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(UrlOpenResult) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_url_opener_open_async(url_native.as_ptr(), Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(UrlOpenResult) + Send + Sync>>));
        }
    }

}

