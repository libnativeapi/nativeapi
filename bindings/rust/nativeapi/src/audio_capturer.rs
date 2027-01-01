// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::application::RunningApplication;

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct AudioCaptureOptions {
    pub process_id: std::os::raw::c_ulong,
    pub application_identifier: Option<String>,
    pub exclude_own_audio: bool,
    pub sample_rate: i32,
    pub channel_count: i32,
    pub deliver_on_audio_thread: bool,
}

impl AudioCaptureOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_audio_capture_options_t) -> Self {
        Self {
            process_id: raw.process_id,
            application_identifier: if raw.application_identifier.is_null() { None } else { Some(CStr::from_ptr(raw.application_identifier).to_string_lossy().into_owned()) },
            exclude_own_audio: raw.exclude_own_audio,
            sample_rate: raw.sample_rate,
            channel_count: raw.channel_count,
            deliver_on_audio_thread: raw.deliver_on_audio_thread,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfAudioCaptureOptions {
        let mut raw = cnativeapi::native_audio_capture_options_t::default();
        raw.process_id = self.process_id;
        let application_identifier_owned = self.application_identifier.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.application_identifier = application_identifier_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.exclude_own_audio = self.exclude_own_audio;
        raw.sample_rate = self.sample_rate;
        raw.channel_count = self.channel_count;
        raw.deliver_on_audio_thread = self.deliver_on_audio_thread;
        RawOfAudioCaptureOptions { raw, _owned: (application_identifier_owned, ()) }
    }
}

/// `AudioCaptureOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfAudioCaptureOptions {
    pub(crate) raw: cnativeapi::native_audio_capture_options_t,
    _owned: (Option<CString>, ()),
}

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

define_handle!(AudioCapturer, AudioCapturerRef, cnativeapi::native_audio_capturer_t, native_audio_capturer_free);

impl AudioCapturer {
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

    pub fn set_pcm_callback(&self, callback: impl Fn(Vec<u8>) + Send + Sync + 'static) -> bool {
        unsafe extern "C" fn trampoline(arg0: cnativeapi::native_bytes_view_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(Vec<u8>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(crate::support::read_bytes_view(arg0)))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(Vec<u8>) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_audio_capturer_set_pcm_callback(self.handle, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(Vec<u8>) + Send + Sync>>))
        }
    }

    pub fn clear_pcm_callback(&self) -> bool {
        unsafe {
            cnativeapi::native_audio_capturer_clear_pcm_callback(self.handle)
        }
    }

    pub fn start(&self, process_id: std::os::raw::c_ulong, exclude_own_audio: bool) -> bool {
        unsafe {
            cnativeapi::native_audio_capturer_start(self.handle, process_id, exclude_own_audio)
        }
    }

    pub fn start_with_options(&self, options: &AudioCaptureOptions) -> bool {
        let options_raw = options.to_raw();
        unsafe {
            cnativeapi::native_audio_capturer_start_with_options(self.handle, options_raw.raw)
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

    pub fn sample_rate(&self) -> i32 {
        unsafe {
            cnativeapi::native_audio_capturer_get_sample_rate(self.handle)
        }
    }

    pub fn channel_count(&self) -> i32 {
        unsafe {
            cnativeapi::native_audio_capturer_get_channel_count(self.handle)
        }
    }

    /// Registers `callback` for every `AudioCaptureEvent` this `AudioCapturer` emits.
    pub fn add_listener(&self, callback: impl Fn(&AudioCaptureEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_audio_capture_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&AudioCaptureEvent) + Send + Sync>); if let Some(ev) = AudioCaptureEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&AudioCaptureEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_audio_capturer_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&AudioCaptureEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_audio_capturer_remove_listener(self.handle, listener_id) } }

}

