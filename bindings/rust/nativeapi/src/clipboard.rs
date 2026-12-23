// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::image::Image;

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

#[derive(Debug)]
pub struct ClipboardData {
    pub text: Option<String>,
    pub html: Option<String>,
    pub rtf: Option<String>,
    pub image: Option<Image>,
    pub file_paths: Vec<String>,
}

impl ClipboardData {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_clipboard_data_t) -> Self {
        Self {
            text: if raw.text.is_null() { None } else { Some(CStr::from_ptr(raw.text).to_string_lossy().into_owned()) },
            html: if raw.html.is_null() { None } else { Some(CStr::from_ptr(raw.html).to_string_lossy().into_owned()) },
            rtf: if raw.rtf.is_null() { None } else { Some(CStr::from_ptr(raw.rtf).to_string_lossy().into_owned()) },
            image: Image::from_raw(cnativeapi::native_handle_retain(raw.image)),
            file_paths: if raw.file_paths.items.is_null() { Vec::new() } else { (0..raw.file_paths.count as usize).map(|index| { let ptr = *raw.file_paths.items.add(index); if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() } }).collect() },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfClipboardData {
        let mut raw = cnativeapi::native_clipboard_data_t::default();
        let text_owned = self.text.as_deref().map(|v| CString::new(v).expect("interior NUL"));
        raw.text = text_owned.as_ref().map_or(std::ptr::null_mut(), |v| v.as_ptr() as *mut _);
        let html_owned = self.html.as_deref().map(|v| CString::new(v).expect("interior NUL"));
        raw.html = html_owned.as_ref().map_or(std::ptr::null_mut(), |v| v.as_ptr() as *mut _);
        let rtf_owned = self.rtf.as_deref().map(|v| CString::new(v).expect("interior NUL"));
        raw.rtf = rtf_owned.as_ref().map_or(std::ptr::null_mut(), |v| v.as_ptr() as *mut _);
        raw.image = self.image.as_ref().map_or(0, |v| v.as_raw());
        let file_paths_owned: Vec<CString> = self.file_paths.iter().map(|v| CString::new(v.as_str()).expect("interior NUL")).collect();
        let mut file_paths_items: Vec<*mut std::os::raw::c_char> = file_paths_owned.iter().map(|v| v.as_ptr() as *mut _).collect();
        raw.file_paths = cnativeapi::native_string_list_t { items: file_paths_items.as_mut_ptr(), count: file_paths_items.len() as _ };
        RawOfClipboardData { raw, _owned: (text_owned, html_owned, rtf_owned, file_paths_owned, file_paths_items) }
    }
}

/// `ClipboardData` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfClipboardData {
    pub(crate) raw: cnativeapi::native_clipboard_data_t,
    _owned: (Option<CString>, Option<CString>, Option<CString>, Vec<CString>, Vec<*mut std::os::raw::c_char>),
}

/// One `ClipboardEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum ClipboardEvent {
    Changed,
}

impl ClipboardEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_clipboard_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_CLIPBOARD_EVENT_TYPE_CHANGED => Self::Changed,
            _ => return None,
        })
    }
}

pub struct Clipboard;

