// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::geometry::Size;
use crate::image::Image;

define_enum!(MediaType, cnativeapi::native_media_type_t, Unknown, Unknown => NATIVE_MEDIA_TYPE_UNKNOWN = 0, Image => NATIVE_MEDIA_TYPE_IMAGE = 1, Video => NATIVE_MEDIA_TYPE_VIDEO = 2, LivePhoto => NATIVE_MEDIA_TYPE_LIVE_PHOTO = 3);

define_enum!(MediaFilter, cnativeapi::native_media_filter_t, Images, Images => NATIVE_MEDIA_FILTER_IMAGES = 0, Videos => NATIVE_MEDIA_FILTER_VIDEOS = 1, ImagesAndVideos => NATIVE_MEDIA_FILTER_IMAGES_AND_VIDEOS = 2);

define_enum!(CameraDevice, cnativeapi::native_camera_device_t, Rear, Rear => NATIVE_CAMERA_DEVICE_REAR = 0, Front => NATIVE_CAMERA_DEVICE_FRONT = 1);

define_enum!(MediaPickStatus, cnativeapi::native_media_pick_status_t, Ok, Ok => NATIVE_MEDIA_PICK_STATUS_OK = 0, Cancelled => NATIVE_MEDIA_PICK_STATUS_CANCELLED = 1, PermissionDenied => NATIVE_MEDIA_PICK_STATUS_PERMISSION_DENIED = 2, Failed => NATIVE_MEDIA_PICK_STATUS_FAILED = 3, Unsupported => NATIVE_MEDIA_PICK_STATUS_UNSUPPORTED = 4);

#[derive(Debug, Clone, PartialEq)]
pub struct MediaPickOptions {
    pub filter: MediaFilter,
    pub max_selection: i32,
    pub include_live_photo: bool,
    pub max_dimension_px: i32,
    pub image_quality: f64,
}

impl MediaPickOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_media_pick_options_t) -> Self {
        Self {
            filter: MediaFilter::from_raw(raw.filter),
            max_selection: raw.max_selection,
            include_live_photo: raw.include_live_photo,
            max_dimension_px: raw.max_dimension_px,
            image_quality: raw.image_quality,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfMediaPickOptions {
        let mut raw = cnativeapi::native_media_pick_options_t::default();
        raw.filter = self.filter.to_raw();
        raw.max_selection = self.max_selection;
        raw.include_live_photo = self.include_live_photo;
        raw.max_dimension_px = self.max_dimension_px;
        raw.image_quality = self.image_quality;
        RawOfMediaPickOptions { raw, _owned: () }
    }
}

/// `MediaPickOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfMediaPickOptions {
    pub(crate) raw: cnativeapi::native_media_pick_options_t,
    _owned: (),
}

#[derive(Debug, Clone, PartialEq)]
pub struct CameraCaptureOptions {
    pub capture_type: MediaType,
    pub preferred_camera: CameraDevice,
    pub max_video_duration_seconds: f64,
    pub image_quality: f64,
}

impl CameraCaptureOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_camera_capture_options_t) -> Self {
        Self {
            capture_type: MediaType::from_raw(raw.capture_type),
            preferred_camera: CameraDevice::from_raw(raw.preferred_camera),
            max_video_duration_seconds: raw.max_video_duration_seconds,
            image_quality: raw.image_quality,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfCameraCaptureOptions {
        let mut raw = cnativeapi::native_camera_capture_options_t::default();
        raw.capture_type = self.capture_type.to_raw();
        raw.preferred_camera = self.preferred_camera.to_raw();
        raw.max_video_duration_seconds = self.max_video_duration_seconds;
        raw.image_quality = self.image_quality;
        RawOfCameraCaptureOptions { raw, _owned: () }
    }
}

/// `CameraCaptureOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfCameraCaptureOptions {
    pub(crate) raw: cnativeapi::native_camera_capture_options_t,
    _owned: (),
}

#[derive(Debug)]
pub struct CameraCaptureResult {
    pub status: MediaPickStatus,
    pub asset: Option<MediaAsset>,
    pub error_message: Option<String>,
}

