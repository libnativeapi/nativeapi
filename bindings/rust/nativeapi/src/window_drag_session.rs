// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::geometry::{Point, Rectangle, Size};
use crate::window::{ResizeEdge, Window, WindowId};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

/// One `WindowDragEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum WindowDragEvent {
    Moved { window_id: WindowId, cursor_position: Point },
    Ended { window_id: WindowId, cursor_position: Point },
    Cancelled { window_id: WindowId, cursor_position: Point },
}

impl WindowDragEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_window_drag_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_WINDOW_DRAG_EVENT_TYPE_MOVED => Self::Moved { window_id: raw.window_id, cursor_position: Point::from_raw(&raw.cursor_position) },
            cnativeapi::NATIVE_WINDOW_DRAG_EVENT_TYPE_ENDED => Self::Ended { window_id: raw.window_id, cursor_position: Point::from_raw(&raw.cursor_position) },
            cnativeapi::NATIVE_WINDOW_DRAG_EVENT_TYPE_CANCELLED => Self::Cancelled { window_id: raw.window_id, cursor_position: Point::from_raw(&raw.cursor_position) },
            _ => return None,
        })
    }
}

define_handle!(WindowDragSession, WindowDragSessionRef, cnativeapi::native_window_drag_session_t, native_window_drag_session_free);

impl WindowDragSession {
    /// Creates a new `WindowDragSession`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_window_drag_session_create())
        }
    }

    pub fn is_recommended_for_captured_gesture() -> bool {
        unsafe {
            cnativeapi::native_window_drag_session_is_recommended_for_captured_gesture()
        }
    }

    pub fn get_resize_handle_bounds(size: &Size, thickness: f64, edge: ResizeEdge) -> Rectangle {
        let size_raw = size.to_raw();
        unsafe {
            let raw = cnativeapi::native_window_drag_session_get_resize_handle_bounds(size_raw.raw, thickness, edge.to_raw());
            Rectangle::from_raw(&raw)
        }
    }

    pub fn has_reached_drag_threshold(displacement: &Point) -> bool {
        let displacement_raw = displacement.to_raw();
        unsafe {
            cnativeapi::native_window_drag_session_has_reached_drag_threshold(displacement_raw.raw)
        }
    }

    pub fn start(&self, window: Option<&Window>, anchor: &Point) -> bool {
        let anchor_raw = anchor.to_raw();
        unsafe {
            cnativeapi::native_window_drag_session_start(self.handle, window.map_or(0, |value| value.as_raw()), anchor_raw.raw)
        }
    }

    pub fn cancel(&self) {
        unsafe {
            cnativeapi::native_window_drag_session_cancel(self.handle);
        }
    }

    pub fn is_active(&self) -> bool {
        unsafe {
            cnativeapi::native_window_drag_session_is_active(self.handle)
        }
    }

    pub fn window_id(&self) -> WindowId {
        unsafe {
            cnativeapi::native_window_drag_session_get_window_id(self.handle)
        }
    }

    pub fn anchor(&self) -> Point {
        unsafe {
            let raw = cnativeapi::native_window_drag_session_get_anchor(self.handle);
            Point::from_raw(&raw)
        }
    }

    /// Registers `callback` for every `WindowDragEvent` this `WindowDragSession` emits.
    pub fn add_listener(&self, callback: impl Fn(&WindowDragEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_window_drag_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&WindowDragEvent) + Send + Sync>); if let Some(ev) = WindowDragEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&WindowDragEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_window_drag_session_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&WindowDragEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_window_drag_session_remove_listener(self.handle, listener_id) } }

}

