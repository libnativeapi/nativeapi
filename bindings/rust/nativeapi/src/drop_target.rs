// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::drag_source::DragOperation;
use crate::geometry::Point;
use crate::window::{Window, WindowId};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

/// One `DropTargetEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum DropTargetEvent {
    Entered { window_id: WindowId, position: Point },
    Moved { window_id: WindowId, position: Point },
    Exited { window_id: WindowId, position: Point },
    Dropped { window_id: WindowId, position: Point, file_paths: Vec<String>, text: Option<String> },
    Validating { window_id: WindowId, position: Point },
    Receiving { window_id: WindowId, position: Point },
    Failed { window_id: WindowId, position: Point, message: Option<String> },
}

impl DropTargetEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_drop_target_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_DROP_TARGET_EVENT_TYPE_ENTERED => Self::Entered { window_id: raw.window_id, position: Point::from_raw(&raw.position) },
            cnativeapi::NATIVE_DROP_TARGET_EVENT_TYPE_MOVED => Self::Moved { window_id: raw.window_id, position: Point::from_raw(&raw.position) },
            cnativeapi::NATIVE_DROP_TARGET_EVENT_TYPE_EXITED => Self::Exited { window_id: raw.window_id, position: Point::from_raw(&raw.position) },
            cnativeapi::NATIVE_DROP_TARGET_EVENT_TYPE_DROPPED => Self::Dropped { window_id: raw.window_id, position: Point::from_raw(&raw.position), file_paths: if raw.data.dropped.file_paths.items.is_null() { Vec::new() } else { (0..raw.data.dropped.file_paths.count as usize).map(|index| { let ptr = *raw.data.dropped.file_paths.items.add(index); if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() } }).collect() }, text: if raw.data.dropped.text.is_null() { None } else { Some(CStr::from_ptr(raw.data.dropped.text).to_string_lossy().into_owned()) } },
            cnativeapi::NATIVE_DROP_TARGET_EVENT_TYPE_VALIDATING => Self::Validating { window_id: raw.window_id, position: Point::from_raw(&raw.position) },
            cnativeapi::NATIVE_DROP_TARGET_EVENT_TYPE_RECEIVING => Self::Receiving { window_id: raw.window_id, position: Point::from_raw(&raw.position) },
            cnativeapi::NATIVE_DROP_TARGET_EVENT_TYPE_FAILED => Self::Failed { window_id: raw.window_id, position: Point::from_raw(&raw.position), message: if raw.data.failed.message.is_null() { None } else { Some(CStr::from_ptr(raw.data.failed.message).to_string_lossy().into_owned()) } },
            _ => return None,
        })
    }
}

define_handle!(DropTarget, DropTargetRef, cnativeapi::native_drop_target_t, native_drop_target_free);

impl DropTarget {
    /// Creates a new `DropTarget`; returns `None` if the native side failed.
    pub fn new(window: Option<&Window>) -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_drop_target_create(window.map_or(0, |value| value.as_raw())))
        }
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_drop_target_is_supported()
        }
    }

    pub fn window_id(&self) -> WindowId {
        unsafe {
            cnativeapi::native_drop_target_get_window_id(self.handle)
        }
    }

    pub fn set_drop_operation(&self, operation: DragOperation) {
        unsafe {
            cnativeapi::native_drop_target_set_drop_operation(self.handle, operation.to_raw());
        }
    }

    pub fn drop_operation(&self) -> DragOperation {
        unsafe {
            DragOperation::from_raw(cnativeapi::native_drop_target_get_drop_operation(self.handle))
        }
    }

    pub fn set_enabled(&self, is_enabled: bool) {
        unsafe {
            cnativeapi::native_drop_target_set_enabled(self.handle, is_enabled);
        }
    }

    pub fn is_enabled(&self) -> bool {
        unsafe {
            cnativeapi::native_drop_target_is_enabled(self.handle)
        }
    }

    pub fn is_active(&self) -> bool {
        unsafe {
            cnativeapi::native_drop_target_is_active(self.handle)
        }
    }

    pub fn release_temporary_files(&self) {
        unsafe {
            cnativeapi::native_drop_target_release_temporary_files(self.handle);
        }
    }

    /// Registers `callback` for every `DropTargetEvent` this `DropTarget` emits.
    pub fn add_listener(&self, callback: impl Fn(&DropTargetEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_drop_target_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&DropTargetEvent) + Send + Sync>); if let Some(ev) = DropTargetEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&DropTargetEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_drop_target_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&DropTargetEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_drop_target_remove_listener(self.handle, listener_id) } }

}