impl CameraCaptureResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_camera_capture_result_t) -> Self {
        Self {
            status: MediaPickStatus::from_raw(raw.status),
            asset: MediaAsset::from_raw(cnativeapi::native_handle_retain(raw.asset)),
            error_message: if raw.error_message.is_null() { None } else { Some(CStr::from_ptr(raw.error_message).to_string_lossy().into_owned()) },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfCameraCaptureResult {
        let mut raw = cnativeapi::native_camera_capture_result_t::default();
        raw.status = self.status.to_raw();
        raw.asset = self.asset.as_ref().map_or(0, |v| v.as_raw());
        let error_message_owned = self.error_message.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.error_message = error_message_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        RawOfCameraCaptureResult { raw, _owned: (error_message_owned, ()) }
    }
}

/// `CameraCaptureResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfCameraCaptureResult {
    pub(crate) raw: cnativeapi::native_camera_capture_result_t,
    _owned: (Option<CString>, ()),
}

define_handle!(MediaAsset, MediaAssetRef, cnativeapi::native_media_asset_t, native_media_asset_free);

impl MediaAsset {
    pub fn media_type(&self) -> MediaType {
        unsafe {
            MediaType::from_raw(cnativeapi::native_media_asset_get_media_type(self.handle))
        }
    }

    pub fn source_uri(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_media_asset_get_source_uri(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn local_path(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_media_asset_get_local_path(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn file_name(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_media_asset_get_file_name(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn mime_type(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_media_asset_get_mime_type(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn byte_size(&self) -> i64 {
        unsafe {
            cnativeapi::native_media_asset_get_byte_size(self.handle)
        }
    }

    pub fn pixel_size(&self) -> Size {
        unsafe {
            let raw = cnativeapi::native_media_asset_get_pixel_size(self.handle);
            Size::from_raw(&raw)
        }
    }

    pub fn duration(&self) -> f64 {
        unsafe {
            cnativeapi::native_media_asset_get_duration(self.handle)
        }
    }

    pub fn paired_video_local_path(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_media_asset_get_paired_video_local_path(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn load_thumbnail(&self, max_dimension_px: i32, callback: impl Fn(bool, Option<Image>) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: bool, arg1: u64, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Option<Image>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0, Image::from_raw(cnativeapi::native_handle_retain(arg1))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool, Option<Image>) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_media_asset_load_thumbnail(self.handle, max_dimension_px, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool, Option<Image>) + Send + Sync>>));
        }
    }

    pub fn release_local_copy(&self) -> bool {
        unsafe {
            cnativeapi::native_media_asset_release_local_copy(self.handle)
        }
    }

}

define_handle!(MediaPickSession, MediaPickSessionRef, cnativeapi::native_media_pick_session_t, native_media_pick_session_free);

impl MediaPickSession {
    pub fn status(&self) -> MediaPickStatus {
        unsafe {
            MediaPickStatus::from_raw(cnativeapi::native_media_pick_session_get_status(self.handle))
        }
    }

    pub fn error_message(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_media_pick_session_get_error_message(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn assets(&self) -> Vec<MediaAsset> {
        unsafe {
            let mut list = cnativeapi::native_media_pick_session_get_assets(self.handle);
            let mut items = Vec::new();
            if !list.media_assets.is_null() {
                for index in 0..list.count as isize {
                    if let Some(item) = MediaAsset::from_raw(*list.media_assets.offset(index)) {
                        items.push(item);
                    }
                }
            }
            // Handles are now owned by `items`; drop just the array.
            cnativeapi::native_media_asset_list_release(&mut list);
            items
        }
    }

}

pub struct MediaPicker;

impl MediaPicker {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_media_picker_is_supported()
        }
    }

    pub fn is_camera_supported() -> bool {
        unsafe {
            cnativeapi::native_media_picker_is_camera_supported()
        }
    }

    pub fn pick_media(options: &MediaPickOptions, callback: impl Fn(Option<MediaPickSession>) + Send + Sync + 'static) {
        let options_raw = options.to_raw();
        unsafe extern "C" fn trampoline(arg0: u64, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(Option<MediaPickSession>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(MediaPickSession::from_raw(cnativeapi::native_handle_retain(arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(Option<MediaPickSession>) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_media_picker_pick_media(options_raw.raw, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(Option<MediaPickSession>) + Send + Sync>>));
        }
    }

    pub fn capture_from_camera(options: &CameraCaptureOptions, callback: impl Fn(CameraCaptureResult) + Send + Sync + 'static) {
        let options_raw = options.to_raw();
        unsafe extern "C" fn trampoline(arg0: *const cnativeapi::native_camera_capture_result_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg0.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(CameraCaptureResult) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(CameraCaptureResult::from_raw(&(*arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(CameraCaptureResult) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_media_picker_capture_from_camera(options_raw.raw, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(CameraCaptureResult) + Send + Sync>>));
        }
    }

}

