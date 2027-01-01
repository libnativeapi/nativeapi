// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_enum!(SpeechSynthesizerState, cnativeapi::native_speech_synthesizer_state_t, Idle, Idle => NATIVE_SPEECH_SYNTHESIZER_STATE_IDLE = 0, Speaking => NATIVE_SPEECH_SYNTHESIZER_STATE_SPEAKING = 1, Paused => NATIVE_SPEECH_SYNTHESIZER_STATE_PAUSED = 2);

#[derive(Debug, Clone, PartialEq)]
pub struct SpeechSynthesisOptions {
    pub language: Option<String>,
    pub voice_id: Option<String>,
    pub rate: f64,
    pub pitch: f64,
    pub volume: f64,
}

impl SpeechSynthesisOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_speech_synthesis_options_t) -> Self {
        Self {
            language: if raw.language.is_null() { None } else { Some(CStr::from_ptr(raw.language).to_string_lossy().into_owned()) },
            voice_id: if raw.voice_id.is_null() { None } else { Some(CStr::from_ptr(raw.voice_id).to_string_lossy().into_owned()) },
            rate: raw.rate,
            pitch: raw.pitch,
            volume: raw.volume,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfSpeechSynthesisOptions {
        let mut raw = cnativeapi::native_speech_synthesis_options_t::default();
        let language_owned = self.language.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.language = language_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let voice_id_owned = self.voice_id.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.voice_id = voice_id_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.rate = self.rate;
        raw.pitch = self.pitch;
        raw.volume = self.volume;
        RawOfSpeechSynthesisOptions { raw, _owned: (language_owned, voice_id_owned) }
    }
}

/// `SpeechSynthesisOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfSpeechSynthesisOptions {
    pub(crate) raw: cnativeapi::native_speech_synthesis_options_t,
    _owned: (Option<CString>, Option<CString>),
}

/// One `SpeechSynthesizerEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum SpeechSynthesizerEvent {
    StateChanged { state: SpeechSynthesizerState },
    Completed,
    Cancelled,
    Failed { message: Option<String> },
}

impl SpeechSynthesizerEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_speech_synthesizer_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_SPEECH_SYNTHESIZER_EVENT_TYPE_STATE_CHANGED => Self::StateChanged { state: SpeechSynthesizerState::from_raw(raw.data.state_changed.state) },
            cnativeapi::NATIVE_SPEECH_SYNTHESIZER_EVENT_TYPE_COMPLETED => Self::Completed,
            cnativeapi::NATIVE_SPEECH_SYNTHESIZER_EVENT_TYPE_CANCELLED => Self::Cancelled,
            cnativeapi::NATIVE_SPEECH_SYNTHESIZER_EVENT_TYPE_FAILED => Self::Failed { message: if raw.data.failed.message.is_null() { None } else { Some(CStr::from_ptr(raw.data.failed.message).to_string_lossy().into_owned()) } },
            _ => return None,
        })
    }
}

define_handle!(SpeechVoice, SpeechVoiceRef, cnativeapi::native_speech_voice_t, native_speech_voice_free);

impl SpeechVoice {
    pub fn id(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_speech_voice_get_id(self.handle);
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
            let ptr = cnativeapi::native_speech_voice_get_name(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn language(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_speech_voice_get_language(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

}

define_handle!(SpeechSynthesizer, SpeechSynthesizerRef, cnativeapi::native_speech_synthesizer_t, native_speech_synthesizer_free);

impl SpeechSynthesizer {
    /// Creates a new `SpeechSynthesizer`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_speech_synthesizer_create())
        }
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_speech_synthesizer_is_supported()
        }
    }

    pub fn speak(&self, text: &str, options: &SpeechSynthesisOptions) -> bool {
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        let options_raw = options.to_raw();
        unsafe {
            cnativeapi::native_speech_synthesizer_speak(self.handle, text_native.as_ptr(), options_raw.raw)
        }
    }

    pub fn stop(&self) -> bool {
        unsafe {
            cnativeapi::native_speech_synthesizer_stop(self.handle)
        }
    }

    pub fn pause(&self) -> bool {
        unsafe {
            cnativeapi::native_speech_synthesizer_pause(self.handle)
        }
    }

    pub fn resume(&self) -> bool {
        unsafe {
            cnativeapi::native_speech_synthesizer_resume(self.handle)
        }
    }

    pub fn is_speaking(&self) -> bool {
        unsafe {
            cnativeapi::native_speech_synthesizer_is_speaking(self.handle)
        }
    }

    pub fn is_paused(&self) -> bool {
        unsafe {
            cnativeapi::native_speech_synthesizer_is_paused(self.handle)
        }
    }

    pub fn state(&self) -> SpeechSynthesizerState {
        unsafe {
            SpeechSynthesizerState::from_raw(cnativeapi::native_speech_synthesizer_get_state(self.handle))
        }
    }

    pub fn available_voices(&self) -> Vec<SpeechVoice> {
        unsafe {
            let mut list = cnativeapi::native_speech_synthesizer_get_available_voices(self.handle);
            let mut items = Vec::new();
            if !list.speech_voices.is_null() {
                for index in 0..list.count as isize {
                    if let Some(item) = SpeechVoice::from_raw(*list.speech_voices.offset(index)) {
                        items.push(item);
                    }
                }
            }
            // Handles are now owned by `items`; drop just the array.
            cnativeapi::native_speech_voice_list_release(&mut list);
            items
        }
    }

    /// Registers `callback` for every `SpeechSynthesizerEvent` this `SpeechSynthesizer` emits.
    pub fn add_listener(&self, callback: impl Fn(&SpeechSynthesizerEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_speech_synthesizer_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&SpeechSynthesizerEvent) + Send + Sync>); if let Some(ev) = SpeechSynthesizerEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&SpeechSynthesizerEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_speech_synthesizer_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&SpeechSynthesizerEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_speech_synthesizer_remove_listener(self.handle, listener_id) } }

}

