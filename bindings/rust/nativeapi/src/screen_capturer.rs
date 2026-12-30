// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::capture_source::{CaptureSource, CaptureSourceType};
use crate::geometry::{RawOfRectangle, RawOfSize, Rectangle, Size};
use crate::image::Image;
use crate::view::{View, ViewBackend};
use crate::window::Window;

pub type ViewCaptureRequestId = u64;

define_enum!(ViewCaptureMethod, cnativeapi::native_view_capture_method_t, Auto, Auto => NATIVE_VIEW_CAPTURE_METHOD_AUTO = 0, DirectSnapshot => NATIVE_VIEW_CAPTURE_METHOD_DIRECT_SNAPSHOT = 1, WindowCrop => NATIVE_VIEW_CAPTURE_METHOD_WINDOW_CROP = 2);

define_enum!(ViewCapturePixelFormat, cnativeapi::native_view_capture_pixel_format_t, Unknown, Unknown => NATIVE_VIEW_CAPTURE_PIXEL_FORMAT_UNKNOWN = 0, Bgra8Premultiplied => NATIVE_VIEW_CAPTURE_PIXEL_FORMAT_BGRA8_PREMULTIPLIED = 1, Bgra8Straight => NATIVE_VIEW_CAPTURE_PIXEL_FORMAT_BGRA8_STRAIGHT = 2, Rgba8Premultiplied => NATIVE_VIEW_CAPTURE_PIXEL_FORMAT_RGBA8_PREMULTIPLIED = 3, Rgba8Straight => NATIVE_VIEW_CAPTURE_PIXEL_FORMAT_RGBA8_STRAIGHT = 4);

define_enum!(ViewCaptureColorSpace, cnativeapi::native_view_capture_color_space_t, Unknown, Unknown => NATIVE_VIEW_CAPTURE_COLOR_SPACE_UNKNOWN = 0, Srgb => NATIVE_VIEW_CAPTURE_COLOR_SPACE_SRGB = 1);

define_enum!(ViewCaptureOcclusionBehavior, cnativeapi::native_view_capture_occlusion_behavior_t, Unknown, Unknown => NATIVE_VIEW_CAPTURE_OCCLUSION_BEHAVIOR_UNKNOWN = 0, Excluded => NATIVE_VIEW_CAPTURE_OCCLUSION_BEHAVIOR_EXCLUDED = 1, MayOcclude => NATIVE_VIEW_CAPTURE_OCCLUSION_BEHAVIOR_MAY_OCCLUDE = 2);

define_enum!(ViewCaptureStatus, cnativeapi::native_view_capture_status_t, None, None => NATIVE_VIEW_CAPTURE_STATUS_NONE = 0, Succeeded => NATIVE_VIEW_CAPTURE_STATUS_SUCCEEDED = 1, NotMounted => NATIVE_VIEW_CAPTURE_STATUS_NOT_MOUNTED = 2, Hidden => NATIVE_VIEW_CAPTURE_STATUS_HIDDEN = 3, EmptyRegion => NATIVE_VIEW_CAPTURE_STATUS_EMPTY_REGION = 4, InvalidRegion => NATIVE_VIEW_CAPTURE_STATUS_INVALID_REGION = 5, PermissionDenied => NATIVE_VIEW_CAPTURE_STATUS_PERMISSION_DENIED = 6, WindowDestroyed => NATIVE_VIEW_CAPTURE_STATUS_WINDOW_DESTROYED = 7, Cancelled => NATIVE_VIEW_CAPTURE_STATUS_CANCELLED = 8, Unsupported => NATIVE_VIEW_CAPTURE_STATUS_UNSUPPORTED = 9, Failed => NATIVE_VIEW_CAPTURE_STATUS_FAILED = 10);

#[derive(Debug)]
pub struct ViewCaptureOptions {
    pub method: ViewCaptureMethod,
    pub window_source: Option<CaptureSource>,
    pub clip_to_ancestors: bool,
    pub preserve_transparency: bool,
    pub include_cursor: bool,
    pub region_enabled: bool,
    pub region: Rectangle,
}

impl ViewCaptureOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_view_capture_options_t) -> Self {
        Self {
            method: ViewCaptureMethod::from_raw(raw.method),
            window_source: CaptureSource::from_raw(cnativeapi::native_handle_retain(raw.window_source)),
            clip_to_ancestors: raw.clip_to_ancestors,
            preserve_transparency: raw.preserve_transparency,
            include_cursor: raw.include_cursor,
            region_enabled: raw.region_enabled,
            region: Rectangle::from_raw(&raw.region),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfViewCaptureOptions {
        let mut raw = cnativeapi::native_view_capture_options_t::default();
        raw.method = self.method.to_raw();
        raw.window_source = self.window_source.as_ref().map_or(0, |v| v.as_raw());
        raw.clip_to_ancestors = self.clip_to_ancestors;
        raw.preserve_transparency = self.preserve_transparency;
        raw.include_cursor = self.include_cursor;
        raw.region_enabled = self.region_enabled;
        let region_nested = self.region.to_raw();
        raw.region = region_nested.raw;
        RawOfViewCaptureOptions { raw, _owned: (region_nested, ()) }
    }
}

/// `ViewCaptureOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfViewCaptureOptions {
    pub(crate) raw: cnativeapi::native_view_capture_options_t,
    _owned: (RawOfRectangle, ()),
}

