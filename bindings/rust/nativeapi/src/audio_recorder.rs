// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_enum!(AudioRecordFormat, cnativeapi::native_audio_record_format_t, AacM4a, AacM4a => NATIVE_AUDIO_RECORD_FORMAT_AAC_M4A = 0, WavPcm16 => NATIVE_AUDIO_RECORD_FORMAT_WAV_PCM16 = 1, OpusOgg => NATIVE_AUDIO_RECORD_FORMAT_OPUS_OGG = 2);

define_enum!(AudioRecorderState, cnativeapi::native_audio_recorder_state_t, Idle, Idle => NATIVE_AUDIO_RECORDER_STATE_IDLE = 0, Recording => NATIVE_AUDIO_RECORDER_STATE_RECORDING = 1, Paused => NATIVE_AUDIO_RECORDER_STATE_PAUSED = 2, Stopping => NATIVE_AUDIO_RECORDER_STATE_STOPPING = 3, Error => NATIVE_AUDIO_RECORDER_STATE_ERROR = 4);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct AudioFileRecordOptions {
    pub output_path: Option<String>,
    pub format: AudioRecordFormat,
    pub sample_rate: i32,
    pub channels: i32,
    pub bit_rate: i32,
    pub meter_interval_ms: i32,
}

impl AudioFileRecordOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_audio_file_record_options_t) -> Self {
        Self {
            output_path: if raw.output_path.is_null() { None } else { Some(CStr::from_ptr(raw.output_path).to_string_lossy().into_owned()) },
            format: AudioRecordFormat::from_raw(raw.format),
            sample_rate: raw.sample_rate,
            channels: raw.channels,
            bit_rate: raw.bit_rate,
            meter_interval_ms: raw.meter_interval_ms,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfAudioFileRecordOptions {
        let mut raw = cnativeapi::native_audio_file_record_options_t::default();
        let output_path_owned = self.output_path.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.output_path = output_path_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.format = self.format.to_raw();
        raw.sample_rate = self.sample_rate;
        raw.channels = self.channels;
        raw.bit_rate = self.bit_rate;
        raw.meter_interval_ms = self.meter_interval_ms;
        RawOfAudioFileRecordOptions { raw, _owned: (output_path_owned, ()) }
    }
}

/// `AudioFileRecordOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfAudioFileRecordOptions {
    pub(crate) raw: cnativeapi::native_audio_file_record_options_t,
    _owned: (Option<CString>, ()),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct AudioStreamRecordOptions {
    pub sample_rate: i32,
    pub channels: i32,
    pub frame_duration_ms: i32,
    pub meter_interval_ms: i32,
}

impl AudioStreamRecordOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_audio_stream_record_options_t) -> Self {
        Self {
            sample_rate: raw.sample_rate,
            channels: raw.channels,
            frame_duration_ms: raw.frame_duration_ms,
            meter_interval_ms: raw.meter_interval_ms,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfAudioStreamRecordOptions {
        let mut raw = cnativeapi::native_audio_stream_record_options_t::default();
        raw.sample_rate = self.sample_rate;
        raw.channels = self.channels;
        raw.frame_duration_ms = self.frame_duration_ms;
        raw.meter_interval_ms = self.meter_interval_ms;
        RawOfAudioStreamRecordOptions { raw, _owned: () }
    }
}

/// `AudioStreamRecordOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfAudioStreamRecordOptions {
    pub(crate) raw: cnativeapi::native_audio_stream_record_options_t,
    _owned: (),
}

/// One `AudioRecorderEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum AudioRecorderEvent {
    Started,
    Samples { pcm_base64: Option<String>, sample_rate: i32, channels: i32, frame_count: i32 },
    Meter { peak_decibels: f64, rms_decibels: f64 },
    Completed { file_path: Option<String>, duration: f64 },
    Cancelled,
    Failed { message: Option<String> },
}

