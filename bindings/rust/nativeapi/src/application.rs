// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::event_request::{EventRequest, EventRequestRef};
use crate::menu::Menu;
use crate::window::{Brightness, Window};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum LogLevel {
    Off = 0,
    Error = 1,
    Warning = 2,
    Info = 3,
    Debug = 4,
    Trace = 5,
}

impl LogLevel {
    pub(crate) fn from_raw(raw: cnativeapi::native_log_level_t) -> Self {
        match raw {
            cnativeapi::NATIVE_LOG_LEVEL_OFF => Self::Off,
            cnativeapi::NATIVE_LOG_LEVEL_ERROR => Self::Error,
            cnativeapi::NATIVE_LOG_LEVEL_WARNING => Self::Warning,
            cnativeapi::NATIVE_LOG_LEVEL_INFO => Self::Info,
            cnativeapi::NATIVE_LOG_LEVEL_DEBUG => Self::Debug,
            cnativeapi::NATIVE_LOG_LEVEL_TRACE => Self::Trace,
            _ => Self::Off,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_log_level_t {
        self as cnativeapi::native_log_level_t
    }
}

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum SystemShutdownReason {
    Unknown = 0,
    Shutdown = 1,
    Logoff = 2,
}

impl SystemShutdownReason {
    pub(crate) fn from_raw(raw: cnativeapi::native_system_shutdown_reason_t) -> Self {
        match raw {
            cnativeapi::NATIVE_SYSTEM_SHUTDOWN_REASON_UNKNOWN => Self::Unknown,
            cnativeapi::NATIVE_SYSTEM_SHUTDOWN_REASON_SHUTDOWN => Self::Shutdown,
            cnativeapi::NATIVE_SYSTEM_SHUTDOWN_REASON_LOGOFF => Self::Logoff,
            _ => Self::Unknown,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_system_shutdown_reason_t {
        self as cnativeapi::native_system_shutdown_reason_t
    }
}

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum SystemSessionChangeReason {
    Unknown = 0,
    ConsoleConnect = 1,
    ConsoleDisconnect = 2,
    RemoteConnect = 3,
    RemoteDisconnect = 4,
    SessionLogon = 5,
    SessionLogoff = 6,
    SessionLock = 7,
    SessionUnlock = 8,
    RemoteControl = 9,
}

impl SystemSessionChangeReason {
    pub(crate) fn from_raw(raw: cnativeapi::native_system_session_change_reason_t) -> Self {
        match raw {
            cnativeapi::NATIVE_SYSTEM_SESSION_CHANGE_REASON_UNKNOWN => Self::Unknown,
            cnativeapi::NATIVE_SYSTEM_SESSION_CHANGE_REASON_CONSOLE_CONNECT => Self::ConsoleConnect,
            cnativeapi::NATIVE_SYSTEM_SESSION_CHANGE_REASON_CONSOLE_DISCONNECT => Self::ConsoleDisconnect,
            cnativeapi::NATIVE_SYSTEM_SESSION_CHANGE_REASON_REMOTE_CONNECT => Self::RemoteConnect,
            cnativeapi::NATIVE_SYSTEM_SESSION_CHANGE_REASON_REMOTE_DISCONNECT => Self::RemoteDisconnect,
            cnativeapi::NATIVE_SYSTEM_SESSION_CHANGE_REASON_SESSION_LOGON => Self::SessionLogon,
            cnativeapi::NATIVE_SYSTEM_SESSION_CHANGE_REASON_SESSION_LOGOFF => Self::SessionLogoff,
            cnativeapi::NATIVE_SYSTEM_SESSION_CHANGE_REASON_SESSION_LOCK => Self::SessionLock,
            cnativeapi::NATIVE_SYSTEM_SESSION_CHANGE_REASON_SESSION_UNLOCK => Self::SessionUnlock,
            cnativeapi::NATIVE_SYSTEM_SESSION_CHANGE_REASON_REMOTE_CONTROL => Self::RemoteControl,
            _ => Self::Unknown,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_system_session_change_reason_t {
        self as cnativeapi::native_system_session_change_reason_t
    }
}

/// One `ApplicationEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum ApplicationEvent {
    Started,
    Exiting { exit_code: i32 },
    Activated,
    Deactivated,
    QuitRequested { request: EventRequestRef },
    SystemBrightnessChanged { brightness: Brightness },
    SecondInstance { arguments: Vec<String>, working_directory: Option<String> },
    Reopened { has_visible_windows: bool },
    SystemShutdown { shutdown_reason: SystemShutdownReason },
    SystemSessionChanged { session_change_reason: SystemSessionChangeReason, session_id: i32 },
}

impl ApplicationEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_application_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_APPLICATION_EVENT_TYPE_STARTED => Self::Started,
            cnativeapi::NATIVE_APPLICATION_EVENT_TYPE_EXITING => Self::Exiting { exit_code: raw.data.exiting.exit_code },
            cnativeapi::NATIVE_APPLICATION_EVENT_TYPE_ACTIVATED => Self::Activated,
            cnativeapi::NATIVE_APPLICATION_EVENT_TYPE_DEACTIVATED => Self::Deactivated,
            cnativeapi::NATIVE_APPLICATION_EVENT_TYPE_QUIT_REQUESTED => Self::QuitRequested { request: EventRequestRef::from_raw(raw.data.quit_requested.request) },
            cnativeapi::NATIVE_APPLICATION_EVENT_TYPE_SYSTEM_BRIGHTNESS_CHANGED => Self::SystemBrightnessChanged { brightness: Brightness::from_raw(raw.data.system_brightness_changed.brightness) },
            cnativeapi::NATIVE_APPLICATION_EVENT_TYPE_SECOND_INSTANCE => Self::SecondInstance { arguments: if raw.data.second_instance.arguments.items.is_null() { Vec::new() } else { (0..raw.data.second_instance.arguments.count as usize).map(|index| { let ptr = *raw.data.second_instance.arguments.items.add(index); if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() } }).collect() }, working_directory: if raw.data.second_instance.working_directory.is_null() { None } else { Some(CStr::from_ptr(raw.data.second_instance.working_directory).to_string_lossy().into_owned()) } },
            cnativeapi::NATIVE_APPLICATION_EVENT_TYPE_REOPENED => Self::Reopened { has_visible_windows: raw.data.reopened.has_visible_windows },
            cnativeapi::NATIVE_APPLICATION_EVENT_TYPE_SYSTEM_SHUTDOWN => Self::SystemShutdown { shutdown_reason: SystemShutdownReason::from_raw(raw.data.system_shutdown.shutdown_reason) },
            cnativeapi::NATIVE_APPLICATION_EVENT_TYPE_SYSTEM_SESSION_CHANGED => Self::SystemSessionChanged { session_change_reason: SystemSessionChangeReason::from_raw(raw.data.system_session_changed.session_change_reason), session_id: raw.data.system_session_changed.session_id },
            _ => return None,
        })
    }
}

