// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_enum!(SpeechAuthorizationStatus, cnativeapi::native_speech_authorization_status_t, NotDetermined, NotDetermined => NATIVE_SPEECH_AUTHORIZATION_STATUS_NOT_DETERMINED = 0, Authorized => NATIVE_SPEECH_AUTHORIZATION_STATUS_AUTHORIZED = 1, Denied => NATIVE_SPEECH_AUTHORIZATION_STATUS_DENIED = 2, Unavailable => NATIVE_SPEECH_AUTHORIZATION_STATUS_UNAVAILABLE = 3);

define_enum!(SpeechRecognizerErrorCode, cnativeapi::native_speech_recognizer_error_code_t, None, None => NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_NONE = 0, MicrophonePermissionDenied => NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_MICROPHONE_PERMISSION_DENIED = 1, SpeechPermissionDenied => NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_SPEECH_PERMISSION_DENIED = 2, UnsupportedPlatform => NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_UNSUPPORTED_PLATFORM = 3, LanguageUnsupported => NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_LANGUAGE_UNSUPPORTED = 4, RecognizerUnavailable => NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_RECOGNIZER_UNAVAILABLE = 5, AudioInputUnavailable => NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_AUDIO_INPUT_UNAVAILABLE = 6, StartFailed => NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_START_FAILED = 7, Interrupted => NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_INTERRUPTED = 8, RecognitionFailed => NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_RECOGNITION_FAILED = 9);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct SpeechAuthorizationResult {
    pub status: SpeechAuthorizationStatus,
}

impl SpeechAuthorizationResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_speech_authorization_result_t) -> Self {
        Self {
            status: SpeechAuthorizationStatus::from_raw(raw.status),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfSpeechAuthorizationResult {
        let mut raw = cnativeapi::native_speech_authorization_result_t::default();
        raw.status = self.status.to_raw();
        RawOfSpeechAuthorizationResult { raw, _owned: () }
    }
}

/// `SpeechAuthorizationResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfSpeechAuthorizationResult {
    pub(crate) raw: cnativeapi::native_speech_authorization_result_t,
    _owned: (),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct SpeechRecognitionOptions {
    pub language: Option<String>,
    pub report_partial_results: bool,
    pub enable_audio_level: bool,
}

impl SpeechRecognitionOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_speech_recognition_options_t) -> Self {
        Self {
            language: if raw.language.is_null() { None } else { Some(CStr::from_ptr(raw.language).to_string_lossy().into_owned()) },
            report_partial_results: raw.report_partial_results,
            enable_audio_level: raw.enable_audio_level,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfSpeechRecognitionOptions {
        let mut raw = cnativeapi::native_speech_recognition_options_t::default();
        let language_owned = self.language.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.language = language_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.report_partial_results = self.report_partial_results;
        raw.enable_audio_level = self.enable_audio_level;
        RawOfSpeechRecognitionOptions { raw, _owned: (language_owned, ()) }
    }
}

/// `SpeechRecognitionOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfSpeechRecognitionOptions {
    pub(crate) raw: cnativeapi::native_speech_recognition_options_t,
    _owned: (Option<CString>, ()),
}

/// One `SpeechRecognizerEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum SpeechRecognizerEvent {
    SpeechRecognitionPartial { transcript: Option<String> },
    SpeechRecognitionFinal { transcript: Option<String> },
    SpeechRecognitionAudioLevel { level: f64 },
    SpeechRecognitionInterrupted { partial_transcript: Option<String> },
    SpeechRecognitionFailed { error_code: SpeechRecognizerErrorCode, error_message: Option<String>, partial_transcript: Option<String> },
}

