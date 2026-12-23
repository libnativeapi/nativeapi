// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::capture_source::CaptureSource;
use crate::screen_capturer::{RawOfScreenCaptureOptions, ScreenCaptureOptions};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_enum!(ScreenRecordingState, cnativeapi::native_screen_recording_state_t, Idle, Idle => NATIVE_SCREEN_RECORDING_STATE_IDLE = 0, Starting => NATIVE_SCREEN_RECORDING_STATE_STARTING = 1, Recording => NATIVE_SCREEN_RECORDING_STATE_RECORDING = 2, Stopping => NATIVE_SCREEN_RECORDING_STATE_STOPPING = 3, Completed => NATIVE_SCREEN_RECORDING_STATE_COMPLETED = 4, Cancelled => NATIVE_SCREEN_RECORDING_STATE_CANCELLED = 5, Failed => NATIVE_SCREEN_RECORDING_STATE_FAILED = 6);

#[derive(Debug, Clone, PartialEq)]
pub struct ScreenRecordingOptions {
    pub capture: ScreenCaptureOptions,
    pub frame_rate: f64,
    pub video_bitrate: std::os::raw::c_ulong,
}

impl ScreenRecordingOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_screen_recording_options_t) -> Self {
        Self {
            capture: ScreenCaptureOptions::from_raw(&raw.capture),
            frame_rate: raw.frame_rate,
            video_bitrate: raw.video_bitrate,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfScreenRecordingOptions {
        let mut raw = cnativeapi::native_screen_recording_options_t::default();
        let capture_nested = self.capture.to_raw();
        raw.capture = capture_nested.raw;
        raw.frame_rate = self.frame_rate;
        raw.video_bitrate = self.video_bitrate;
        RawOfScreenRecordingOptions { raw, _owned: (capture_nested, ()) }
    }
}

/// `ScreenRecordingOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfScreenRecordingOptions {
    pub(crate) raw: cnativeapi::native_screen_recording_options_t,
    _owned: (RawOfScreenCaptureOptions, ()),
}

/// One `ScreenRecordingEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum ScreenRecordingEvent {
    Started,
    Completed { file_path: Option<String>, duration: f64 },
    Cancelled,
    Failed { message: Option<String> },
}

impl ScreenRecordingEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_screen_recording_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_SCREEN_RECORDING_EVENT_TYPE_STARTED => Self::Started,
            cnativeapi::NATIVE_SCREEN_RECORDING_EVENT_TYPE_COMPLETED => Self::Completed { file_path: if raw.data.completed.file_path.is_null() { None } else { Some(CStr::from_ptr(raw.data.completed.file_path).to_string_lossy().into_owned()) }, duration: raw.data.completed.duration },
            cnativeapi::NATIVE_SCREEN_RECORDING_EVENT_TYPE_CANCELLED => Self::Cancelled,
            cnativeapi::NATIVE_SCREEN_RECORDING_EVENT_TYPE_FAILED => Self::Failed { message: if raw.data.failed.message.is_null() { None } else { Some(CStr::from_ptr(raw.data.failed.message).to_string_lossy().into_owned()) } },
            _ => return None,
        })
    }
}

define_handle!(ScreenRecorder, ScreenRecorderRef, cnativeapi::native_screen_recorder_t, native_screen_recorder_free);

impl ScreenRecorder {
    /// Creates a new `ScreenRecorder`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_screen_recorder_create())
        }
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_screen_recorder_is_supported()
        }
    }

    pub fn start(&self, source: Option<&CaptureSource>, file_path: &str, options: &ScreenRecordingOptions) -> bool {
        let file_path_native = CString::new(file_path).expect("string argument contains interior nul byte");
        let options_raw = options.to_raw();
        unsafe {
            cnativeapi::native_screen_recorder_start(self.handle, source.map_or(0, |value| value.as_raw()), file_path_native.as_ptr(), options_raw.raw)
        }
    }

    pub fn stop(&self) -> bool {
        unsafe {
            cnativeapi::native_screen_recorder_stop(self.handle)
        }
    }

    pub fn cancel(&self) -> bool {
        unsafe {
            cnativeapi::native_screen_recorder_cancel(self.handle)
        }
    }

    pub fn state(&self) -> ScreenRecordingState {
        unsafe {
            ScreenRecordingState::from_raw(cnativeapi::native_screen_recorder_get_state(self.handle))
        }
    }

    pub fn is_active(&self) -> bool {
        unsafe {
            cnativeapi::native_screen_recorder_is_active(self.handle)
        }
    }

    pub fn duration(&self) -> f64 {
        unsafe {
            cnativeapi::native_screen_recorder_get_duration(self.handle)
        }
    }

    pub fn file_path(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_screen_recorder_get_file_path(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    /// Registers `callback` for every `ScreenRecordingEvent` this `ScreenRecorder` emits.
    pub fn add_listener(&self, callback: impl Fn(&ScreenRecordingEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_screen_recording_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&ScreenRecordingEvent) + Send + Sync>); if let Some(ev) = ScreenRecordingEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&ScreenRecordingEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_screen_recorder_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&ScreenRecordingEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_screen_recorder_remove_listener(self.handle, listener_id) } }

}