pub struct Application;

impl Application {
    pub fn run() -> i32 {
        unsafe {
            cnativeapi::native_application_run()
        }
    }

    pub fn run_with_window(window: Option<&Window>) -> i32 {
        unsafe {
            cnativeapi::native_application_run_with_window(window.map_or(0, |value| value.as_raw()))
        }
    }

    pub fn quit(exit_code: i32) {
        unsafe {
            cnativeapi::native_application_quit(exit_code);
        }
    }

    pub fn is_running() -> bool {
        unsafe {
            cnativeapi::native_application_is_running()
        }
    }

    pub fn is_single_instance() -> bool {
        unsafe {
            cnativeapi::native_application_is_single_instance()
        }
    }

    pub fn request_single_instance_lock(identifier: &str, arguments: &[String]) -> bool {
        let identifier_native = CString::new(identifier).expect("string argument contains interior nul byte");
        let arguments_owned: Vec<CString> = arguments
            .iter()
            .map(|value| CString::new(value.as_str()).unwrap_or_default())
            .collect();
        let mut arguments_ptrs: Vec<*mut std::os::raw::c_char> =
            arguments_owned.iter().map(|value| value.as_ptr() as *mut _).collect();
        let arguments_native = cnativeapi::native_string_list_t {
            items: arguments_ptrs.as_mut_ptr(),
            count: arguments_ptrs.len() as std::os::raw::c_long,
        };
        unsafe {
            cnativeapi::native_application_request_single_instance_lock(identifier_native.as_ptr(), arguments_native)
        }
    }

    pub fn has_single_instance_lock() -> bool {
        unsafe {
            cnativeapi::native_application_has_single_instance_lock()
        }
    }

    pub fn release_single_instance_lock() {
        unsafe {
            cnativeapi::native_application_release_single_instance_lock();
        }
    }

    pub fn show() -> bool {
        unsafe {
            cnativeapi::native_application_show()
        }
    }

