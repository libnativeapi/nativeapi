// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

pub type HttpClientId = u32;

define_enum!(HttpMethod, cnativeapi::native_http_method_t, Get, Get => NATIVE_HTTP_METHOD_GET = 0, Head => NATIVE_HTTP_METHOD_HEAD = 1);

define_enum!(HttpErrorCode, cnativeapi::native_http_error_code_t, None, None => NATIVE_HTTP_ERROR_CODE_NONE = 0, Cancelled => NATIVE_HTTP_ERROR_CODE_CANCELLED = 1, Timeout => NATIVE_HTTP_ERROR_CODE_TIMEOUT = 2, ConnectionFailed => NATIVE_HTTP_ERROR_CODE_CONNECTION_FAILED = 3, InvalidUrl => NATIVE_HTTP_ERROR_CODE_INVALID_URL = 4, ResponseTooLarge => NATIVE_HTTP_ERROR_CODE_RESPONSE_TOO_LARGE = 5, IoError => NATIVE_HTTP_ERROR_CODE_IO_ERROR = 6, Unsupported => NATIVE_HTTP_ERROR_CODE_UNSUPPORTED = 7);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct HttpRequestOptions {
    pub method: HttpMethod,
    pub headers: std::collections::HashMap<String, String>,
    pub range_start: i64,
    pub range_end: i64,
    pub timeout_ms: i64,
    pub max_response_bytes: i64,
}

impl HttpRequestOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_http_request_options_t) -> Self {
        Self {
            method: HttpMethod::from_raw(raw.method),
            headers: crate::support::read_string_map(&raw.headers),
            range_start: raw.range_start,
            range_end: raw.range_end,
            timeout_ms: raw.timeout_ms,
            max_response_bytes: raw.max_response_bytes,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfHttpRequestOptions {
        let mut raw = cnativeapi::native_http_request_options_t::default();
        raw.method = self.method.to_raw();
        let mut headers_keys_owned: Vec<CString> = Vec::with_capacity(self.headers.len());
        let mut headers_values_owned: Vec<CString> = Vec::with_capacity(self.headers.len());
        for (key, value) in &self.headers {
            headers_keys_owned.push(CString::new(key.as_str()).expect("interior NUL"));
            headers_values_owned.push(CString::new(value.as_str()).expect("interior NUL"));
        }
        let mut headers_keys: Vec<*mut std::os::raw::c_char> = headers_keys_owned.iter().map(|v| v.as_ptr() as *mut _).collect();
        let mut headers_values: Vec<*mut std::os::raw::c_char> = headers_values_owned.iter().map(|v| v.as_ptr() as *mut _).collect();
        raw.headers = cnativeapi::native_string_map_t { keys: if headers_keys.is_empty() { std::ptr::null_mut() } else { headers_keys.as_mut_ptr() }, values: if headers_values.is_empty() { std::ptr::null_mut() } else { headers_values.as_mut_ptr() }, count: headers_keys.len() as std::os::raw::c_long };
        raw.range_start = self.range_start;
        raw.range_end = self.range_end;
        raw.timeout_ms = self.timeout_ms;
        raw.max_response_bytes = self.max_response_bytes;
        RawOfHttpRequestOptions { raw, _owned: (headers_keys_owned, headers_values_owned, headers_keys, headers_values) }
    }
}

/// `HttpRequestOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfHttpRequestOptions {
    pub(crate) raw: cnativeapi::native_http_request_options_t,
    _owned: (Vec<CString>, Vec<CString>, Vec<*mut std::os::raw::c_char>, Vec<*mut std::os::raw::c_char>),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct HttpResponse {
    pub status_code: i64,
    pub headers: std::collections::HashMap<String, String>,
    pub body: Vec<u8>,
    pub content_length: i64,
    pub bytes_received: i64,
    pub error: HttpErrorCode,
    pub error_message: Option<String>,
}

impl HttpResponse {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_http_response_t) -> Self {
        Self {
            status_code: raw.status_code,
            headers: crate::support::read_string_map(&raw.headers),
            body: crate::support::read_bytes(raw.body),
            content_length: raw.content_length,
            bytes_received: raw.bytes_received,
            error: HttpErrorCode::from_raw(raw.error),
            error_message: if raw.error_message.is_null() { None } else { Some(CStr::from_ptr(raw.error_message).to_string_lossy().into_owned()) },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfHttpResponse {
        let mut raw = cnativeapi::native_http_response_t::default();
        raw.status_code = self.status_code;
        let mut headers_keys_owned: Vec<CString> = Vec::with_capacity(self.headers.len());
        let mut headers_values_owned: Vec<CString> = Vec::with_capacity(self.headers.len());
        for (key, value) in &self.headers {
            headers_keys_owned.push(CString::new(key.as_str()).expect("interior NUL"));
            headers_values_owned.push(CString::new(value.as_str()).expect("interior NUL"));
        }
        let mut headers_keys: Vec<*mut std::os::raw::c_char> = headers_keys_owned.iter().map(|v| v.as_ptr() as *mut _).collect();
        let mut headers_values: Vec<*mut std::os::raw::c_char> = headers_values_owned.iter().map(|v| v.as_ptr() as *mut _).collect();
        raw.headers = cnativeapi::native_string_map_t { keys: if headers_keys.is_empty() { std::ptr::null_mut() } else { headers_keys.as_mut_ptr() }, values: if headers_values.is_empty() { std::ptr::null_mut() } else { headers_values.as_mut_ptr() }, count: headers_keys.len() as std::os::raw::c_long };
        let mut body_owned = self.body.clone();
        raw.body = cnativeapi::native_bytes_t { data: if body_owned.is_empty() { std::ptr::null_mut() } else { body_owned.as_mut_ptr() }, length: body_owned.len() };
        raw.content_length = self.content_length;
        raw.bytes_received = self.bytes_received;
        raw.error = self.error.to_raw();
        let error_message_owned = self.error_message.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.error_message = error_message_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        RawOfHttpResponse { raw, _owned: (headers_keys_owned, headers_values_owned, headers_keys, headers_values, body_owned, error_message_owned) }
    }
}

/// `HttpResponse` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfHttpResponse {
    pub(crate) raw: cnativeapi::native_http_response_t,
    _owned: (Vec<CString>, Vec<CString>, Vec<*mut std::os::raw::c_char>, Vec<*mut std::os::raw::c_char>, Vec<u8>, Option<CString>),
}

/// One `HttpClientEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum HttpClientEvent {
    Progress { client_id: HttpClientId, bytes_received: i64, content_length: i64 },
    Response { client_id: HttpClientId, status_code: i64, headers: std::collections::HashMap<String, String>, body: Vec<u8>, content_length: i64, bytes_received: i64, error: HttpErrorCode, error_message: Option<String>, response: HttpResponse },
}

