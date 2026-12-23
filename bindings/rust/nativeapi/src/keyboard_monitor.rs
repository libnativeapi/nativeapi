// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::keyboard::KeyboardEvent;

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_handle!(KeyboardMonitor, KeyboardMonitorRef, cnativeapi::native_keyboard_monitor_t, native_keyboard_monitor_free);

impl KeyboardMonitor {
    /// Creates a new `KeyboardMonitor`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_keyboard_monitor_create())
        }
    }

    pub fn start(&self) {
        unsafe {
            cnativeapi::native_keyboard_monitor_start(self.handle);
        }
    }

    pub fn stop(&self) {
        unsafe {
            cnativeapi::native_keyboard_monitor_stop(self.handle);
        }
    }

    pub fn is_monitoring(&self) -> bool {
        unsafe {
            cnativeapi::native_keyboard_monitor_is_monitoring(self.handle)
        }
    }

    /// Registers `callback` for every `KeyboardEvent` this `KeyboardMonitor` emits.
    pub fn add_listener(&self, callback: impl Fn(&KeyboardEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_keyboard_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&KeyboardEvent) + Send + Sync>); if let Some(ev) = KeyboardEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&KeyboardEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_keyboard_monitor_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&KeyboardEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_keyboard_monitor_remove_listener(self.handle, listener_id) } }

}