#[derive(Debug)]
pub struct ViewCaptureResult {
    pub status: ViewCaptureStatus,
    pub method: ViewCaptureMethod,
    pub view_backend: ViewBackend,
    pub image: Option<Image>,
    pub pixel_size: Size,
    pub scale_factor: f64,
    pub pixel_format: ViewCapturePixelFormat,
    pub color_space: ViewCaptureColorSpace,
    pub occlusion_behavior: ViewCaptureOcclusionBehavior,
    pub logical_bounds: Rectangle,
    pub pixel_bounds: Rectangle,
    pub preserves_transparency: bool,
    pub error_message: Option<String>,
}

impl ViewCaptureResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_view_capture_result_t) -> Self {
        Self {
            status: ViewCaptureStatus::from_raw(raw.status),
            method: ViewCaptureMethod::from_raw(raw.method),
            view_backend: ViewBackend::from_raw(raw.view_backend),
            image: Image::from_raw(cnativeapi::native_handle_retain(raw.image)),
            pixel_size: Size::from_raw(&raw.pixel_size),
            scale_factor: raw.scale_factor,
            pixel_format: ViewCapturePixelFormat::from_raw(raw.pixel_format),
            color_space: ViewCaptureColorSpace::from_raw(raw.color_space),
            occlusion_behavior: ViewCaptureOcclusionBehavior::from_raw(raw.occlusion_behavior),
            logical_bounds: Rectangle::from_raw(&raw.logical_bounds),
            pixel_bounds: Rectangle::from_raw(&raw.pixel_bounds),
            preserves_transparency: raw.preserves_transparency,
            error_message: if raw.error_message.is_null() { None } else { Some(CStr::from_ptr(raw.error_message).to_string_lossy().into_owned()) },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfViewCaptureResult {
        let mut raw = cnativeapi::native_view_capture_result_t::default();
        raw.status = self.status.to_raw();
        raw.method = self.method.to_raw();
        raw.view_backend = self.view_backend.to_raw();
        raw.image = self.image.as_ref().map_or(0, |v| v.as_raw());
        let pixel_size_nested = self.pixel_size.to_raw();
        raw.pixel_size = pixel_size_nested.raw;
        raw.scale_factor = self.scale_factor;
        raw.pixel_format = self.pixel_format.to_raw();
        raw.color_space = self.color_space.to_raw();
        raw.occlusion_behavior = self.occlusion_behavior.to_raw();
        let logical_bounds_nested = self.logical_bounds.to_raw();
        raw.logical_bounds = logical_bounds_nested.raw;
        let pixel_bounds_nested = self.pixel_bounds.to_raw();
        raw.pixel_bounds = pixel_bounds_nested.raw;
        raw.preserves_transparency = self.preserves_transparency;
        let error_message_owned = self.error_message.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.error_message = error_message_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        RawOfViewCaptureResult { raw, _owned: (pixel_size_nested, logical_bounds_nested, pixel_bounds_nested, error_message_owned) }
    }
}

/// `ViewCaptureResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfViewCaptureResult {
    pub(crate) raw: cnativeapi::native_view_capture_result_t,
    _owned: (RawOfSize, RawOfRectangle, RawOfRectangle, Option<CString>),
}

#[derive(Debug)]
pub struct CaptureSourceSelectionOptions {
    pub allow_displays: bool,
    pub allow_windows: bool,
    pub parent_window: Option<Window>,
}

impl CaptureSourceSelectionOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_capture_source_selection_options_t) -> Self {
        Self {
            allow_displays: raw.allow_displays,
            allow_windows: raw.allow_windows,
            parent_window: Window::from_raw(cnativeapi::native_handle_retain(raw.parent_window)),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfCaptureSourceSelectionOptions {
        let mut raw = cnativeapi::native_capture_source_selection_options_t::default();
        raw.allow_displays = self.allow_displays;
        raw.allow_windows = self.allow_windows;
        raw.parent_window = self.parent_window.as_ref().map_or(0, |v| v.as_raw());
        RawOfCaptureSourceSelectionOptions { raw, _owned: () }
    }
}

/// `CaptureSourceSelectionOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfCaptureSourceSelectionOptions {
    pub(crate) raw: cnativeapi::native_capture_source_selection_options_t,
    _owned: (),
}

