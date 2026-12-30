// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

pub type BiometricAuthRequestId = u64;

define_enum!(BiometricType, cnativeapi::native_biometric_type_t, None, None => NATIVE_BIOMETRIC_TYPE_NONE = 0, Fingerprint => NATIVE_BIOMETRIC_TYPE_FINGERPRINT = 1, Face => NATIVE_BIOMETRIC_TYPE_FACE = 2, Iris => NATIVE_BIOMETRIC_TYPE_IRIS = 3, Optic => NATIVE_BIOMETRIC_TYPE_OPTIC = 4);

define_enum!(BiometricAvailability, cnativeapi::native_biometric_availability_t, Unknown, Unknown => NATIVE_BIOMETRIC_AVAILABILITY_UNKNOWN = 0, Available => NATIVE_BIOMETRIC_AVAILABILITY_AVAILABLE = 1, NoHardware => NATIVE_BIOMETRIC_AVAILABILITY_NO_HARDWARE = 2, HardwareUnavailable => NATIVE_BIOMETRIC_AVAILABILITY_HARDWARE_UNAVAILABLE = 3, NotEnrolled => NATIVE_BIOMETRIC_AVAILABILITY_NOT_ENROLLED = 4, PasscodeNotSet => NATIVE_BIOMETRIC_AVAILABILITY_PASSCODE_NOT_SET = 5, SecurityUpdateRequired => NATIVE_BIOMETRIC_AVAILABILITY_SECURITY_UPDATE_REQUIRED = 6);

define_enum!(BiometricAuthStatus, cnativeapi::native_biometric_auth_status_t, Authenticated, Authenticated => NATIVE_BIOMETRIC_AUTH_STATUS_AUTHENTICATED = 0, UserCanceled => NATIVE_BIOMETRIC_AUTH_STATUS_USER_CANCELED = 1, SystemCanceled => NATIVE_BIOMETRIC_AUTH_STATUS_SYSTEM_CANCELED = 2, FallbackRequested => NATIVE_BIOMETRIC_AUTH_STATUS_FALLBACK_REQUESTED = 3, NotAvailable => NATIVE_BIOMETRIC_AUTH_STATUS_NOT_AVAILABLE = 4, NotEnrolled => NATIVE_BIOMETRIC_AUTH_STATUS_NOT_ENROLLED = 5, PasscodeNotSet => NATIVE_BIOMETRIC_AUTH_STATUS_PASSCODE_NOT_SET = 6, Lockout => NATIVE_BIOMETRIC_AUTH_STATUS_LOCKOUT = 7, LockoutPermanent => NATIVE_BIOMETRIC_AUTH_STATUS_LOCKOUT_PERMANENT = 8, Failed => NATIVE_BIOMETRIC_AUTH_STATUS_FAILED = 9);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct BiometricAuthOptions {
    pub title: Option<String>,
    pub subtitle: Option<String>,
    pub fallback_button_title: Option<String>,
    pub allow_device_credential: bool,
    pub is_confirmation_required: bool,
}

