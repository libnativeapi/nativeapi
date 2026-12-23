// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum NotificationShortcutPolicy {
    RequireCreate = 0,
    RequireNoCreate = 1,
    Ignore = 2,
}

impl NotificationShortcutPolicy {
    pub(crate) fn from_raw(raw: cnativeapi::native_notification_shortcut_policy_t) -> Self {
        match raw {
            cnativeapi::NATIVE_NOTIFICATION_SHORTCUT_POLICY_REQUIRE_CREATE => Self::RequireCreate,
            cnativeapi::NATIVE_NOTIFICATION_SHORTCUT_POLICY_REQUIRE_NO_CREATE => Self::RequireNoCreate,
            cnativeapi::NATIVE_NOTIFICATION_SHORTCUT_POLICY_IGNORE => Self::Ignore,
            _ => Self::RequireCreate,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_notification_shortcut_policy_t {
        self as cnativeapi::native_notification_shortcut_policy_t
    }
}

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum NotificationCloseReason {
    Unknown = 0,
    UserCanceled = 1,
    TimedOut = 2,
}

impl NotificationCloseReason {
    pub(crate) fn from_raw(raw: cnativeapi::native_notification_close_reason_t) -> Self {
        match raw {
            cnativeapi::NATIVE_NOTIFICATION_CLOSE_REASON_UNKNOWN => Self::Unknown,
            cnativeapi::NATIVE_NOTIFICATION_CLOSE_REASON_USER_CANCELED => Self::UserCanceled,
            cnativeapi::NATIVE_NOTIFICATION_CLOSE_REASON_TIMED_OUT => Self::TimedOut,
            _ => Self::Unknown,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_notification_close_reason_t {
        self as cnativeapi::native_notification_close_reason_t
    }
}

/// One `NotificationEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum NotificationEvent {
    Activated { argument: Option<String> },
    Shown { tag: Option<String> },
    Closed { tag: Option<String>, reason: NotificationCloseReason },
    Failed { tag: Option<String>, message: Option<String> },
}

impl NotificationEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_notification_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_NOTIFICATION_EVENT_TYPE_ACTIVATED => Self::Activated { argument: if raw.data.activated.argument.is_null() { None } else { Some(CStr::from_ptr(raw.data.activated.argument).to_string_lossy().into_owned()) } },
            cnativeapi::NATIVE_NOTIFICATION_EVENT_TYPE_SHOWN => Self::Shown { tag: if raw.data.shown.tag.is_null() { None } else { Some(CStr::from_ptr(raw.data.shown.tag).to_string_lossy().into_owned()) } },
            cnativeapi::NATIVE_NOTIFICATION_EVENT_TYPE_CLOSED => Self::Closed { tag: if raw.data.closed.tag.is_null() { None } else { Some(CStr::from_ptr(raw.data.closed.tag).to_string_lossy().into_owned()) }, reason: NotificationCloseReason::from_raw(raw.data.closed.reason) },
            cnativeapi::NATIVE_NOTIFICATION_EVENT_TYPE_FAILED => Self::Failed { tag: if raw.data.failed.tag.is_null() { None } else { Some(CStr::from_ptr(raw.data.failed.tag).to_string_lossy().into_owned()) }, message: if raw.data.failed.message.is_null() { None } else { Some(CStr::from_ptr(raw.data.failed.message).to_string_lossy().into_owned()) } },
            _ => return None,
        })
    }
}

pub struct NotificationManager;

impl NotificationManager {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_notification_manager_is_supported()
        }
    }

    pub fn initialize() -> bool {
        unsafe {
            cnativeapi::native_notification_manager_initialize()
        }
    }

    pub fn initialize_for_app(app_name: &str, shortcut_policy: NotificationShortcutPolicy) -> bool {
        let app_name_native = CString::new(app_name).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_notification_manager_initialize_for_app(app_name_native.as_ptr(), shortcut_policy.to_raw())
        }
    }

    pub fn shutdown() {
        unsafe {
            cnativeapi::native_notification_manager_shutdown();
        }
    }

    pub fn show(title: &str, message: &str, tag: &str, button_label: &str) -> bool {
        let title_native = CString::new(title).expect("string argument contains interior nul byte");
        let message_native = CString::new(message).expect("string argument contains interior nul byte");
        let tag_native = CString::new(tag).expect("string argument contains interior nul byte");
        let button_label_native = CString::new(button_label).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_notification_manager_show(title_native.as_ptr(), message_native.as_ptr(), tag_native.as_ptr(), button_label_native.as_ptr())
        }
    }

    pub fn show_local(tag: &str, title: &str, subtitle: &str, message: &str, is_silent: bool, actions: &[String]) -> bool {
        let tag_native = CString::new(tag).expect("string argument contains interior nul byte");
        let title_native = CString::new(title).expect("string argument contains interior nul byte");
        let subtitle_native = CString::new(subtitle).expect("string argument contains interior nul byte");
        let message_native = CString::new(message).expect("string argument contains interior nul byte");
        let actions_owned: Vec<CString> = actions
            .iter()
            .map(|value| CString::new(value.as_str()).unwrap_or_default())
            .collect();
        let mut actions_ptrs: Vec<*mut std::os::raw::c_char> =
            actions_owned.iter().map(|value| value.as_ptr() as *mut _).collect();
        let actions_native = cnativeapi::native_string_list_t {
            items: actions_ptrs.as_mut_ptr(),
            count: actions_ptrs.len() as std::os::raw::c_long,
        };
        unsafe {
            cnativeapi::native_notification_manager_show_local(tag_native.as_ptr(), title_native.as_ptr(), subtitle_native.as_ptr(), message_native.as_ptr(), is_silent, actions_native)
        }
    }

    pub fn remove(tag: &str) -> bool {
        let tag_native = CString::new(tag).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_notification_manager_remove(tag_native.as_ptr())
        }
    }

    pub fn get_last_error() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_notification_manager_get_last_error();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    /// Registers `callback` for every `NotificationEvent` this `NotificationManager` emits.
    ///
    /// The closure is dropped on the main thread once the listener is removed
    /// or its emitter destroyed.
    pub fn add_listener(callback: impl Fn(&NotificationEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_notification_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() {
                return;
            }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let callback = &*(user_data as *const Box<dyn Fn(&NotificationEvent) + Send + Sync>);
                if let Some(event) = NotificationEvent::from_raw(&*event) {
                    callback(&event);
                }
            }));
        }
        let boxed: Box<Box<dyn Fn(&NotificationEvent) + Send + Sync>> = Box::new(Box::new(callback));
        let user_data = Box::into_raw(boxed) as *mut std::ffi::c_void;
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut Box<dyn Fn(&NotificationEvent) + Send + Sync>));
                }));
            }
        }
        unsafe { cnativeapi::native_notification_manager_add_listener(Some(trampoline), user_data, Some(release)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool {
        unsafe { cnativeapi::native_notification_manager_remove_listener(listener_id) }
    }

}

