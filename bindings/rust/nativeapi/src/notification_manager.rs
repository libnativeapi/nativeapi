// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_enum!(NotificationShortcutPolicy, cnativeapi::native_notification_shortcut_policy_t, RequireCreate, RequireCreate => NATIVE_NOTIFICATION_SHORTCUT_POLICY_REQUIRE_CREATE = 0, RequireNoCreate => NATIVE_NOTIFICATION_SHORTCUT_POLICY_REQUIRE_NO_CREATE = 1, Ignore => NATIVE_NOTIFICATION_SHORTCUT_POLICY_IGNORE = 2);

define_enum!(NotificationCloseReason, cnativeapi::native_notification_close_reason_t, Unknown, Unknown => NATIVE_NOTIFICATION_CLOSE_REASON_UNKNOWN = 0, UserCanceled => NATIVE_NOTIFICATION_CLOSE_REASON_USER_CANCELED = 1, TimedOut => NATIVE_NOTIFICATION_CLOSE_REASON_TIMED_OUT = 2);

define_enum!(NotificationPermissionStatus, cnativeapi::native_notification_permission_status_t, NotDetermined, NotDetermined => NATIVE_NOTIFICATION_PERMISSION_STATUS_NOT_DETERMINED = 0, Granted => NATIVE_NOTIFICATION_PERMISSION_STATUS_GRANTED = 1, Denied => NATIVE_NOTIFICATION_PERMISSION_STATUS_DENIED = 2, PermanentlyDenied => NATIVE_NOTIFICATION_PERMISSION_STATUS_PERMANENTLY_DENIED = 3, Provisional => NATIVE_NOTIFICATION_PERMISSION_STATUS_PROVISIONAL = 4, Unsupported => NATIVE_NOTIFICATION_PERMISSION_STATUS_UNSUPPORTED = 5);

define_enum!(NotificationImportance, cnativeapi::native_notification_importance_t, Default, Default => NATIVE_NOTIFICATION_IMPORTANCE_DEFAULT = 0, Min => NATIVE_NOTIFICATION_IMPORTANCE_MIN = 1, Low => NATIVE_NOTIFICATION_IMPORTANCE_LOW = 2, High => NATIVE_NOTIFICATION_IMPORTANCE_HIGH = 3);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct NotificationPermissionOptions {
    pub allow_alert: bool,
    pub allow_sound: bool,
    pub allow_badge: bool,
    pub allow_provisional: bool,
}

impl NotificationPermissionOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_notification_permission_options_t) -> Self {
        Self {
            allow_alert: raw.allow_alert,
            allow_sound: raw.allow_sound,
            allow_badge: raw.allow_badge,
            allow_provisional: raw.allow_provisional,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfNotificationPermissionOptions {
        let mut raw = cnativeapi::native_notification_permission_options_t::default();
        raw.allow_alert = self.allow_alert;
        raw.allow_sound = self.allow_sound;
        raw.allow_badge = self.allow_badge;
        raw.allow_provisional = self.allow_provisional;
        RawOfNotificationPermissionOptions { raw, _owned: () }
    }
}

/// `NotificationPermissionOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfNotificationPermissionOptions {
    pub(crate) raw: cnativeapi::native_notification_permission_options_t,
    _owned: (),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct NotificationPermissionResult {
    pub status: NotificationPermissionStatus,
}

impl NotificationPermissionResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_notification_permission_result_t) -> Self {
        Self {
            status: NotificationPermissionStatus::from_raw(raw.status),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfNotificationPermissionResult {
        let mut raw = cnativeapi::native_notification_permission_result_t::default();
        raw.status = self.status.to_raw();
        RawOfNotificationPermissionResult { raw, _owned: () }
    }
}

/// `NotificationPermissionResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfNotificationPermissionResult {
    pub(crate) raw: cnativeapi::native_notification_permission_result_t,
    _owned: (),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct NotificationChannel {
    pub id: Option<String>,
    pub name: Option<String>,
    pub description: Option<String>,
    pub importance: NotificationImportance,
    pub enable_sound: bool,
    pub enable_vibration: bool,
    pub show_badge: bool,
}

impl NotificationChannel {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_notification_channel_t) -> Self {
        Self {
            id: if raw.id.is_null() { None } else { Some(CStr::from_ptr(raw.id).to_string_lossy().into_owned()) },
            name: if raw.name.is_null() { None } else { Some(CStr::from_ptr(raw.name).to_string_lossy().into_owned()) },
            description: if raw.description.is_null() { None } else { Some(CStr::from_ptr(raw.description).to_string_lossy().into_owned()) },
            importance: NotificationImportance::from_raw(raw.importance),
            enable_sound: raw.enable_sound,
            enable_vibration: raw.enable_vibration,
            show_badge: raw.show_badge,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfNotificationChannel {
        let mut raw = cnativeapi::native_notification_channel_t::default();
        let id_owned = self.id.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.id = id_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let name_owned = self.name.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.name = name_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let description_owned = self.description.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.description = description_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.importance = self.importance.to_raw();
        raw.enable_sound = self.enable_sound;
        raw.enable_vibration = self.enable_vibration;
        raw.show_badge = self.show_badge;
        RawOfNotificationChannel { raw, _owned: (id_owned, name_owned, description_owned) }
    }
}

/// `NotificationChannel` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfNotificationChannel {
    pub(crate) raw: cnativeapi::native_notification_channel_t,
    _owned: (Option<CString>, Option<CString>, Option<CString>),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct NotificationRequest {
    pub tag: Option<String>,
    pub title: Option<String>,
    pub subtitle: Option<String>,
    pub body: Option<String>,
    pub channel_id: Option<String>,
    pub payload: Option<String>,
    pub actions: Vec<String>,
    pub is_silent: bool,
    pub badge_number: i32,
    pub delay_ms: i64,
}

impl NotificationRequest {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_notification_request_t) -> Self {
        Self {
            tag: if raw.tag.is_null() { None } else { Some(CStr::from_ptr(raw.tag).to_string_lossy().into_owned()) },
            title: if raw.title.is_null() { None } else { Some(CStr::from_ptr(raw.title).to_string_lossy().into_owned()) },
            subtitle: if raw.subtitle.is_null() { None } else { Some(CStr::from_ptr(raw.subtitle).to_string_lossy().into_owned()) },
            body: if raw.body.is_null() { None } else { Some(CStr::from_ptr(raw.body).to_string_lossy().into_owned()) },
            channel_id: if raw.channel_id.is_null() { None } else { Some(CStr::from_ptr(raw.channel_id).to_string_lossy().into_owned()) },
            payload: if raw.payload.is_null() { None } else { Some(CStr::from_ptr(raw.payload).to_string_lossy().into_owned()) },
            actions: if raw.actions.items.is_null() { Vec::new() } else { (0..raw.actions.count as usize).map(|index| { let ptr = *raw.actions.items.add(index); if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() } }).collect() },
            is_silent: raw.is_silent,
            badge_number: raw.badge_number,
            delay_ms: raw.delay_ms,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfNotificationRequest {
        let mut raw = cnativeapi::native_notification_request_t::default();
        let tag_owned = self.tag.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.tag = tag_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let title_owned = self.title.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.title = title_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let subtitle_owned = self.subtitle.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.subtitle = subtitle_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let body_owned = self.body.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.body = body_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let channel_id_owned = self.channel_id.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.channel_id = channel_id_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let payload_owned = self.payload.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.payload = payload_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let actions_owned: Vec<CString> = self.actions.iter().map(|v| CString::new(v.as_str()).expect("interior NUL")).collect();
        let mut actions_items: Vec<*mut std::os::raw::c_char> = actions_owned.iter().map(|v| v.as_ptr() as *mut _).collect();
        raw.actions = cnativeapi::native_string_list_t { items: actions_items.as_mut_ptr(), count: actions_items.len() as _ };
        raw.is_silent = self.is_silent;
        raw.badge_number = self.badge_number;
        raw.delay_ms = self.delay_ms;
        RawOfNotificationRequest { raw, _owned: (tag_owned, title_owned, subtitle_owned, body_owned, channel_id_owned, payload_owned, actions_owned, actions_items) }
    }
}

/// `NotificationRequest` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfNotificationRequest {
    pub(crate) raw: cnativeapi::native_notification_request_t,
    _owned: (Option<CString>, Option<CString>, Option<CString>, Option<CString>, Option<CString>, Option<CString>, Vec<CString>, Vec<*mut std::os::raw::c_char>),
}

/// One `NotificationEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum NotificationEvent {
    Activated { argument: Option<String>, tag: Option<String>, action_index: i32, payload: Option<String> },
    Shown { tag: Option<String> },
    Closed { tag: Option<String>, reason: NotificationCloseReason },
    Failed { tag: Option<String>, message: Option<String> },
}