impl BiometricAuthOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_biometric_auth_options_t) -> Self {
        Self {
            title: if raw.title.is_null() { None } else { Some(CStr::from_ptr(raw.title).to_string_lossy().into_owned()) },
            subtitle: if raw.subtitle.is_null() { None } else { Some(CStr::from_ptr(raw.subtitle).to_string_lossy().into_owned()) },
            fallback_button_title: if raw.fallback_button_title.is_null() { None } else { Some(CStr::from_ptr(raw.fallback_button_title).to_string_lossy().into_owned()) },
            allow_device_credential: raw.allow_device_credential,
            is_confirmation_required: raw.is_confirmation_required,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfBiometricAuthOptions {
        let mut raw = cnativeapi::native_biometric_auth_options_t::default();
        let title_owned = self.title.as_deref().map(|v| CString::new(v).expect("interior NUL"));
        raw.title = title_owned.as_ref().map_or(std::ptr::null_mut(), |v| v.as_ptr() as *mut _);
        let subtitle_owned = self.subtitle.as_deref().map(|v| CString::new(v).expect("interior NUL"));
        raw.subtitle = subtitle_owned.as_ref().map_or(std::ptr::null_mut(), |v| v.as_ptr() as *mut _);
        let fallback_button_title_owned = self.fallback_button_title.as_deref().map(|v| CString::new(v).expect("interior NUL"));
        raw.fallback_button_title = fallback_button_title_owned.as_ref().map_or(std::ptr::null_mut(), |v| v.as_ptr() as *mut _);
        raw.allow_device_credential = self.allow_device_credential;
        raw.is_confirmation_required = self.is_confirmation_required;
        RawOfBiometricAuthOptions { raw, _owned: (title_owned, subtitle_owned, fallback_button_title_owned) }
    }
}

/// `BiometricAuthOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfBiometricAuthOptions {
    pub(crate) raw: cnativeapi::native_biometric_auth_options_t,
    _owned: (Option<CString>, Option<CString>, Option<CString>),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct BiometricAuthResult {
    pub status: BiometricAuthStatus,
    pub is_authenticated: bool,
    pub error_message: Option<String>,
}

impl BiometricAuthResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_biometric_auth_result_t) -> Self {
        Self {
            status: BiometricAuthStatus::from_raw(raw.status),
            is_authenticated: raw.is_authenticated,
            error_message: if raw.error_message.is_null() { None } else { Some(CStr::from_ptr(raw.error_message).to_string_lossy().into_owned()) },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfBiometricAuthResult {
        let mut raw = cnativeapi::native_biometric_auth_result_t::default();
        raw.status = self.status.to_raw();
        raw.is_authenticated = self.is_authenticated;
        let error_message_owned = self.error_message.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.error_message = error_message_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        RawOfBiometricAuthResult { raw, _owned: (error_message_owned, ()) }
    }
}

/// `BiometricAuthResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfBiometricAuthResult {
    pub(crate) raw: cnativeapi::native_biometric_auth_result_t,
    _owned: (Option<CString>, ()),
}

pub struct BiometricAuth;

impl BiometricAuth {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_biometric_auth_is_supported()
        }
    }

    pub fn get_availability() -> BiometricAvailability {
        unsafe {
            BiometricAvailability::from_raw(cnativeapi::native_biometric_auth_get_availability())
        }
    }

    pub fn is_device_credential_available() -> bool {
        unsafe {
            cnativeapi::native_biometric_auth_is_device_credential_available()
        }
    }

    pub fn get_available_types() -> Vec<BiometricType> {
        unsafe {
            let mut list = cnativeapi::native_biometric_auth_get_available_types();
            let mut items = Vec::new();
            if !list.values.is_null() {
                for index in 0..list.count as isize {
                    items.push(BiometricType::from_raw(*list.values.offset(index)));
                }
            }
            cnativeapi::native_biometric_type_list_free(&mut list);
            items
        }
    }

    pub fn authenticate(reason: &str, options: &BiometricAuthOptions, callback: impl Fn(BiometricAuthResult) + Send + Sync + 'static) -> BiometricAuthRequestId {
        let reason_native = CString::new(reason).expect("string argument contains interior nul byte");
        let options_raw = options.to_raw();
        unsafe extern "C" fn trampoline(arg0: *const cnativeapi::native_biometric_auth_result_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg0.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(BiometricAuthResult) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(BiometricAuthResult::from_raw(&(*arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(BiometricAuthResult) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_biometric_auth_authenticate(reason_native.as_ptr(), options_raw.raw, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(BiometricAuthResult) + Send + Sync>>))
        }
    }

    pub fn cancel_authentication(request_id: BiometricAuthRequestId) -> bool {
        unsafe {
            cnativeapi::native_biometric_auth_cancel_authentication(request_id)
        }
    }

    pub fn is_authentication_pending(request_id: BiometricAuthRequestId) -> bool {
        unsafe {
            cnativeapi::native_biometric_auth_is_authentication_pending(request_id)
        }
    }

}

