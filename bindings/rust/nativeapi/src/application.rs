// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::event_request::{EventRequest, EventRequestRef};
use crate::image::Image;
use crate::menu::Menu;
use crate::window::{Brightness, Window};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_enum!(LogLevel, cnativeapi::native_log_level_t, Off, Off => NATIVE_LOG_LEVEL_OFF = 0, Error => NATIVE_LOG_LEVEL_ERROR = 1, Warning => NATIVE_LOG_LEVEL_WARNING = 2, Info => NATIVE_LOG_LEVEL_INFO = 3, Debug => NATIVE_LOG_LEVEL_DEBUG = 4, Trace => NATIVE_LOG_LEVEL_TRACE = 5);

define_enum!(SystemShutdownReason, cnativeapi::native_system_shutdown_reason_t, Unknown, Unknown => NATIVE_SYSTEM_SHUTDOWN_REASON_UNKNOWN = 0, Shutdown => NATIVE_SYSTEM_SHUTDOWN_REASON_SHUTDOWN = 1, Logoff => NATIVE_SYSTEM_SHUTDOWN_REASON_LOGOFF = 2);

define_enum!(SystemSessionChangeReason, cnativeapi::native_system_session_change_reason_t, Unknown, Unknown => NATIVE_SYSTEM_SESSION_CHANGE_REASON_UNKNOWN = 0, ConsoleConnect => NATIVE_SYSTEM_SESSION_CHANGE_REASON_CONSOLE_CONNECT = 1, ConsoleDisconnect => NATIVE_SYSTEM_SESSION_CHANGE_REASON_CONSOLE_DISCONNECT = 2, RemoteConnect => NATIVE_SYSTEM_SESSION_CHANGE_REASON_REMOTE_CONNECT = 3, RemoteDisconnect => NATIVE_SYSTEM_SESSION_CHANGE_REASON_REMOTE_DISCONNECT = 4, SessionLogon => NATIVE_SYSTEM_SESSION_CHANGE_REASON_SESSION_LOGON = 5, SessionLogoff => NATIVE_SYSTEM_SESSION_CHANGE_REASON_SESSION_LOGOFF = 6, SessionLock => NATIVE_SYSTEM_SESSION_CHANGE_REASON_SESSION_LOCK = 7, SessionUnlock => NATIVE_SYSTEM_SESSION_CHANGE_REASON_SESSION_UNLOCK = 8, RemoteControl => NATIVE_SYSTEM_SESSION_CHANGE_REASON_REMOTE_CONTROL = 9);

define_enum!(ApplicationLifecyclePhase, cnativeapi::native_application_lifecycle_phase_t, Active, Active => NATIVE_APPLICATION_LIFECYCLE_PHASE_ACTIVE = 0, Inactive => NATIVE_APPLICATION_LIFECYCLE_PHASE_INACTIVE = 1, Background => NATIVE_APPLICATION_LIFECYCLE_PHASE_BACKGROUND = 2);

define_enum!(MemoryPressureLevel, cnativeapi::native_memory_pressure_level_t, Moderate, Moderate => NATIVE_MEMORY_PRESSURE_LEVEL_MODERATE = 0, Low => NATIVE_MEMORY_PRESSURE_LEVEL_LOW = 1, Critical => NATIVE_MEMORY_PRESSURE_LEVEL_CRITICAL = 2);

#[derive(Debug)]
pub struct ApplicationMetadata {
    pub identifier: Option<String>,
    pub name: Option<String>,
    pub icon: Option<Image>,
}

impl ApplicationMetadata {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_application_metadata_t) -> Self {
        Self {
            identifier: if raw.identifier.is_null() { None } else { Some(CStr::from_ptr(raw.identifier).to_string_lossy().into_owned()) },
            name: if raw.name.is_null() { None } else { Some(CStr::from_ptr(raw.name).to_string_lossy().into_owned()) },
            icon: Image::from_raw(cnativeapi::native_handle_retain(raw.icon)),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfApplicationMetadata {
        let mut raw = cnativeapi::native_application_metadata_t::default();
        let identifier_owned = self.identifier.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.identifier = identifier_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let name_owned = self.name.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.name = name_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.icon = self.icon.as_ref().map_or(0, |v| v.as_raw());
        RawOfApplicationMetadata { raw, _owned: (identifier_owned, name_owned) }
    }
}

/// `ApplicationMetadata` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfApplicationMetadata {
    pub(crate) raw: cnativeapi::native_application_metadata_t,
    _owned: (Option<CString>, Option<CString>),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct FrontmostApplication {
    pub process_id: std::os::raw::c_ulong,
    pub identifier: Option<String>,
    pub name: Option<String>,
}

impl FrontmostApplication {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_frontmost_application_t) -> Self {
        Self {
            process_id: raw.process_id,
            identifier: if raw.identifier.is_null() { None } else { Some(CStr::from_ptr(raw.identifier).to_string_lossy().into_owned()) },
            name: if raw.name.is_null() { None } else { Some(CStr::from_ptr(raw.name).to_string_lossy().into_owned()) },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfFrontmostApplication {
        let mut raw = cnativeapi::native_frontmost_application_t::default();
        raw.process_id = self.process_id;
        let identifier_owned = self.identifier.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.identifier = identifier_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let name_owned = self.name.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.name = name_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        RawOfFrontmostApplication { raw, _owned: (identifier_owned, name_owned) }
    }
}

/// `FrontmostApplication` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfFrontmostApplication {
    pub(crate) raw: cnativeapi::native_frontmost_application_t,
    _owned: (Option<CString>, Option<CString>),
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
    RunningApplicationLaunched { application: RunningApplicationRef },
    RunningApplicationTerminated { application: RunningApplicationRef },
    LifecyclePhaseChanged { phase: ApplicationLifecyclePhase },
    MemoryWarning { level: MemoryPressureLevel },
    LocaleChanged { locale: Option<String> },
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
            cnativeapi::NATIVE_APPLICATION_EVENT_TYPE_RUNNING_APPLICATION_LAUNCHED => Self::RunningApplicationLaunched { application: RunningApplicationRef::from_raw(raw.data.running_application_launched.application) },
            cnativeapi::NATIVE_APPLICATION_EVENT_TYPE_RUNNING_APPLICATION_TERMINATED => Self::RunningApplicationTerminated { application: RunningApplicationRef::from_raw(raw.data.running_application_terminated.application) },
            cnativeapi::NATIVE_APPLICATION_EVENT_TYPE_LIFECYCLE_PHASE_CHANGED => Self::LifecyclePhaseChanged { phase: ApplicationLifecyclePhase::from_raw(raw.data.lifecycle_phase_changed.phase) },
            cnativeapi::NATIVE_APPLICATION_EVENT_TYPE_MEMORY_WARNING => Self::MemoryWarning { level: MemoryPressureLevel::from_raw(raw.data.memory_warning.level) },
            cnativeapi::NATIVE_APPLICATION_EVENT_TYPE_LOCALE_CHANGED => Self::LocaleChanged { locale: if raw.data.locale_changed.locale.is_null() { None } else { Some(CStr::from_ptr(raw.data.locale_changed.locale).to_string_lossy().into_owned()) } },
            _ => return None,
        })
    }
}

