// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::geometry::Rectangle;
use crate::image::Image;
use crate::window::Window;

define_enum!(ShareStatus, cnativeapi::native_share_status_t, None, None => NATIVE_SHARE_STATUS_NONE = 0, Completed => NATIVE_SHARE_STATUS_COMPLETED = 1, Canceled => NATIVE_SHARE_STATUS_CANCELED = 2, Failed => NATIVE_SHARE_STATUS_FAILED = 3, Unsupported => NATIVE_SHARE_STATUS_UNSUPPORTED = 4);

#[derive(Debug)]
pub struct ShareContent {
    pub text: Option<String>,
    pub url: Option<String>,
    pub title: Option<String>,
    pub image: Option<Image>,
    pub file_paths: Vec<String>,
    pub mime_type: Option<String>,
    pub parent_window: Option<Window>,
}

impl ShareContent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_share_content_t) -> Self {
        Self {
            text: if raw.text.is_null() { None } else { Some(CStr::from_ptr(raw.text).to_string_lossy().into_owned()) },
            url: if raw.url.is_null() { None } else { Some(CStr::from_ptr(raw.url).to_string_lossy().into_owned()) },
            title: if raw.title.is_null() { None } else { Some(CStr::from_ptr(raw.title).to_string_lossy().into_owned()) },
            image: Image::from_raw(cnativeapi::native_handle_retain(raw.image)),
            file_paths: if raw.file_paths.items.is_null() { Vec::new() } else { (0..raw.file_paths.count as usize).map(|index| { let ptr = *raw.file_paths.items.add(index); if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() } }).collect() },
            mime_type: if raw.mime_type.is_null() { None } else { Some(CStr::from_ptr(raw.mime_type).to_string_lossy().into_owned()) },
            parent_window: Window::from_raw(cnativeapi::native_handle_retain(raw.parent_window)),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfShareContent {
        let mut raw = cnativeapi::native_share_content_t::default();
        let text_owned = self.text.as_deref().map(|v| CString::new(v).expect("interior NUL"));
        raw.text = text_owned.as_ref().map_or(std::ptr::null_mut(), |v| v.as_ptr() as *mut _);
        let url_owned = self.url.as_deref().map(|v| CString::new(v).expect("interior NUL"));
        raw.url = url_owned.as_ref().map_or(std::ptr::null_mut(), |v| v.as_ptr() as *mut _);
        let title_owned = self.title.as_deref().map(|v| CString::new(v).expect("interior NUL"));
        raw.title = title_owned.as_ref().map_or(std::ptr::null_mut(), |v| v.as_ptr() as *mut _);
        raw.image = self.image.as_ref().map_or(0, |v| v.as_raw());
        let file_paths_owned: Vec<CString> = self.file_paths.iter().map(|v| CString::new(v.as_str()).expect("interior NUL")).collect();
        let mut file_paths_items: Vec<*mut std::os::raw::c_char> = file_paths_owned.iter().map(|v| v.as_ptr() as *mut _).collect();
        raw.file_paths = cnativeapi::native_string_list_t { items: file_paths_items.as_mut_ptr(), count: file_paths_items.len() as _ };
        let mime_type_owned = self.mime_type.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.mime_type = mime_type_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.parent_window = self.parent_window.as_ref().map_or(0, |v| v.as_raw());
        RawOfShareContent { raw, _owned: (text_owned, url_owned, title_owned, file_paths_owned, file_paths_items, mime_type_owned) }
    }
}

/// `ShareContent` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfShareContent {
    pub(crate) raw: cnativeapi::native_share_content_t,
    _owned: (Option<CString>, Option<CString>, Option<CString>, Vec<CString>, Vec<*mut std::os::raw::c_char>, Option<CString>),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ShareResult {
    pub status: ShareStatus,
    pub chosen_target: Option<String>,
    pub error_message: Option<String>,
}

impl ShareResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_share_result_t) -> Self {
        Self {
            status: ShareStatus::from_raw(raw.status),
            chosen_target: if raw.chosen_target.is_null() { None } else { Some(CStr::from_ptr(raw.chosen_target).to_string_lossy().into_owned()) },
            error_message: if raw.error_message.is_null() { None } else { Some(CStr::from_ptr(raw.error_message).to_string_lossy().into_owned()) },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfShareResult {
        let mut raw = cnativeapi::native_share_result_t::default();
        raw.status = self.status.to_raw();
        let chosen_target_owned = self.chosen_target.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.chosen_target = chosen_target_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let error_message_owned = self.error_message.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.error_message = error_message_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        RawOfShareResult { raw, _owned: (chosen_target_owned, error_message_owned) }
    }
}

/// `ShareResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfShareResult {
    pub(crate) raw: cnativeapi::native_share_result_t,
    _owned: (Option<CString>, Option<CString>),
}

pub struct ShareManager;

impl ShareManager {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_share_manager_is_supported()
        }
    }

    pub fn share(content: &ShareContent, callback: impl Fn(ShareResult) + Send + Sync + 'static) {
        let content_raw = content.to_raw();
        unsafe extern "C" fn trampoline(arg0: *const cnativeapi::native_share_result_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg0.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(ShareResult) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(ShareResult::from_raw(&(*arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(ShareResult) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_share_manager_share(content_raw.raw, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(ShareResult) + Send + Sync>>));
        }
    }

    pub fn share_anchored(content: &ShareContent, anchor_rect: &Rectangle, callback: impl Fn(ShareResult) + Send + Sync + 'static) {
        let content_raw = content.to_raw();
        let anchor_rect_raw = anchor_rect.to_raw();
        unsafe extern "C" fn trampoline(arg0: *const cnativeapi::native_share_result_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg0.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(ShareResult) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(ShareResult::from_raw(&(*arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(ShareResult) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_share_manager_share_anchored(content_raw.raw, anchor_rect_raw.raw, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(ShareResult) + Send + Sync>>));
        }
    }

}

