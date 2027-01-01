// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

pub type TimerId = u32;

pub type FrameClockId = u32;

/// One `TimerEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum TimerEvent {
    Tick { timer_id: TimerId },
}

impl TimerEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_timer_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_TIMER_EVENT_TYPE_TICK => Self::Tick { timer_id: raw.timer_id },
            _ => return None,
        })
    }
}

/// One `FrameClockEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum FrameClockEvent {
    Tick { frame_clock_id: FrameClockId, frame_count: u64, delta_seconds: f64 },
}

impl FrameClockEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_frame_clock_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_FRAME_CLOCK_EVENT_TYPE_TICK => Self::Tick { frame_clock_id: raw.frame_clock_id, frame_count: raw.frame_count, delta_seconds: raw.delta_seconds },
            _ => return None,
        })
    }
}

define_handle!(Timer, TimerRef, cnativeapi::native_timer_t, native_timer_free);

impl Timer {
    /// Creates a new `Timer`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_timer_create())
        }
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_timer_is_supported()
        }
    }

    pub fn id(&self) -> TimerId {
        unsafe {
            cnativeapi::native_timer_get_id(self.handle)
        }
    }

    pub fn set_interval(&self, interval_ms: f64) {
        unsafe {
            cnativeapi::native_timer_set_interval(self.handle, interval_ms);
        }
    }

    pub fn interval(&self) -> f64 {
        unsafe {
            cnativeapi::native_timer_get_interval(self.handle)
        }
    }

    pub fn set_repeating(&self, is_repeating: bool) -> bool {
        unsafe {
            cnativeapi::native_timer_set_repeating(self.handle, is_repeating)
        }
    }

    pub fn is_repeating(&self) -> bool {
        unsafe {
            cnativeapi::native_timer_is_repeating(self.handle)
        }
    }

    pub fn start(&self) -> bool {
        unsafe {
            cnativeapi::native_timer_start(self.handle)
        }
    }

    pub fn stop(&self) -> bool {
        unsafe {
            cnativeapi::native_timer_stop(self.handle)
        }
    }

    pub fn is_active(&self) -> bool {
        unsafe {
            cnativeapi::native_timer_is_active(self.handle)
        }
    }

    /// Registers `callback` for every `TimerEvent` this `Timer` emits.
    pub fn add_listener(&self, callback: impl Fn(&TimerEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_timer_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&TimerEvent) + Send + Sync>); if let Some(ev) = TimerEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&TimerEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_timer_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&TimerEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_timer_remove_listener(self.handle, listener_id) } }

}

define_handle!(FrameClock, FrameClockRef, cnativeapi::native_frame_clock_t, native_frame_clock_free);

impl FrameClock {
    /// Creates a new `FrameClock`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_frame_clock_create())
        }
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_frame_clock_is_supported()
        }
    }

    pub fn id(&self) -> FrameClockId {
        unsafe {
            cnativeapi::native_frame_clock_get_id(self.handle)
        }
    }

    pub fn set_frame_rate(&self, frame_rate: f64) -> bool {
        unsafe {
            cnativeapi::native_frame_clock_set_frame_rate(self.handle, frame_rate)
        }
    }

    pub fn frame_rate(&self) -> f64 {
        unsafe {
            cnativeapi::native_frame_clock_get_frame_rate(self.handle)
        }
    }

    pub fn interval(&self) -> f64 {
        unsafe {
            cnativeapi::native_frame_clock_get_interval(self.handle)
        }
    }

    pub fn start(&self) -> bool {
        unsafe {
            cnativeapi::native_frame_clock_start(self.handle)
        }
    }

    pub fn stop(&self) -> bool {
        unsafe {
            cnativeapi::native_frame_clock_stop(self.handle)
        }
    }

    pub fn is_active(&self) -> bool {
        unsafe {
            cnativeapi::native_frame_clock_is_active(self.handle)
        }
    }

    /// Registers `callback` for every `FrameClockEvent` this `FrameClock` emits.
    pub fn add_listener(&self, callback: impl Fn(&FrameClockEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_frame_clock_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&FrameClockEvent) + Send + Sync>); if let Some(ev) = FrameClockEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&FrameClockEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_frame_clock_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&FrameClockEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_frame_clock_remove_listener(self.handle, listener_id) } }

}