    pub fn hide() -> bool {
        unsafe {
            cnativeapi::native_application_hide()
        }
    }

    pub fn is_visible() -> bool {
        unsafe {
            cnativeapi::native_application_is_visible()
        }
    }

    pub fn set_icon(icon_path: &str) -> bool {
        let icon_path_native = CString::new(icon_path).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_application_set_icon(icon_path_native.as_ptr())
        }
    }

    pub fn set_terminate_after_last_window_closed(is_enabled: bool) -> bool {
        unsafe {
            cnativeapi::native_application_set_terminate_after_last_window_closed(is_enabled)
        }
    }

    pub fn should_terminate_after_last_window_closed() -> bool {
        unsafe {
            cnativeapi::native_application_should_terminate_after_last_window_closed()
        }
    }

    pub fn is_active() -> bool {
        unsafe {
            cnativeapi::native_application_is_active()
        }
    }

    pub fn deactivate() -> bool {
        unsafe {
            cnativeapi::native_application_deactivate()
        }
    }

    pub fn set_dock_icon_visible(visible: bool) -> bool {
        unsafe {
            cnativeapi::native_application_set_dock_icon_visible(visible)
        }
    }

    pub fn set_progress_bar(progress: f64) -> bool {
        unsafe {
            cnativeapi::native_application_set_progress_bar(progress)
        }
    }

    pub fn set_badge_label(label: &str) -> bool {
        let label_native = CString::new(label).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_application_set_badge_label(label_native.as_ptr())
        }
    }

    pub fn set_brightness(brightness: Brightness) -> bool {
        unsafe {
            cnativeapi::native_application_set_brightness(brightness.to_raw())
        }
    }

    pub fn get_system_brightness() -> Brightness {
        unsafe {
            Brightness::from_raw(cnativeapi::native_application_get_system_brightness())
        }
    }

    pub fn set_menu_bar(menu: Option<&Menu>) -> bool {
        unsafe {
            cnativeapi::native_application_set_menu_bar(menu.map_or(0, |value| value.as_raw()))
        }
    }

    pub fn get_primary_window() -> Option<Window> {
        unsafe {
            Window::from_raw(cnativeapi::native_application_get_primary_window())
        }
    }

    pub fn set_primary_window(window: Option<&Window>) {
        unsafe {
            cnativeapi::native_application_set_primary_window(window.map_or(0, |value| value.as_raw()));
        }
    }

    pub fn get_all_windows() -> Vec<Window> {
        unsafe {
            let mut list = cnativeapi::native_application_get_all_windows();
            let mut items = Vec::new();
            if !list.windows.is_null() {
                for index in 0..list.count as isize {
                    if let Some(item) = Window::from_raw(*list.windows.offset(index)) {
                        items.push(item);
                    }
                }
            }
            // Handles are now owned by `items`; drop just the array.
            cnativeapi::native_window_list_release(&mut list);
            items
        }
    }

    pub fn set_log_level(level: LogLevel) {
        unsafe {
            cnativeapi::native_application_set_log_level(level.to_raw());
        }
    }

    pub fn get_log_level() -> LogLevel {
        unsafe {
            LogLevel::from_raw(cnativeapi::native_application_get_log_level())
        }
    }

    pub fn set_log_file(path: &str) -> bool {
        let path_native = CString::new(path).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_application_set_log_file(path_native.as_ptr())
        }
    }

    pub fn get_log_file() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_application_get_log_file();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    /// Registers `callback` for every `ApplicationEvent` this `Application` emits.
    ///
    /// The closure is dropped on the main thread once the listener is removed
    /// or its emitter destroyed.
    pub fn add_listener(callback: impl Fn(&ApplicationEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_application_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() {
                return;
            }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let callback = &*(user_data as *const Box<dyn Fn(&ApplicationEvent) + Send + Sync>);
                if let Some(event) = ApplicationEvent::from_raw(&*event) {
                    callback(&event);
                }
            }));
        }
        let boxed: Box<Box<dyn Fn(&ApplicationEvent) + Send + Sync>> = Box::new(Box::new(callback));
        let user_data = Box::into_raw(boxed) as *mut std::ffi::c_void;
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut Box<dyn Fn(&ApplicationEvent) + Send + Sync>));
                }));
            }
        }
        unsafe { cnativeapi::native_application_add_listener(Some(trampoline), user_data, Some(release)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool {
        unsafe { cnativeapi::native_application_remove_listener(listener_id) }
    }

}