impl NotificationEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_notification_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_NOTIFICATION_EVENT_TYPE_ACTIVATED => Self::Activated { argument: if raw.data.activated.argument.is_null() { None } else { Some(CStr::from_ptr(raw.data.activated.argument).to_string_lossy().into_owned()) }, tag: if raw.data.activated.tag.is_null() { None } else { Some(CStr::from_ptr(raw.data.activated.tag).to_string_lossy().into_owned()) }, action_index: raw.data.activated.action_index, payload: if raw.data.activated.payload.is_null() { None } else { Some(CStr::from_ptr(raw.data.activated.payload).to_string_lossy().into_owned()) } },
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

    pub fn get_permission_status_async(callback: impl Fn(NotificationPermissionResult) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: *const cnativeapi::native_notification_permission_result_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg0.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(NotificationPermissionResult) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(NotificationPermissionResult::from_raw(&(*arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(NotificationPermissionResult) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_notification_manager_get_permission_status_async(Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(NotificationPermissionResult) + Send + Sync>>));
        }
    }

    pub fn request_permission_async(options: &NotificationPermissionOptions, callback: impl Fn(NotificationPermissionResult) + Send + Sync + 'static) {
        let options_raw = options.to_raw();
        unsafe extern "C" fn trampoline(arg0: *const cnativeapi::native_notification_permission_result_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg0.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(NotificationPermissionResult) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(NotificationPermissionResult::from_raw(&(*arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(NotificationPermissionResult) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_notification_manager_request_permission_async(options_raw.raw, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(NotificationPermissionResult) + Send + Sync>>));
        }
    }

    pub fn register_channel(channel: &NotificationChannel) -> bool {
        let channel_raw = channel.to_raw();
        unsafe {
            cnativeapi::native_notification_manager_register_channel(channel_raw.raw)
        }
    }

    pub fn post_async(request: &NotificationRequest, callback: impl Fn(bool) + Send + Sync + 'static) {
        let request_raw = request.to_raw();
        unsafe extern "C" fn trampoline(arg0: bool, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_notification_manager_post_async(request_raw.raw, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>));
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

    pub fn remove_all() -> bool {
        unsafe {
            cnativeapi::native_notification_manager_remove_all()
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
    pub fn add_listener(callback: impl Fn(&NotificationEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_notification_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&NotificationEvent) + Send + Sync>); if let Some(ev) = NotificationEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&NotificationEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_notification_manager_add_listener(Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&NotificationEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_notification_manager_remove_listener(listener_id) } }

}

