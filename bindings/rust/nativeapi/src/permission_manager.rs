// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

define_enum!(Permission, cnativeapi::native_permission_t, Unknown, Unknown => NATIVE_PERMISSION_UNKNOWN = 0, Camera => NATIVE_PERMISSION_CAMERA = 1, Microphone => NATIVE_PERMISSION_MICROPHONE = 2, PhotosRead => NATIVE_PERMISSION_PHOTOS_READ = 3, PhotosAdd => NATIVE_PERMISSION_PHOTOS_ADD = 4, AudioMediaRead => NATIVE_PERMISSION_AUDIO_MEDIA_READ = 5, LocationWhenInUse => NATIVE_PERMISSION_LOCATION_WHEN_IN_USE = 6, LocationAlways => NATIVE_PERMISSION_LOCATION_ALWAYS = 7, LocationCoarse => NATIVE_PERMISSION_LOCATION_COARSE = 8, Notifications => NATIVE_PERMISSION_NOTIFICATIONS = 9, Bluetooth => NATIVE_PERMISSION_BLUETOOTH = 10, Contacts => NATIVE_PERMISSION_CONTACTS = 11, Calendar => NATIVE_PERMISSION_CALENDAR = 12, Reminders => NATIVE_PERMISSION_REMINDERS = 13, Sensors => NATIVE_PERMISSION_SENSORS = 14, PasteboardRead => NATIVE_PERMISSION_PASTEBOARD_READ = 15);

define_enum!(PermissionStatus, cnativeapi::native_permission_status_t, NotDetermined, NotDetermined => NATIVE_PERMISSION_STATUS_NOT_DETERMINED = 0, Granted => NATIVE_PERMISSION_STATUS_GRANTED = 1, Limited => NATIVE_PERMISSION_STATUS_LIMITED = 2, Denied => NATIVE_PERMISSION_STATUS_DENIED = 3, PermanentlyDenied => NATIVE_PERMISSION_STATUS_PERMANENTLY_DENIED = 4, Restricted => NATIVE_PERMISSION_STATUS_RESTRICTED = 5);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PermissionRequestItem {
    pub permission: Permission,
}

impl PermissionRequestItem {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_permission_request_item_t) -> Self {
        Self {
            permission: Permission::from_raw(raw.permission),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfPermissionRequestItem {
        let mut raw = cnativeapi::native_permission_request_item_t::default();
        raw.permission = self.permission.to_raw();
        RawOfPermissionRequestItem { raw, _owned: () }
    }
}

/// `PermissionRequestItem` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfPermissionRequestItem {
    pub(crate) raw: cnativeapi::native_permission_request_item_t,
    _owned: (),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PermissionResult {
    pub permission: Permission,
    pub status: PermissionStatus,
    pub error_message: Option<String>,
}

impl PermissionResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_permission_result_t) -> Self {
        Self {
            permission: Permission::from_raw(raw.permission),
            status: PermissionStatus::from_raw(raw.status),
            error_message: if raw.error_message.is_null() { None } else { Some(CStr::from_ptr(raw.error_message).to_string_lossy().into_owned()) },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfPermissionResult {
        let mut raw = cnativeapi::native_permission_result_t::default();
        raw.permission = self.permission.to_raw();
        raw.status = self.status.to_raw();
        let error_message_owned = self.error_message.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.error_message = error_message_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        RawOfPermissionResult { raw, _owned: (error_message_owned, ()) }
    }
}

/// `PermissionResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfPermissionResult {
    pub(crate) raw: cnativeapi::native_permission_result_t,
    _owned: (Option<CString>, ()),
}

define_handle!(PermissionBatchResult, PermissionBatchResultRef, cnativeapi::native_permission_batch_result_t, native_permission_batch_result_free);

impl PermissionBatchResult {
    pub fn permissions(&self) -> Vec<Permission> {
        unsafe {
            let mut list = cnativeapi::native_permission_batch_result_get_permissions(self.handle);
            let mut items = Vec::new();
            if !list.values.is_null() {
                for index in 0..list.count as isize {
                    items.push(Permission::from_raw(*list.values.offset(index)));
                }
            }
            cnativeapi::native_permission_list_free(&mut list);
            items
        }
    }

    pub fn statuses(&self) -> Vec<PermissionStatus> {
        unsafe {
            let mut list = cnativeapi::native_permission_batch_result_get_statuses(self.handle);
            let mut items = Vec::new();
            if !list.values.is_null() {
                for index in 0..list.count as isize {
                    items.push(PermissionStatus::from_raw(*list.values.offset(index)));
                }
            }
            cnativeapi::native_permission_status_list_free(&mut list);
            items
        }
    }

    pub fn get_status_for(&self, permission: Permission) -> PermissionStatus {
        unsafe {
            PermissionStatus::from_raw(cnativeapi::native_permission_batch_result_get_status_for(self.handle, permission.to_raw()))
        }
    }

    pub fn is_all_granted(&self) -> bool {
        unsafe {
            cnativeapi::native_permission_batch_result_is_all_granted(self.handle)
        }
    }

    pub fn error_message(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_permission_batch_result_get_error_message(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

}

pub struct PermissionManager;

impl PermissionManager {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_permission_manager_is_supported()
        }
    }

    pub fn is_permission_supported(permission: Permission) -> bool {
        unsafe {
            cnativeapi::native_permission_manager_is_permission_supported(permission.to_raw())
        }
    }

    pub fn get_status(permission: Permission) -> PermissionStatus {
        unsafe {
            PermissionStatus::from_raw(cnativeapi::native_permission_manager_get_status(permission.to_raw()))
        }
    }

    pub fn is_rationale_recommended(permission: Permission) -> bool {
        unsafe {
            cnativeapi::native_permission_manager_is_rationale_recommended(permission.to_raw())
        }
    }

    pub fn request(permission: Permission, callback: impl Fn(PermissionResult) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: *const cnativeapi::native_permission_result_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg0.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(PermissionResult) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(PermissionResult::from_raw(&(*arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(PermissionResult) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_permission_manager_request(permission.to_raw(), Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(PermissionResult) + Send + Sync>>));
        }
    }

    pub fn request_multiple(items: &[PermissionRequestItem], callback: impl Fn(Option<PermissionBatchResult>) + Send + Sync + 'static) {
        let items_owned: Vec<_> = items.iter().map(|value| value.to_raw()).collect();
        let items_raw: Vec<_> = items_owned.iter().map(|value| value.raw).collect();
        unsafe extern "C" fn trampoline(arg0: u64, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(Option<PermissionBatchResult>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(PermissionBatchResult::from_raw(cnativeapi::native_handle_retain(arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(Option<PermissionBatchResult>) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_permission_manager_request_multiple(if items_raw.is_empty() { std::ptr::null() } else { items_raw.as_ptr() }, items_raw.len(), Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(Option<PermissionBatchResult>) + Send + Sync>>));
        }
    }

    pub fn open_app_settings_async(callback: impl Fn(bool) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: bool, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_permission_manager_open_app_settings_async(Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>));
        }
    }

}

