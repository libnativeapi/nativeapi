// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::image::Image;

define_enum!(MediaSaveStatus, cnativeapi::native_media_save_status_t, Ok, Ok => NATIVE_MEDIA_SAVE_STATUS_OK = 0, Cancelled => NATIVE_MEDIA_SAVE_STATUS_CANCELLED = 1, PermissionDenied => NATIVE_MEDIA_SAVE_STATUS_PERMISSION_DENIED = 2, IoError => NATIVE_MEDIA_SAVE_STATUS_IO_ERROR = 3, Unsupported => NATIVE_MEDIA_SAVE_STATUS_UNSUPPORTED = 4);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct MediaSaveResult {
    pub status: MediaSaveStatus,
    pub asset_uri: Option<String>,
    pub error_message: Option<String>,
}

impl MediaSaveResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_media_save_result_t) -> Self {
        Self {
            status: MediaSaveStatus::from_raw(raw.status),
            asset_uri: if raw.asset_uri.is_null() { None } else { Some(CStr::from_ptr(raw.asset_uri).to_string_lossy().into_owned()) },
            error_message: if raw.error_message.is_null() { None } else { Some(CStr::from_ptr(raw.error_message).to_string_lossy().into_owned()) },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfMediaSaveResult {
        let mut raw = cnativeapi::native_media_save_result_t::default();
        raw.status = self.status.to_raw();
        let asset_uri_owned = self.asset_uri.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.asset_uri = asset_uri_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let error_message_owned = self.error_message.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.error_message = error_message_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        RawOfMediaSaveResult { raw, _owned: (asset_uri_owned, error_message_owned) }
    }
}

/// `MediaSaveResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfMediaSaveResult {
    pub(crate) raw: cnativeapi::native_media_save_result_t,
    _owned: (Option<CString>, Option<CString>),
}

pub struct MediaLibrary;

impl MediaLibrary {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_media_library_is_supported()
        }
    }

    pub fn save_image(image: Option<&Image>, album_name: &str, callback: impl Fn(MediaSaveResult) + Send + Sync + 'static) {
        let album_name_native = CString::new(album_name).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(arg0: *const cnativeapi::native_media_save_result_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg0.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(MediaSaveResult) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(MediaSaveResult::from_raw(&(*arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(MediaSaveResult) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_media_library_save_image(image.map_or(0, |value| value.as_raw()), album_name_native.as_ptr(), Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(MediaSaveResult) + Send + Sync>>));
        }
    }

    pub fn save_image_file(file_path: &str, album_name: &str, callback: impl Fn(MediaSaveResult) + Send + Sync + 'static) {
        let file_path_native = CString::new(file_path).expect("string argument contains interior nul byte");
        let album_name_native = CString::new(album_name).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(arg0: *const cnativeapi::native_media_save_result_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg0.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(MediaSaveResult) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(MediaSaveResult::from_raw(&(*arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(MediaSaveResult) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_media_library_save_image_file(file_path_native.as_ptr(), album_name_native.as_ptr(), Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(MediaSaveResult) + Send + Sync>>));
        }
    }

    pub fn save_video_file(file_path: &str, album_name: &str, callback: impl Fn(MediaSaveResult) + Send + Sync + 'static) {
        let file_path_native = CString::new(file_path).expect("string argument contains interior nul byte");
        let album_name_native = CString::new(album_name).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(arg0: *const cnativeapi::native_media_save_result_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg0.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(MediaSaveResult) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(MediaSaveResult::from_raw(&(*arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(MediaSaveResult) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_media_library_save_video_file(file_path_native.as_ptr(), album_name_native.as_ptr(), Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(MediaSaveResult) + Send + Sync>>));
        }
    }

}

