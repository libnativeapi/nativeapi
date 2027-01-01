// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_enum!(NfcTnfType, cnativeapi::native_nfc_tnf_type_t, Empty, Empty => NATIVE_NFC_TNF_TYPE_EMPTY = 0, WellKnown => NATIVE_NFC_TNF_TYPE_WELL_KNOWN = 1, MimeMedia => NATIVE_NFC_TNF_TYPE_MIME_MEDIA = 2, AbsoluteUri => NATIVE_NFC_TNF_TYPE_ABSOLUTE_URI = 3, External => NATIVE_NFC_TNF_TYPE_EXTERNAL = 4, Unknown => NATIVE_NFC_TNF_TYPE_UNKNOWN = 5, Unchanged => NATIVE_NFC_TNF_TYPE_UNCHANGED = 6);

define_enum!(NfcSessionStopReason, cnativeapi::native_nfc_session_stop_reason_t, UserCancelled, UserCancelled => NATIVE_NFC_SESSION_STOP_REASON_USER_CANCELLED = 0, Completed => NATIVE_NFC_SESSION_STOP_REASON_COMPLETED = 1, Timeout => NATIVE_NFC_SESSION_STOP_REASON_TIMEOUT = 2, SystemError => NATIVE_NFC_SESSION_STOP_REASON_SYSTEM_ERROR = 3, Unsupported => NATIVE_NFC_SESSION_STOP_REASON_UNSUPPORTED = 4);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct NfcNdefRecord {
    pub tnf: NfcTnfType,
    pub type_base64: Option<String>,
    pub id_base64: Option<String>,
    pub payload_base64: Option<String>,
    pub decoded_text_or_uri: Option<String>,
}

impl NfcNdefRecord {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_nfc_ndef_record_t) -> Self {
        Self {
            tnf: NfcTnfType::from_raw(raw.tnf),
            type_base64: if raw.type_base64.is_null() { None } else { Some(CStr::from_ptr(raw.type_base64).to_string_lossy().into_owned()) },
            id_base64: if raw.id_base64.is_null() { None } else { Some(CStr::from_ptr(raw.id_base64).to_string_lossy().into_owned()) },
            payload_base64: if raw.payload_base64.is_null() { None } else { Some(CStr::from_ptr(raw.payload_base64).to_string_lossy().into_owned()) },
            decoded_text_or_uri: if raw.decoded_text_or_uri.is_null() { None } else { Some(CStr::from_ptr(raw.decoded_text_or_uri).to_string_lossy().into_owned()) },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfNfcNdefRecord {
        let mut raw = cnativeapi::native_nfc_ndef_record_t::default();
        raw.tnf = self.tnf.to_raw();
        let type_base64_owned = self.type_base64.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.type_base64 = type_base64_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let id_base64_owned = self.id_base64.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.id_base64 = id_base64_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let payload_base64_owned = self.payload_base64.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.payload_base64 = payload_base64_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let decoded_text_or_uri_owned = self.decoded_text_or_uri.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.decoded_text_or_uri = decoded_text_or_uri_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        RawOfNfcNdefRecord { raw, _owned: (type_base64_owned, id_base64_owned, payload_base64_owned, decoded_text_or_uri_owned) }
    }
}

/// `NfcNdefRecord` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfNfcNdefRecord {
    pub(crate) raw: cnativeapi::native_nfc_ndef_record_t,
    _owned: (Option<CString>, Option<CString>, Option<CString>, Option<CString>),
}

/// One `NfcEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum NfcEvent {
    TagDiscovered { tag: NfcTagRef },
    SessionStopped { reason: NfcSessionStopReason, message: Option<String> },
}

impl NfcEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_nfc_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_NFC_EVENT_TYPE_TAG_DISCOVERED => Self::TagDiscovered { tag: NfcTagRef::from_raw(raw.data.tag_discovered.tag) },
            cnativeapi::NATIVE_NFC_EVENT_TYPE_SESSION_STOPPED => Self::SessionStopped { reason: NfcSessionStopReason::from_raw(raw.data.session_stopped.reason), message: if raw.data.session_stopped.message.is_null() { None } else { Some(CStr::from_ptr(raw.data.session_stopped.message).to_string_lossy().into_owned()) } },
            _ => return None,
        })
    }
}

define_handle!(NfcTag, NfcTagRef, cnativeapi::native_nfc_tag_t, native_nfc_tag_free);

impl NfcTag {
    pub fn identifier_hex(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_nfc_tag_get_identifier_hex(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn is_writable(&self) -> bool {
        unsafe {
            cnativeapi::native_nfc_tag_is_writable(self.handle)
        }
    }

    pub fn max_capacity_bytes(&self) -> i32 {
        unsafe {
            cnativeapi::native_nfc_tag_get_max_capacity_bytes(self.handle)
        }
    }

    pub fn record_count(&self) -> std::os::raw::c_ulong {
        unsafe {
            cnativeapi::native_nfc_tag_get_record_count(self.handle)
        }
    }

    pub fn get_record_at(&self, index: std::os::raw::c_ulong) -> NfcNdefRecord {
        unsafe {
            let mut raw = cnativeapi::native_nfc_tag_get_record_at(self.handle, index);
            let result = NfcNdefRecord::from_raw(&raw);
            cnativeapi::native_nfc_ndef_record_free(&mut raw);
            result
        }
    }

    pub fn write_ndef(&self, records: &[NfcNdefRecord], callback: impl Fn(bool) + Send + Sync + 'static) {
        let records_owned: Vec<_> = records.iter().map(|value| value.to_raw()).collect();
        let records_raw: Vec<_> = records_owned.iter().map(|value| value.raw).collect();
        unsafe extern "C" fn trampoline(arg0: bool, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_nfc_tag_write_ndef(self.handle, if records_raw.is_empty() { std::ptr::null() } else { records_raw.as_ptr() }, records_raw.len(), Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>));
        }
    }

}

pub struct NfcManager;

impl NfcManager {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_nfc_manager_is_supported()
        }
    }

    pub fn is_ndef_write_supported() -> bool {
        unsafe {
            cnativeapi::native_nfc_manager_is_ndef_write_supported()
        }
    }

    pub fn is_enabled() -> bool {
        unsafe {
            cnativeapi::native_nfc_manager_is_enabled()
        }
    }

    pub fn start_tag_session(alert_message: &str, invalidate_after_first_read: bool) -> bool {
        let alert_message_native = CString::new(alert_message).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_nfc_manager_start_tag_session(alert_message_native.as_ptr(), invalidate_after_first_read)
        }
    }

    pub fn set_session_alert_message(alert_message: &str) {
        let alert_message_native = CString::new(alert_message).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_nfc_manager_set_session_alert_message(alert_message_native.as_ptr());
        }
    }

    pub fn stop_tag_session() {
        unsafe {
            cnativeapi::native_nfc_manager_stop_tag_session();
        }
    }

    pub fn is_session_active() -> bool {
        unsafe {
            cnativeapi::native_nfc_manager_is_session_active()
        }
    }

    /// Registers `callback` for every `NfcEvent` this `NfcManager` emits.
    pub fn add_listener(callback: impl Fn(&NfcEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_nfc_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&NfcEvent) + Send + Sync>); if let Some(ev) = NfcEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&NfcEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_nfc_manager_add_listener(Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&NfcEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_nfc_manager_remove_listener(listener_id) } }

}

