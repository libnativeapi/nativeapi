// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::geometry::{Rectangle, Size};
use crate::image::Image;

define_enum!(BarcodeFormat, cnativeapi::native_barcode_format_t, Unknown, Unknown => NATIVE_BARCODE_FORMAT_UNKNOWN = 0, QrCode => NATIVE_BARCODE_FORMAT_QR_CODE = 1, Aztec => NATIVE_BARCODE_FORMAT_AZTEC = 2, DataMatrix => NATIVE_BARCODE_FORMAT_DATA_MATRIX = 4, Pdf417 => NATIVE_BARCODE_FORMAT_PDF417 = 8, Code128 => NATIVE_BARCODE_FORMAT_CODE128 = 16, Code39 => NATIVE_BARCODE_FORMAT_CODE39 = 32, Code93 => NATIVE_BARCODE_FORMAT_CODE93 = 64, Codabar => NATIVE_BARCODE_FORMAT_CODABAR = 128, Ean13 => NATIVE_BARCODE_FORMAT_EAN13 = 256, Ean8 => NATIVE_BARCODE_FORMAT_EAN8 = 512, Itf => NATIVE_BARCODE_FORMAT_ITF = 1024, UpcA => NATIVE_BARCODE_FORMAT_UPC_A = 2048, UpcE => NATIVE_BARCODE_FORMAT_UPC_E = 4096);

define_enum!(BarcodeScanStatus, cnativeapi::native_barcode_scan_status_t, Ok, Ok => NATIVE_BARCODE_SCAN_STATUS_OK = 0, Cancelled => NATIVE_BARCODE_SCAN_STATUS_CANCELLED = 1, PermissionDenied => NATIVE_BARCODE_SCAN_STATUS_PERMISSION_DENIED = 2, Failed => NATIVE_BARCODE_SCAN_STATUS_FAILED = 3, Unsupported => NATIVE_BARCODE_SCAN_STATUS_UNSUPPORTED = 4);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct BarcodeScanOptions {
    pub format_mask: u32,
    pub allow_gallery_import: bool,
    pub enable_auto_zoom: bool,
}

impl BarcodeScanOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_barcode_scan_options_t) -> Self {
        Self {
            format_mask: raw.format_mask,
            allow_gallery_import: raw.allow_gallery_import,
            enable_auto_zoom: raw.enable_auto_zoom,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfBarcodeScanOptions {
        let mut raw = cnativeapi::native_barcode_scan_options_t::default();
        raw.format_mask = self.format_mask;
        raw.allow_gallery_import = self.allow_gallery_import;
        raw.enable_auto_zoom = self.enable_auto_zoom;
        RawOfBarcodeScanOptions { raw, _owned: () }
    }
}

/// `BarcodeScanOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfBarcodeScanOptions {
    pub(crate) raw: cnativeapi::native_barcode_scan_options_t,
    _owned: (),
}

define_handle!(Barcode, BarcodeRef, cnativeapi::native_barcode_t, native_barcode_free);

impl Barcode {
    pub fn format(&self) -> BarcodeFormat {
        unsafe {
            BarcodeFormat::from_raw(cnativeapi::native_barcode_get_format(self.handle))
        }
    }

    pub fn text(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_barcode_get_text(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn raw_bytes_base64(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_barcode_get_raw_bytes_base64(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn bounds(&self) -> Rectangle {
        unsafe {
            let raw = cnativeapi::native_barcode_get_bounds(self.handle);
            Rectangle::from_raw(&raw)
        }
    }

}

define_handle!(BarcodeScanSession, BarcodeScanSessionRef, cnativeapi::native_barcode_scan_session_t, native_barcode_scan_session_free);

impl BarcodeScanSession {
    pub fn status(&self) -> BarcodeScanStatus {
        unsafe {
            BarcodeScanStatus::from_raw(cnativeapi::native_barcode_scan_session_get_status(self.handle))
        }
    }

    pub fn error_message(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_barcode_scan_session_get_error_message(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn barcodes(&self) -> Vec<Barcode> {
        unsafe {
            let mut list = cnativeapi::native_barcode_scan_session_get_barcodes(self.handle);
            let mut items = Vec::new();
            if !list.barcodes.is_null() {
                for index in 0..list.count as isize {
                    if let Some(item) = Barcode::from_raw(*list.barcodes.offset(index)) {
                        items.push(item);
                    }
                }
            }
            // Handles are now owned by `items`; drop just the array.
            cnativeapi::native_barcode_list_release(&mut list);
            items
        }
    }

}

pub struct BarcodeScanner;

impl BarcodeScanner {
    pub fn is_system_scanner_supported() -> bool {
        unsafe {
            cnativeapi::native_barcode_scanner_is_system_scanner_supported()
        }
    }

    pub fn is_image_detection_supported() -> bool {
        unsafe {
            cnativeapi::native_barcode_scanner_is_image_detection_supported()
        }
    }

    pub fn scan_with_system_ui(options: &BarcodeScanOptions, callback: impl Fn(Option<BarcodeScanSession>) + Send + Sync + 'static) {
        let options_raw = options.to_raw();
        unsafe extern "C" fn trampoline(arg0: u64, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(Option<BarcodeScanSession>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(BarcodeScanSession::from_raw(cnativeapi::native_handle_retain(arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(Option<BarcodeScanSession>) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_barcode_scanner_scan_with_system_ui(options_raw.raw, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(Option<BarcodeScanSession>) + Send + Sync>>));
        }
    }

    pub fn detect_in_image(image: Option<&Image>, format_mask: u32, callback: impl Fn(Option<BarcodeScanSession>) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: u64, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(Option<BarcodeScanSession>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(BarcodeScanSession::from_raw(cnativeapi::native_handle_retain(arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(Option<BarcodeScanSession>) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_barcode_scanner_detect_in_image(image.map_or(0, |value| value.as_raw()), format_mask, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(Option<BarcodeScanSession>) + Send + Sync>>));
        }
    }

    pub fn generate_barcode(content: &str, format: BarcodeFormat, pixel_size: &Size) -> Option<Image> {
        let content_native = CString::new(content).expect("string argument contains interior nul byte");
        let pixel_size_raw = pixel_size.to_raw();
        unsafe {
            Image::from_raw(cnativeapi::native_barcode_scanner_generate_barcode(content_native.as_ptr(), format.to_raw(), pixel_size_raw.raw))
        }
    }

}