impl HttpClientEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_http_client_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_HTTP_CLIENT_EVENT_TYPE_PROGRESS => Self::Progress { client_id: raw.client_id, bytes_received: raw.data.progress.bytes_received, content_length: raw.data.progress.content_length },
            cnativeapi::NATIVE_HTTP_CLIENT_EVENT_TYPE_RESPONSE => Self::Response { client_id: raw.client_id, status_code: raw.data.response.status_code, headers: crate::support::read_string_map(&raw.data.response.headers), body: crate::support::read_bytes(raw.data.response.body), content_length: raw.data.response.content_length, bytes_received: raw.data.response.bytes_received, error: HttpErrorCode::from_raw(raw.data.response.error), error_message: if raw.data.response.error_message.is_null() { None } else { Some(CStr::from_ptr(raw.data.response.error_message).to_string_lossy().into_owned()) }, response: HttpResponse::from_raw(&raw.data.response.response) },
            _ => return None,
        })
    }
}

define_handle!(HttpClient, HttpClientRef, cnativeapi::native_http_client_t, native_http_client_free);

impl HttpClient {
    /// Creates a new `HttpClient`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_http_client_create())
        }
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_http_client_is_supported()
        }
    }

    pub fn id(&self) -> HttpClientId {
        unsafe {
            cnativeapi::native_http_client_get_id(self.handle)
        }
    }

    pub fn start(&self, url: &str, options: &HttpRequestOptions) -> bool {
        let url_native = CString::new(url).expect("string argument contains interior nul byte");
        let options_raw = options.to_raw();
        unsafe {
            cnativeapi::native_http_client_start(self.handle, url_native.as_ptr(), options_raw.raw)
        }
    }

    pub fn cancel(&self) {
        unsafe {
            cnativeapi::native_http_client_cancel(self.handle);
        }
    }

    pub fn is_active(&self) -> bool {
        unsafe {
            cnativeapi::native_http_client_is_active(self.handle)
        }
    }

    pub fn url(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_http_client_get_url(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    /// Registers `callback` for every `HttpClientEvent` this `HttpClient` emits.
    pub fn add_listener(&self, callback: impl Fn(&HttpClientEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_http_client_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&HttpClientEvent) + Send + Sync>); if let Some(ev) = HttpClientEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&HttpClientEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_http_client_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&HttpClientEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_http_client_remove_listener(self.handle, listener_id) } }

}

