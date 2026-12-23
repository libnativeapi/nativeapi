// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::image::Image;

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

/// One `AudioCaptureEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum AudioCaptureEvent {
    Samples { pcm_base64: Option<String> },
    Stopped { message: Option<String> },
}

impl AudioCaptureEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_audio_capture_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_AUDIO_CAPTURE_EVENT_TYPE_SAMPLES => Self::Samples { pcm_base64: if raw.data.samples.pcm_base64.is_null() { None } else { Some(CStr::from_ptr(raw.data.samples.pcm_base64).to_string_lossy().into_owned()) } },
            cnativeapi::NATIVE_AUDIO_CAPTURE_EVENT_TYPE_STOPPED => Self::Stopped { message: if raw.data.stopped.message.is_null() { None } else { Some(CStr::from_ptr(raw.data.stopped.message).to_string_lossy().into_owned()) } },
            _ => return None,
        })
    }
}

/// Owned handle to a native `RunningApplication`.
#[derive(Debug)]
#[repr(transparent)]
pub struct RunningApplication {
    handle: cnativeapi::native_running_application_t,
}

impl RunningApplication {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_running_application_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_running_application_t {
        self.handle
    }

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

impl Drop for RunningApplication {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_running_application_free(self.handle) };
        }
    }
}

/// A `RunningApplication` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct RunningApplicationRef(cnativeapi::native_running_application_t);

impl RunningApplicationRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_running_application_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_running_application_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `RunningApplication` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&RunningApplication) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(RunningApplication { handle: self.0 });
        f(&borrowed)
    }
}

/// Owned handle to a native `AudioCapturer`.
#[derive(Debug)]
#[repr(transparent)]
pub struct AudioCapturer {
    handle: cnativeapi::native_audio_capturer_t,
}

impl AudioCapturer {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_audio_capturer_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_audio_capturer_t {
        self.handle
    }

    /// Creates a new `AudioCapturer`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_audio_capturer_create())
        }
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_audio_capturer_is_supported()
        }
    }

    pub fn is_application_capture_supported() -> bool {
        unsafe {
            cnativeapi::native_audio_capturer_is_application_capture_supported()
        }
    }

    pub fn is_own_audio_exclusion_supported() -> bool {
        unsafe {
            cnativeapi::native_audio_capturer_is_own_audio_exclusion_supported()
        }
    }

    pub fn get_running_applications() -> Vec<RunningApplication> {
        unsafe {
            let mut list = cnativeapi::native_audio_capturer_get_running_applications();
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

    pub fn start(&self, process_id: std::os::raw::c_ulong, exclude_own_audio: bool) -> bool {
        unsafe {
            cnativeapi::native_audio_capturer_start(self.handle, process_id, exclude_own_audio)
        }
    }

    pub fn pause(&self) -> bool {
        unsafe {
            cnativeapi::native_audio_capturer_pause(self.handle)
        }
    }

    pub fn resume(&self) -> bool {
        unsafe {
            cnativeapi::native_audio_capturer_resume(self.handle)
        }
    }

    pub fn stop(&self) -> bool {
        unsafe {
            cnativeapi::native_audio_capturer_stop(self.handle)
        }
    }

    pub fn is_active(&self) -> bool {
        unsafe {
            cnativeapi::native_audio_capturer_is_active(self.handle)
        }
    }

    pub fn is_paused(&self) -> bool {
        unsafe {
            cnativeapi::native_audio_capturer_is_paused(self.handle)
        }
    }

    /// Registers `callback` for every `AudioCaptureEvent` this `AudioCapturer` emits.
    ///
    /// The closure is dropped on the main thread once the listener is removed
    /// or its emitter destroyed.
    pub fn add_listener(&self, callback: impl Fn(&AudioCaptureEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_audio_capture_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() {
                return;
            }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let callback = &*(user_data as *const Box<dyn Fn(&AudioCaptureEvent) + Send + Sync>);
                if let Some(event) = AudioCaptureEvent::from_raw(&*event) {
                    callback(&event);
                }
            }));
        }
        let boxed: Box<Box<dyn Fn(&AudioCaptureEvent) + Send + Sync>> = Box::new(Box::new(callback));
        let user_data = Box::into_raw(boxed) as *mut std::ffi::c_void;
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut Box<dyn Fn(&AudioCaptureEvent) + Send + Sync>));
                }));
            }
        }
        unsafe { cnativeapi::native_audio_capturer_add_listener(self.handle, Some(trampoline), user_data, Some(release)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool {
        unsafe { cnativeapi::native_audio_capturer_remove_listener(self.handle, listener_id) }
    }

}

impl Drop for AudioCapturer {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_audio_capturer_free(self.handle) };
        }
    }
}

/// A `AudioCapturer` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct AudioCapturerRef(cnativeapi::native_audio_capturer_t);

impl AudioCapturerRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_audio_capturer_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_audio_capturer_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `AudioCapturer` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&AudioCapturer) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(AudioCapturer { handle: self.0 });
        f(&borrowed)
    }
}