impl SpeechRecognizerEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_speech_recognizer_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_PARTIAL => Self::SpeechRecognitionPartial { transcript: if raw.data.speech_recognition_partial.transcript.is_null() { None } else { Some(CStr::from_ptr(raw.data.speech_recognition_partial.transcript).to_string_lossy().into_owned()) } },
            cnativeapi::NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_FINAL => Self::SpeechRecognitionFinal { transcript: if raw.data.speech_recognition_final.transcript.is_null() { None } else { Some(CStr::from_ptr(raw.data.speech_recognition_final.transcript).to_string_lossy().into_owned()) } },
            cnativeapi::NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_AUDIO_LEVEL => Self::SpeechRecognitionAudioLevel { level: raw.data.speech_recognition_audio_level.level },
            cnativeapi::NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_INTERRUPTED => Self::SpeechRecognitionInterrupted { partial_transcript: if raw.data.speech_recognition_interrupted.partial_transcript.is_null() { None } else { Some(CStr::from_ptr(raw.data.speech_recognition_interrupted.partial_transcript).to_string_lossy().into_owned()) } },
            cnativeapi::NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_FAILED => Self::SpeechRecognitionFailed { error_code: SpeechRecognizerErrorCode::from_raw(raw.data.speech_recognition_failed.error_code), error_message: if raw.data.speech_recognition_failed.error_message.is_null() { None } else { Some(CStr::from_ptr(raw.data.speech_recognition_failed.error_message).to_string_lossy().into_owned()) }, partial_transcript: if raw.data.speech_recognition_failed.partial_transcript.is_null() { None } else { Some(CStr::from_ptr(raw.data.speech_recognition_failed.partial_transcript).to_string_lossy().into_owned()) } },
            _ => return None,
        })
    }
}

define_handle!(SpeechRecognizer, SpeechRecognizerRef, cnativeapi::native_speech_recognizer_t, native_speech_recognizer_free);

impl SpeechRecognizer {
    /// Creates a new `SpeechRecognizer`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_speech_recognizer_create())
        }
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_speech_recognizer_is_supported()
        }
    }

    pub fn authorization_status(&self) -> SpeechAuthorizationStatus {
        unsafe {
            SpeechAuthorizationStatus::from_raw(cnativeapi::native_speech_recognizer_get_authorization_status(self.handle))
        }
    }

    pub fn request_authorization(&self, callback: impl Fn(SpeechAuthorizationResult) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: *const cnativeapi::native_speech_authorization_result_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg0.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(SpeechAuthorizationResult) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(SpeechAuthorizationResult::from_raw(&(*arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(SpeechAuthorizationResult) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_speech_recognizer_request_authorization(self.handle, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(SpeechAuthorizationResult) + Send + Sync>>));
        }
    }

    pub fn start(&self, options: &SpeechRecognitionOptions) -> bool {
        let options_raw = options.to_raw();
        unsafe {
            cnativeapi::native_speech_recognizer_start(self.handle, options_raw.raw)
        }
    }

    pub fn stop(&self) {
        unsafe {
            cnativeapi::native_speech_recognizer_stop(self.handle);
        }
    }

    pub fn cancel(&self) {
        unsafe {
            cnativeapi::native_speech_recognizer_cancel(self.handle);
        }
    }

    pub fn is_listening(&self) -> bool {
        unsafe {
            cnativeapi::native_speech_recognizer_is_listening(self.handle)
        }
    }

    pub fn transcript(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_speech_recognizer_get_transcript(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn audio_level(&self) -> f64 {
        unsafe {
            cnativeapi::native_speech_recognizer_get_audio_level(self.handle)
        }
    }

    /// Registers `callback` for every `SpeechRecognizerEvent` this `SpeechRecognizer` emits.
    pub fn add_listener(&self, callback: impl Fn(&SpeechRecognizerEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_speech_recognizer_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&SpeechRecognizerEvent) + Send + Sync>); if let Some(ev) = SpeechRecognizerEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&SpeechRecognizerEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_speech_recognizer_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&SpeechRecognizerEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_speech_recognizer_remove_listener(self.handle, listener_id) } }

}