define_handle!(RunningApplication, RunningApplicationRef, cnativeapi::native_running_application_t, native_running_application_free);

impl RunningApplication {
    pub fn process_id(&self) -> std::os::raw::c_ulong {
        unsafe {
            cnativeapi::native_running_application_get_process_id(self.handle)
        }
    }

    pub fn identifier(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_running_application_get_identifier(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn name(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_running_application_get_name(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn icon(&self) -> Option<Image> {
        unsafe {
            Image::from_raw(cnativeapi::native_running_application_get_icon(self.handle))
        }
    }

    pub fn is_frontmost(&self) -> bool {
        unsafe {
            cnativeapi::native_running_application_is_frontmost(self.handle)
        }
    }

}

pub struct Application;

impl Application {
    pub fn get_environment_value(name: &str) -> Option<String> {
        let name_native = CString::new(name).expect("string argument contains interior nul byte");
        unsafe {
            let ptr = cnativeapi::native_application_get_environment_value(name_native.as_ptr());
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_identifier(identifier: &str) -> bool {
        if identifier.contains('\0') { return false; }
        let identifier_native = CString::new(identifier).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_application_set_identifier(identifier_native.as_ptr())
        }
    }

    pub fn get_identifier() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_application_get_identifier();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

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

    pub fn set_icon_image(image: Option<&Image>) -> bool {
        unsafe {
            cnativeapi::native_application_set_icon_image(image.map_or(0, |value| value.as_raw()))
        }
    }

    pub fn reset_icon() -> bool {
        unsafe {
            cnativeapi::native_application_reset_icon()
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

    pub fn get_lifecycle_phase() -> ApplicationLifecyclePhase {
        unsafe {
            ApplicationLifecyclePhase::from_raw(cnativeapi::native_application_get_lifecycle_phase())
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

    pub fn get_badge_label() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_application_get_badge_label();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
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

    pub fn get_system_locale() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_application_get_system_locale();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn get_preferred_languages() -> Vec<String> {
        unsafe {
            let mut list = cnativeapi::native_application_get_preferred_languages();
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

    pub fn get_frontmost_application() -> FrontmostApplication {
        unsafe {
            let mut raw = cnativeapi::native_application_get_frontmost_application();
            let result = FrontmostApplication::from_raw(&raw);
            cnativeapi::native_frontmost_application_free(&mut raw);
            result
        }
    }

    pub fn get_running_applications() -> Vec<RunningApplication> {
        unsafe {
            let mut list = cnativeapi::native_application_get_running_applications();
            let mut items = Vec::new();
            if !list.running_applications.is_null() {
                for index in 0..list.count as isize {
                    if let Some(item) = RunningApplication::from_raw(*list.running_applications.offset(index)) {
                        items.push(item);
                    }
                }
            }
            // Handles are now owned by `items`; drop just the array.
            cnativeapi::native_running_application_list_release(&mut list);
            items
        }
    }

    pub fn resolve_app_metadata(identifier_or_path: &str) -> ApplicationMetadata {
        let identifier_or_path_native = CString::new(identifier_or_path).expect("string argument contains interior nul byte");
        unsafe {
            let mut raw = cnativeapi::native_application_resolve_app_metadata(identifier_or_path_native.as_ptr());
            let result = ApplicationMetadata::from_raw(&raw);
            cnativeapi::native_application_metadata_free(&mut raw);
            result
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
    pub fn add_listener(callback: impl Fn(&ApplicationEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_application_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&ApplicationEvent) + Send + Sync>); if let Some(ev) = ApplicationEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&ApplicationEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_application_add_listener(Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&ApplicationEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_application_remove_listener(listener_id) } }

}