#[derive(Debug, Clone, PartialEq)]
pub struct ScreenCaptureOptions {
    pub include_cursor: bool,
    pub exclude_own_windows: bool,
    pub crop_enabled: bool,
    pub crop: Rectangle,
}

impl ScreenCaptureOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_screen_capture_options_t) -> Self {
        Self {
            include_cursor: raw.include_cursor,
            exclude_own_windows: raw.exclude_own_windows,
            crop_enabled: raw.crop_enabled,
            crop: Rectangle::from_raw(&raw.crop),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfScreenCaptureOptions {
        let mut raw = cnativeapi::native_screen_capture_options_t::default();
        raw.include_cursor = self.include_cursor;
        raw.exclude_own_windows = self.exclude_own_windows;
        raw.crop_enabled = self.crop_enabled;
        let crop_nested = self.crop.to_raw();
        raw.crop = crop_nested.raw;
        RawOfScreenCaptureOptions { raw, _owned: (crop_nested, ()) }
    }
}

/// `ScreenCaptureOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfScreenCaptureOptions {
    pub(crate) raw: cnativeapi::native_screen_capture_options_t,
    _owned: (RawOfRectangle, ()),
}

pub struct ScreenCapturer;

impl ScreenCapturer {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_screen_capturer_is_supported()
        }
    }

    pub fn has_permission() -> bool {
        unsafe {
            cnativeapi::native_screen_capturer_has_permission()
        }
    }

    pub fn request_permission() -> bool {
        unsafe {
            cnativeapi::native_screen_capturer_request_permission()
        }
    }

    pub fn open_permission_settings() -> bool {
        unsafe {
            cnativeapi::native_screen_capturer_open_permission_settings()
        }
    }

    pub fn is_source_selection_supported() -> bool {
        unsafe {
            cnativeapi::native_screen_capturer_is_source_selection_supported()
        }
    }

    pub fn is_direct_capture_supported(r#type: CaptureSourceType) -> bool {
        unsafe {
            cnativeapi::native_screen_capturer_is_direct_capture_supported(r#type.to_raw())
        }
    }

    pub fn select_source(options: &CaptureSourceSelectionOptions, callback: impl Fn(bool, Option<CaptureSource>) + Send + Sync + 'static) {
        let options_raw = options.to_raw();
        unsafe extern "C" fn trampoline(arg0: bool, arg1: u64, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Option<CaptureSource>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0, CaptureSource::from_raw(cnativeapi::native_handle_retain(arg1))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool, Option<CaptureSource>) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_screen_capturer_select_source(options_raw.raw, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool, Option<CaptureSource>) + Send + Sync>>));
        }
    }

    pub fn capture(source: Option<&CaptureSource>, options: &ScreenCaptureOptions, callback: impl Fn(bool, Option<Image>) + Send + Sync + 'static) {
        let options_raw = options.to_raw();
        unsafe extern "C" fn trampoline(arg0: bool, arg1: u64, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Option<Image>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0, Image::from_raw(cnativeapi::native_handle_retain(arg1))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool, Option<Image>) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_screen_capturer_capture(source.map_or(0, |value| value.as_raw()), options_raw.raw, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool, Option<Image>) + Send + Sync>>));
        }
    }

    pub fn is_view_capture_supported(method: ViewCaptureMethod) -> bool {
        unsafe {
            cnativeapi::native_screen_capturer_is_view_capture_supported(method.to_raw())
        }
    }

    pub fn is_view_capture_supported_for_backend(backend: ViewBackend, method: ViewCaptureMethod) -> bool {
        unsafe {
            cnativeapi::native_screen_capturer_is_view_capture_supported_for_backend(backend.to_raw(), method.to_raw())
        }
    }

    pub fn capture_view(view: Option<&View>, options: &ViewCaptureOptions, callback: impl Fn(ViewCaptureResult) + Send + Sync + 'static) -> ViewCaptureRequestId {
        let options_raw = options.to_raw();
        unsafe extern "C" fn trampoline(arg0: *const cnativeapi::native_view_capture_result_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg0.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(ViewCaptureResult) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(ViewCaptureResult::from_raw(&(*arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(ViewCaptureResult) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_screen_capturer_capture_view(view.map_or(0, |value| value.as_raw()), options_raw.raw, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(ViewCaptureResult) + Send + Sync>>))
        }
    }

    pub fn cancel_view_capture(request_id: ViewCaptureRequestId) -> bool {
        unsafe {
            cnativeapi::native_screen_capturer_cancel_view_capture(request_id)
        }
    }

    pub fn is_view_capture_pending(request_id: ViewCaptureRequestId) -> bool {
        unsafe {
            cnativeapi::native_screen_capturer_is_view_capture_pending(request_id)
        }
    }

}