impl Clipboard {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_clipboard_is_supported()
        }
    }

    pub fn is_change_monitoring_supported() -> bool {
        unsafe {
            cnativeapi::native_clipboard_is_change_monitoring_supported()
        }
    }

    pub fn read(callback: impl Fn(bool, ClipboardData) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: bool, arg1: *const cnativeapi::native_clipboard_data_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            struct Delivery(cnativeapi::native_event_delivery_t, bool);
            impl Drop for Delivery { fn drop(&mut self) { unsafe { cnativeapi::native_event_delivery_complete(self.0, self.1); } } }
            let mut delivery_guard = Delivery(delivery, false);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() {
                return;
            }
            if arg1.is_null() { return; }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool, ClipboardData) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0, ClipboardData::from_raw(&(*arg1))))).is_ok() { delivery_guard.1 = true; }
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool, ClipboardData) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool, ClipboardData) + Send + Sync>));
                }));
            }
        }
        let callback_user_data = into_user_data(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_clipboard_read(Some(trampoline), callback_user_data, Some(release));
        }
    }

    pub fn read_text(callback: impl Fn(bool, Option<String>) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: bool, arg1: *const std::os::raw::c_char, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            struct Delivery(cnativeapi::native_event_delivery_t, bool);
            impl Drop for Delivery { fn drop(&mut self) { unsafe { cnativeapi::native_event_delivery_complete(self.0, self.1); } } }
            let mut delivery_guard = Delivery(delivery, false);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0, if arg1.is_null() { None } else { Some(CStr::from_ptr(arg1).to_string_lossy().into_owned()) }))).is_ok() { delivery_guard.1 = true; }
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>));
                }));
            }
        }
        let callback_user_data = into_user_data(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_clipboard_read_text(Some(trampoline), callback_user_data, Some(release));
        }
    }

    pub fn read_html(callback: impl Fn(bool, Option<String>) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: bool, arg1: *const std::os::raw::c_char, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            struct Delivery(cnativeapi::native_event_delivery_t, bool);
            impl Drop for Delivery { fn drop(&mut self) { unsafe { cnativeapi::native_event_delivery_complete(self.0, self.1); } } }
            let mut delivery_guard = Delivery(delivery, false);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0, if arg1.is_null() { None } else { Some(CStr::from_ptr(arg1).to_string_lossy().into_owned()) }))).is_ok() { delivery_guard.1 = true; }
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>));
                }));
            }
        }
        let callback_user_data = into_user_data(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_clipboard_read_html(Some(trampoline), callback_user_data, Some(release));
        }
    }

    pub fn read_rtf(callback: impl Fn(bool, Option<String>) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: bool, arg1: *const std::os::raw::c_char, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            struct Delivery(cnativeapi::native_event_delivery_t, bool);
            impl Drop for Delivery { fn drop(&mut self) { unsafe { cnativeapi::native_event_delivery_complete(self.0, self.1); } } }
            let mut delivery_guard = Delivery(delivery, false);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0, if arg1.is_null() { None } else { Some(CStr::from_ptr(arg1).to_string_lossy().into_owned()) }))).is_ok() { delivery_guard.1 = true; }
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>));
                }));
            }
        }
        let callback_user_data = into_user_data(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_clipboard_read_rtf(Some(trampoline), callback_user_data, Some(release));
        }
    }

    pub fn read_image(callback: impl Fn(bool, Option<Image>) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: bool, arg1: u64, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            struct Delivery(cnativeapi::native_event_delivery_t, bool);
            impl Drop for Delivery { fn drop(&mut self) { unsafe { cnativeapi::native_event_delivery_complete(self.0, self.1); } } }
            let mut delivery_guard = Delivery(delivery, false);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Option<Image>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0, Image::from_raw(cnativeapi::native_handle_retain(arg1))))).is_ok() { delivery_guard.1 = true; }
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool, Option<Image>) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool, Option<Image>) + Send + Sync>));
                }));
            }
        }
        let callback_user_data = into_user_data(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_clipboard_read_image(Some(trampoline), callback_user_data, Some(release));
        }
    }

    pub fn read_file_paths(callback: impl Fn(bool, Vec<String>) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: bool, arg1: *const cnativeapi::native_string_list_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            struct Delivery(cnativeapi::native_event_delivery_t, bool);
            impl Drop for Delivery { fn drop(&mut self) { unsafe { cnativeapi::native_event_delivery_complete(self.0, self.1); } } }
            let mut delivery_guard = Delivery(delivery, false);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() {
                return;
            }
            if arg1.is_null() { return; }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Vec<String>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0, if (*arg1).items.is_null() { Vec::new() } else { (0..(*arg1).count as usize).map(|index| { let ptr = *(*arg1).items.add(index); if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() } }).collect() }))).is_ok() { delivery_guard.1 = true; }
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool, Vec<String>) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool, Vec<String>) + Send + Sync>));
                }));
            }
        }
        let callback_user_data = into_user_data(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_clipboard_read_file_paths(Some(trampoline), callback_user_data, Some(release));
        }
    }

    pub fn read_format_base64(format: &str, callback: impl Fn(bool, Option<String>) + Send + Sync + 'static) {
        let format_native = CString::new(format).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(arg0: bool, arg1: *const std::os::raw::c_char, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            struct Delivery(cnativeapi::native_event_delivery_t, bool);
            impl Drop for Delivery { fn drop(&mut self) { unsafe { cnativeapi::native_event_delivery_complete(self.0, self.1); } } }
            let mut delivery_guard = Delivery(delivery, false);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0, if arg1.is_null() { None } else { Some(CStr::from_ptr(arg1).to_string_lossy().into_owned()) }))).is_ok() { delivery_guard.1 = true; }
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>));
                }));
            }
        }
        let callback_user_data = into_user_data(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_clipboard_read_format_base64(format_native.as_ptr(), Some(trampoline), callback_user_data, Some(release));
        }
    }

    pub fn write(data: &ClipboardData) -> bool {
        if data.text.as_ref().is_some_and(|s| s.contains('\0')) || data.html.as_ref().is_some_and(|s| s.contains('\0')) || data.rtf.as_ref().is_some_and(|s| s.contains('\0')) || data.file_paths.iter().any(|s| s.contains('\0')) { return false; }
        let data_raw = data.to_raw();
        unsafe {
            cnativeapi::native_clipboard_write(data_raw.raw)
        }
    }

    pub fn write_text(text: &str) -> bool {
        if text.contains('\0') { return false; }
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_clipboard_write_text(text_native.as_ptr())
        }
    }

    pub fn write_async(data: &ClipboardData, callback: impl Fn(bool) + Send + Sync + 'static) {
        if data.text.as_ref().is_some_and(|s| s.contains('\0')) || data.html.as_ref().is_some_and(|s| s.contains('\0')) || data.rtf.as_ref().is_some_and(|s| s.contains('\0')) || data.file_paths.iter().any(|s| s.contains('\0')) { callback(false); return; }
        let data_raw = data.to_raw();
        unsafe extern "C" fn trampoline(arg0: bool, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0)));
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool) + Send + Sync>));
                }));
            }
        }
        let callback_user_data = into_user_data(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_clipboard_write_async(data_raw.raw, Some(trampoline), callback_user_data, Some(release));
        }
    }

    pub fn write_text_async(text: &str, callback: impl Fn(bool) + Send + Sync + 'static) {
        if text.contains('\0') { callback(false); return; }
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(arg0: bool, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0)));
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool) + Send + Sync>));
                }));
            }
        }
        let callback_user_data = into_user_data(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_clipboard_write_text_async(text_native.as_ptr(), Some(trampoline), callback_user_data, Some(release));
        }
    }

    pub fn write_html(html: &str) -> bool {
        if html.contains('\0') { return false; }
        let html_native = CString::new(html).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_clipboard_write_html(html_native.as_ptr())
        }
    }

    pub fn write_rtf(rtf: &str) -> bool {
        if rtf.contains('\0') { return false; }
        let rtf_native = CString::new(rtf).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_clipboard_write_rtf(rtf_native.as_ptr())
        }
    }

    pub fn write_image(image: Option<&Image>) -> bool {
        unsafe {
            cnativeapi::native_clipboard_write_image(image.map_or(0, |value| value.as_raw()))
        }
    }

    pub fn write_file_paths(file_paths: &[String]) -> bool {
        if file_paths.iter().any(|s| s.contains('\0')) { return false; }
        let file_paths_owned: Vec<CString> = file_paths
            .iter()
            .map(|value| CString::new(value.as_str()).unwrap_or_default())
            .collect();
        let mut file_paths_ptrs: Vec<*mut std::os::raw::c_char> =
            file_paths_owned.iter().map(|value| value.as_ptr() as *mut _).collect();
        let file_paths_native = cnativeapi::native_string_list_t {
            items: file_paths_ptrs.as_mut_ptr(),
            count: file_paths_ptrs.len() as std::os::raw::c_long,
        };
        unsafe {
            cnativeapi::native_clipboard_write_file_paths(file_paths_native)
        }
    }

    pub fn write_format_base64(format: &str, base64_data: &str) -> bool {
        if format.contains('\0') || base64_data.contains('\0') { return false; }
        let format_native = CString::new(format).expect("string argument contains interior nul byte");
        let base64_data_native = CString::new(base64_data).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_clipboard_write_format_base64(format_native.as_ptr(), base64_data_native.as_ptr())
        }
    }

    pub fn clear() -> bool {
        unsafe {
            cnativeapi::native_clipboard_clear()
        }
    }

    pub fn get_change_count() -> i64 {
        unsafe {
            cnativeapi::native_clipboard_get_change_count()
        }
    }

    pub fn is_concealed() -> bool {
        unsafe {
            cnativeapi::native_clipboard_is_concealed()
        }
    }

    pub fn has_text() -> bool {
        unsafe {
            cnativeapi::native_clipboard_has_text()
        }
    }

    pub fn has_html() -> bool {
        unsafe {
            cnativeapi::native_clipboard_has_html()
        }
    }

    pub fn has_rtf() -> bool {
        unsafe {
            cnativeapi::native_clipboard_has_rtf()
        }
    }

    pub fn has_image() -> bool {
        unsafe {
            cnativeapi::native_clipboard_has_image()
        }
    }

    pub fn has_file_paths() -> bool {
        unsafe {
            cnativeapi::native_clipboard_has_file_paths()
        }
    }

    pub fn has_format(format: &str) -> bool {
        let format_native = CString::new(format).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_clipboard_has_format(format_native.as_ptr())
        }
    }

    pub fn is_monitoring() -> bool {
        unsafe {
            cnativeapi::native_clipboard_is_monitoring()
        }
    }

    /// Registers `callback` for every `ClipboardEvent` this `Clipboard` emits.
    ///
    /// The closure is dropped on the main thread once the listener is removed
    /// or its emitter destroyed.
    pub fn add_listener(callback: impl Fn(&ClipboardEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_clipboard_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() {
                return;
            }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let callback = &*(user_data as *const Box<dyn Fn(&ClipboardEvent) + Send + Sync>);
                if let Some(event) = ClipboardEvent::from_raw(&*event) {
                    callback(&event);
                }
            }));
        }
        let boxed: Box<Box<dyn Fn(&ClipboardEvent) + Send + Sync>> = Box::new(Box::new(callback));
        let user_data = Box::into_raw(boxed) as *mut std::ffi::c_void;
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut Box<dyn Fn(&ClipboardEvent) + Send + Sync>));
                }));
            }
        }
        unsafe { cnativeapi::native_clipboard_add_listener(Some(trampoline), user_data, Some(release)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool {
        unsafe { cnativeapi::native_clipboard_remove_listener(listener_id) }
    }

}

/// Owned handle to a native `ClipboardScope`.
#[derive(Debug)]
#[repr(transparent)]
pub struct ClipboardScope {
    handle: cnativeapi::native_clipboard_scope_t,
}

impl ClipboardScope {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_clipboard_scope_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_clipboard_scope_t {
        self.handle
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_clipboard_scope_is_supported()
        }
    }

    pub fn create_unique() -> Option<ClipboardScope> {
        unsafe {
            ClipboardScope::from_raw(cnativeapi::native_clipboard_scope_create_unique())
        }
    }

    pub fn from_name(name: &str) -> Option<ClipboardScope> {
        let name_native = CString::new(name).expect("string argument contains interior nul byte");
        unsafe {
            ClipboardScope::from_raw(cnativeapi::native_clipboard_scope_from_name(name_native.as_ptr()))
        }
    }

    pub fn name(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_clipboard_scope_get_name(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn is_unique(&self) -> bool {
        unsafe {
            cnativeapi::native_clipboard_scope_is_unique(self.handle)
        }
    }

    pub fn is_released(&self) -> bool {
        unsafe {
            cnativeapi::native_clipboard_scope_is_released(self.handle)
        }
    }

    pub fn release(&self) {
        unsafe {
            cnativeapi::native_clipboard_scope_release(self.handle);
        }
    }

    pub fn read(&self, callback: impl Fn(bool, ClipboardData) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: bool, arg1: *const cnativeapi::native_clipboard_data_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            struct Delivery(cnativeapi::native_event_delivery_t, bool);
            impl Drop for Delivery { fn drop(&mut self) { unsafe { cnativeapi::native_event_delivery_complete(self.0, self.1); } } }
            let mut delivery_guard = Delivery(delivery, false);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() {
                return;
            }
            if arg1.is_null() { return; }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool, ClipboardData) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0, ClipboardData::from_raw(&(*arg1))))).is_ok() { delivery_guard.1 = true; }
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool, ClipboardData) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool, ClipboardData) + Send + Sync>));
                }));
            }
        }
        let callback_user_data = into_user_data(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_clipboard_scope_read(self.handle, Some(trampoline), callback_user_data, Some(release));
        }
    }

    pub fn read_text(&self, callback: impl Fn(bool, Option<String>) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: bool, arg1: *const std::os::raw::c_char, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            struct Delivery(cnativeapi::native_event_delivery_t, bool);
            impl Drop for Delivery { fn drop(&mut self) { unsafe { cnativeapi::native_event_delivery_complete(self.0, self.1); } } }
            let mut delivery_guard = Delivery(delivery, false);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0, if arg1.is_null() { None } else { Some(CStr::from_ptr(arg1).to_string_lossy().into_owned()) }))).is_ok() { delivery_guard.1 = true; }
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>));
                }));
            }
        }
        let callback_user_data = into_user_data(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_clipboard_scope_read_text(self.handle, Some(trampoline), callback_user_data, Some(release));
        }
    }

    pub fn read_html(&self, callback: impl Fn(bool, Option<String>) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: bool, arg1: *const std::os::raw::c_char, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            struct Delivery(cnativeapi::native_event_delivery_t, bool);
            impl Drop for Delivery { fn drop(&mut self) { unsafe { cnativeapi::native_event_delivery_complete(self.0, self.1); } } }
            let mut delivery_guard = Delivery(delivery, false);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0, if arg1.is_null() { None } else { Some(CStr::from_ptr(arg1).to_string_lossy().into_owned()) }))).is_ok() { delivery_guard.1 = true; }
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>));
                }));
            }
        }
        let callback_user_data = into_user_data(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_clipboard_scope_read_html(self.handle, Some(trampoline), callback_user_data, Some(release));
        }
    }

    pub fn read_rtf(&self, callback: impl Fn(bool, Option<String>) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: bool, arg1: *const std::os::raw::c_char, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            struct Delivery(cnativeapi::native_event_delivery_t, bool);
            impl Drop for Delivery { fn drop(&mut self) { unsafe { cnativeapi::native_event_delivery_complete(self.0, self.1); } } }
            let mut delivery_guard = Delivery(delivery, false);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0, if arg1.is_null() { None } else { Some(CStr::from_ptr(arg1).to_string_lossy().into_owned()) }))).is_ok() { delivery_guard.1 = true; }
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>));
                }));
            }
        }
        let callback_user_data = into_user_data(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_clipboard_scope_read_rtf(self.handle, Some(trampoline), callback_user_data, Some(release));
        }
    }

    pub fn read_image(&self, callback: impl Fn(bool, Option<Image>) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: bool, arg1: u64, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            struct Delivery(cnativeapi::native_event_delivery_t, bool);
            impl Drop for Delivery { fn drop(&mut self) { unsafe { cnativeapi::native_event_delivery_complete(self.0, self.1); } } }
            let mut delivery_guard = Delivery(delivery, false);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Option<Image>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0, Image::from_raw(cnativeapi::native_handle_retain(arg1))))).is_ok() { delivery_guard.1 = true; }
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool, Option<Image>) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool, Option<Image>) + Send + Sync>));
                }));
            }
        }
        let callback_user_data = into_user_data(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_clipboard_scope_read_image(self.handle, Some(trampoline), callback_user_data, Some(release));
        }
    }

    pub fn read_file_paths(&self, callback: impl Fn(bool, Vec<String>) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: bool, arg1: *const cnativeapi::native_string_list_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            struct Delivery(cnativeapi::native_event_delivery_t, bool);
            impl Drop for Delivery { fn drop(&mut self) { unsafe { cnativeapi::native_event_delivery_complete(self.0, self.1); } } }
            let mut delivery_guard = Delivery(delivery, false);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() {
                return;
            }
            if arg1.is_null() { return; }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Vec<String>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0, if (*arg1).items.is_null() { Vec::new() } else { (0..(*arg1).count as usize).map(|index| { let ptr = *(*arg1).items.add(index); if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() } }).collect() }))).is_ok() { delivery_guard.1 = true; }
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool, Vec<String>) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool, Vec<String>) + Send + Sync>));
                }));
            }
        }
        let callback_user_data = into_user_data(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_clipboard_scope_read_file_paths(self.handle, Some(trampoline), callback_user_data, Some(release));
        }
    }

    pub fn read_format_base64(&self, format: &str, callback: impl Fn(bool, Option<String>) + Send + Sync + 'static) {
        let format_native = CString::new(format).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(arg0: bool, arg1: *const std::os::raw::c_char, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            struct Delivery(cnativeapi::native_event_delivery_t, bool);
            impl Drop for Delivery { fn drop(&mut self) { unsafe { cnativeapi::native_event_delivery_complete(self.0, self.1); } } }
            let mut delivery_guard = Delivery(delivery, false);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() {
                return;
            }
            let callback = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback(arg0, if arg1.is_null() { None } else { Some(CStr::from_ptr(arg1).to_string_lossy().into_owned()) }))).is_ok() { delivery_guard.1 = true; }
        }
        fn into_user_data(callback: std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>) -> *mut std::ffi::c_void {
            Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void
        }
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>));
                }));
            }
        }
        let callback_user_data = into_user_data(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_clipboard_scope_read_format_base64(self.handle, format_native.as_ptr(), Some(trampoline), callback_user_data, Some(release));
        }
    }

    pub fn write(&self, data: &ClipboardData) -> bool {
        if data.text.as_ref().is_some_and(|s| s.contains('\0')) || data.html.as_ref().is_some_and(|s| s.contains('\0')) || data.rtf.as_ref().is_some_and(|s| s.contains('\0')) || data.file_paths.iter().any(|s| s.contains('\0')) { return false; }
        let data_raw = data.to_raw();
        unsafe {
            cnativeapi::native_clipboard_scope_write(self.handle, data_raw.raw)
        }
    }

    pub fn write_text(&self, text: &str) -> bool {
        if text.contains('\0') { return false; }
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_clipboard_scope_write_text(self.handle, text_native.as_ptr())
        }
    }

    pub fn write_html(&self, html: &str) -> bool {
        if html.contains('\0') { return false; }
        let html_native = CString::new(html).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_clipboard_scope_write_html(self.handle, html_native.as_ptr())
        }
    }

    pub fn write_rtf(&self, rtf: &str) -> bool {
        if rtf.contains('\0') { return false; }
        let rtf_native = CString::new(rtf).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_clipboard_scope_write_rtf(self.handle, rtf_native.as_ptr())
        }
    }

    pub fn write_image(&self, image: Option<&Image>) -> bool {
        unsafe {
            cnativeapi::native_clipboard_scope_write_image(self.handle, image.map_or(0, |value| value.as_raw()))
        }
    }

    pub fn write_file_paths(&self, file_paths: &[String]) -> bool {
        if file_paths.iter().any(|s| s.contains('\0')) { return false; }
        let file_paths_owned: Vec<CString> = file_paths
            .iter()
            .map(|value| CString::new(value.as_str()).unwrap_or_default())
            .collect();
        let mut file_paths_ptrs: Vec<*mut std::os::raw::c_char> =
            file_paths_owned.iter().map(|value| value.as_ptr() as *mut _).collect();
        let file_paths_native = cnativeapi::native_string_list_t {
            items: file_paths_ptrs.as_mut_ptr(),
            count: file_paths_ptrs.len() as std::os::raw::c_long,
        };
        unsafe {
            cnativeapi::native_clipboard_scope_write_file_paths(self.handle, file_paths_native)
        }
    }

    pub fn write_format_base64(&self, format: &str, base64_data: &str) -> bool {
        if format.contains('\0') || base64_data.contains('\0') { return false; }
        let format_native = CString::new(format).expect("string argument contains interior nul byte");
        let base64_data_native = CString::new(base64_data).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_clipboard_scope_write_format_base64(self.handle, format_native.as_ptr(), base64_data_native.as_ptr())
        }
    }

    pub fn clear(&self) -> bool {
        unsafe {
            cnativeapi::native_clipboard_scope_clear(self.handle)
        }
    }

    pub fn change_count(&self) -> i64 {
        unsafe {
            cnativeapi::native_clipboard_scope_get_change_count(self.handle)
        }
    }

    pub fn is_concealed(&self) -> bool {
        unsafe {
            cnativeapi::native_clipboard_scope_is_concealed(self.handle)
        }
    }

    pub fn has_text(&self) -> bool {
        unsafe {
            cnativeapi::native_clipboard_scope_has_text(self.handle)
        }
    }

    pub fn has_html(&self) -> bool {
        unsafe {
            cnativeapi::native_clipboard_scope_has_html(self.handle)
        }
    }

    pub fn has_rtf(&self) -> bool {
        unsafe {
            cnativeapi::native_clipboard_scope_has_rtf(self.handle)
        }
    }

    pub fn has_image(&self) -> bool {
        unsafe {
            cnativeapi::native_clipboard_scope_has_image(self.handle)
        }
    }

    pub fn has_file_paths(&self) -> bool {
        unsafe {
            cnativeapi::native_clipboard_scope_has_file_paths(self.handle)
        }
    }

    pub fn has_format(&self, format: &str) -> bool {
        let format_native = CString::new(format).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_clipboard_scope_has_format(self.handle, format_native.as_ptr())
        }
    }

    pub fn is_monitoring(&self) -> bool {
        unsafe {
            cnativeapi::native_clipboard_scope_is_monitoring(self.handle)
        }
    }

    /// Registers `callback` for every `ClipboardEvent` this `ClipboardScope` emits.
    ///
    /// The closure is dropped on the main thread once the listener is removed
    /// or its emitter destroyed.
    pub fn add_listener(&self, callback: impl Fn(&ClipboardEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_clipboard_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() {
                return;
            }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let callback = &*(user_data as *const Box<dyn Fn(&ClipboardEvent) + Send + Sync>);
                if let Some(event) = ClipboardEvent::from_raw(&*event) {
                    callback(&event);
                }
            }));
        }
        let boxed: Box<Box<dyn Fn(&ClipboardEvent) + Send + Sync>> = Box::new(Box::new(callback));
        let user_data = Box::into_raw(boxed) as *mut std::ffi::c_void;
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut Box<dyn Fn(&ClipboardEvent) + Send + Sync>));
                }));
            }
        }
        unsafe { cnativeapi::native_clipboard_scope_add_listener(self.handle, Some(trampoline), user_data, Some(release)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool {
        unsafe { cnativeapi::native_clipboard_scope_remove_listener(self.handle, listener_id) }
    }

}

impl Drop for ClipboardScope {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_clipboard_scope_free(self.handle) };
        }
    }
}

/// A `ClipboardScope` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ClipboardScopeRef(cnativeapi::native_clipboard_scope_t);

impl ClipboardScopeRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_clipboard_scope_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_clipboard_scope_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `ClipboardScope` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&ClipboardScope) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(ClipboardScope { handle: self.0 });
        f(&borrowed)
    }
}

