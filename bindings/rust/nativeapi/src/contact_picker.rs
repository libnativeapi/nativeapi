// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

define_enum!(ContactPickStatus, cnativeapi::native_contact_pick_status_t, Ok, Ok => NATIVE_CONTACT_PICK_STATUS_OK = 0, Cancelled => NATIVE_CONTACT_PICK_STATUS_CANCELLED = 1, Failed => NATIVE_CONTACT_PICK_STATUS_FAILED = 2, Unsupported => NATIVE_CONTACT_PICK_STATUS_UNSUPPORTED = 3);

define_handle!(PickedContact, PickedContactRef, cnativeapi::native_picked_contact_t, native_picked_contact_free);

impl PickedContact {
    pub fn identifier(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_picked_contact_get_identifier(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn display_name(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_picked_contact_get_display_name(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn phone_numbers(&self) -> Vec<String> {
        unsafe {
            let mut list = cnativeapi::native_picked_contact_get_phone_numbers(self.handle);
            let mut items = Vec::new();
            if !list.items.is_null() {
                for index in 0..list.count as isize {
                    let ptr = *list.items.offset(index);
                    items.push(if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() });
                }
            }
            cnativeapi::native_string_list_free(&mut list);
            items
        }
    }

    pub fn emails(&self) -> Vec<String> {
        unsafe {
            let mut list = cnativeapi::native_picked_contact_get_emails(self.handle);
            let mut items = Vec::new();
            if !list.items.is_null() {
                for index in 0..list.count as isize {
                    let ptr = *list.items.offset(index);
                    items.push(if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() });
                }
            }
            cnativeapi::native_string_list_free(&mut list);
            items
        }
    }

}

define_handle!(ContactPickSession, ContactPickSessionRef, cnativeapi::native_contact_pick_session_t, native_contact_pick_session_free);

impl ContactPickSession {
    pub fn status(&self) -> ContactPickStatus {
        unsafe {
            ContactPickStatus::from_raw(cnativeapi::native_contact_pick_session_get_status(self.handle))
        }
    }

    pub fn error_message(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_contact_pick_session_get_error_message(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn contacts(&self) -> Vec<PickedContact> {
        unsafe {
            let mut list = cnativeapi::native_contact_pick_session_get_contacts(self.handle);
            let mut items = Vec::new();
            if !list.picked_contacts.is_null() {
                for index in 0..list.count as isize {
                    if let Some(item) = PickedContact::from_raw(*list.picked_contacts.offset(index)) {
                        items.push(item);
                    }
                }
            }
            // Handles are now owned by `items`; drop just the array.
            cnativeapi::native_picked_contact_list_release(&mut list);
            items
        }
    }

}

pub struct ContactPicker;

impl ContactPicker {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_contact_picker_is_supported()
        }
    }

    pub fn pick_contacts(allow_multiple: bool, callback: impl Fn(Option<ContactPickSession>) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: u64, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(Option<ContactPickSession>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(ContactPickSession::from_raw(cnativeapi::native_handle_retain(arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(Option<ContactPickSession>) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_contact_picker_pick_contacts(allow_multiple, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(Option<ContactPickSession>) + Send + Sync>>));
        }
    }

}