impl AudioRecorderEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_audio_recorder_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_AUDIO_RECORDER_EVENT_TYPE_STARTED => Self::Started,
            cnativeapi::NATIVE_AUDIO_RECORDER_EVENT_TYPE_SAMPLES => Self::Samples { pcm_base64: if raw.data.samples.pcm_base64.is_null() { None } else { Some(CStr::from_ptr(raw.data.samples.pcm_base64).to_string_lossy().into_owned()) }, sample_rate: raw.data.samples.sample_rate, channels: raw.data.samples.channels, frame_count: raw.data.samples.frame_count },
            cnativeapi::NATIVE_AUDIO_RECORDER_EVENT_TYPE_METER => Self::Meter { peak_decibels: raw.data.meter.peak_decibels, rms_decibels: raw.data.meter.rms_decibels },
            cnativeapi::NATIVE_AUDIO_RECORDER_EVENT_TYPE_COMPLETED => Self::Completed { file_path: if raw.data.completed.file_path.is_null() { None } else { Some(CStr::from_ptr(raw.data.completed.file_path).to_string_lossy().into_owned()) }, duration: raw.data.completed.duration },
            cnativeapi::NATIVE_AUDIO_RECORDER_EVENT_TYPE_CANCELLED => Self::Cancelled,
            cnativeapi::NATIVE_AUDIO_RECORDER_EVENT_TYPE_FAILED => Self::Failed { message: if raw.data.failed.message.is_null() { None } else { Some(CStr::from_ptr(raw.data.failed.message).to_string_lossy().into_owned()) } },
            _ => return None,
        })
    }
}

define_handle!(AudioRecorder, AudioRecorderRef, cnativeapi::native_audio_recorder_t, native_audio_recorder_free);

impl AudioRecorder {
    /// Creates a new `AudioRecorder`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_audio_recorder_create())
        }
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_audio_recorder_is_supported()
        }
    }

    pub fn is_format_supported(format: AudioRecordFormat) -> bool {
        unsafe {
            cnativeapi::native_audio_recorder_is_format_supported(format.to_raw())
        }
    }

    pub fn start_to_file(&self, options: &AudioFileRecordOptions) -> bool {
        let options_raw = options.to_raw();
        unsafe {
            cnativeapi::native_audio_recorder_start_to_file(self.handle, options_raw.raw)
        }
    }

    pub fn start_stream(&self, options: &AudioStreamRecordOptions) -> bool {
        let options_raw = options.to_raw();
        unsafe {
            cnativeapi::native_audio_recorder_start_stream(self.handle, options_raw.raw)
        }
    }

    pub fn pause(&self) -> bool {
        unsafe {
            cnativeapi::native_audio_recorder_pause(self.handle)
        }
    }

    pub fn resume(&self) -> bool {
        unsafe {
            cnativeapi::native_audio_recorder_resume(self.handle)
        }
    }

    pub fn stop(&self) -> bool {
        unsafe {
            cnativeapi::native_audio_recorder_stop(self.handle)
        }
    }

    pub fn cancel(&self) -> bool {
        unsafe {
            cnativeapi::native_audio_recorder_cancel(self.handle)
        }
    }

    pub fn state(&self) -> AudioRecorderState {
        unsafe {
            AudioRecorderState::from_raw(cnativeapi::native_audio_recorder_get_state(self.handle))
        }
    }

    pub fn is_active(&self) -> bool {
        unsafe {
            cnativeapi::native_audio_recorder_is_active(self.handle)
        }
    }

    pub fn duration(&self) -> f64 {
        unsafe {
            cnativeapi::native_audio_recorder_get_duration(self.handle)
        }
    }

    /// Registers `callback` for every `AudioRecorderEvent` this `AudioRecorder` emits.
    pub fn add_listener(&self, callback: impl Fn(&AudioRecorderEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_audio_recorder_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&AudioRecorderEvent) + Send + Sync>); if let Some(ev) = AudioRecorderEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&AudioRecorderEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_audio_recorder_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&AudioRecorderEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_audio_recorder_remove_listener(self.handle, listener_id) } }

}

