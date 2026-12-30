// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::geometry::Point;
use crate::window::{Window, WindowEvent, WindowId};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

pub struct WindowManager;

impl WindowManager {
    pub fn get(id: WindowId) -> Option<Window> {
        unsafe {
            Window::from_raw(cnativeapi::native_window_manager_get(id))
        }
    }

    pub fn get_all() -> Vec<Window> {
        unsafe {
            let mut list = cnativeapi::native_window_manager_get_all();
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

    pub fn get_current() -> Option<Window> {
        unsafe {
            Window::from_raw(cnativeapi::native_window_manager_get_current())
        }
    }

    pub fn get_focused() -> Option<Window> {
        unsafe {
            Window::from_raw(cnativeapi::native_window_manager_get_focused())
        }
    }

    pub fn get_key_window() -> Option<Window> {
        unsafe {
            Window::from_raw(cnativeapi::native_window_manager_get_key_window())
        }
    }

    pub fn get_main_window() -> Option<Window> {
        unsafe {
            Window::from_raw(cnativeapi::native_window_manager_get_main_window())
        }
    }

    pub fn get_window_at_point(point: &Point, excluded_window_id: WindowId) -> Option<Window> {
        let point_raw = point.to_raw();
        unsafe {
            Window::from_raw(cnativeapi::native_window_manager_get_window_at_point(point_raw.raw, excluded_window_id))
        }
    }

    pub fn set_will_show_hook(hook: Option<Box<dyn Fn(u32) + Send + Sync>>) {
        unsafe extern "C" fn trampoline(arg0: u32, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(u32) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let hook_user_data = hook.map(|v| crate::support::box_user_data::<std::sync::Arc<dyn Fn(u32) + Send + Sync>>(std::sync::Arc::from(v))).unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_window_manager_set_will_show_hook(if hook_user_data.is_null() { None } else { Some(trampoline) }, hook_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(u32) + Send + Sync>>));
        }
    }

    pub fn set_will_hide_hook(hook: Option<Box<dyn Fn(u32) + Send + Sync>>) {
        unsafe extern "C" fn trampoline(arg0: u32, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(u32) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let hook_user_data = hook.map(|v| crate::support::box_user_data::<std::sync::Arc<dyn Fn(u32) + Send + Sync>>(std::sync::Arc::from(v))).unwrap_or(std::ptr::null_mut());
        unsafe {
            cnativeapi::native_window_manager_set_will_hide_hook(if hook_user_data.is_null() { None } else { Some(trampoline) }, hook_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(u32) + Send + Sync>>));
        }
    }

    pub fn has_will_show_hook() -> bool {
        unsafe {
            cnativeapi::native_window_manager_has_will_show_hook()
        }
    }

    pub fn has_will_hide_hook() -> bool {
        unsafe {
            cnativeapi::native_window_manager_has_will_hide_hook()
        }
    }

    pub fn handle_will_show(id: WindowId) {
        unsafe {
            cnativeapi::native_window_manager_handle_will_show(id);
        }
    }

    pub fn handle_will_hide(id: WindowId) {
        unsafe {
            cnativeapi::native_window_manager_handle_will_hide(id);
        }
    }

    pub fn call_original_show(id: WindowId) -> bool {
        unsafe {
            cnativeapi::native_window_manager_call_original_show(id)
        }
    }

    pub fn call_original_hide(id: WindowId) -> bool {
        unsafe {
            cnativeapi::native_window_manager_call_original_hide(id)
        }
    }

    /// Registers `callback` for every `WindowEvent` this `WindowManager` emits.
    pub fn add_listener(callback: impl Fn(&WindowEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_window_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&WindowEvent) + Send + Sync>); if let Some(ev) = WindowEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&WindowEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_window_manager_add_listener(Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&WindowEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_window_manager_remove_listener(listener_id) } }

}

