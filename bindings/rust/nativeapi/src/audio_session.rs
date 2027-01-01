// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_enum!(AudioSessionCategory, cnativeapi::native_audio_session_category_t, Ambient, Ambient => NATIVE_AUDIO_SESSION_CATEGORY_AMBIENT = 0, Playback => NATIVE_AUDIO_SESSION_CATEGORY_PLAYBACK = 1, Record => NATIVE_AUDIO_SESSION_CATEGORY_RECORD = 2, PlayAndRecord => NATIVE_AUDIO_SESSION_CATEGORY_PLAY_AND_RECORD = 3, VoicePrompt => NATIVE_AUDIO_SESSION_CATEGORY_VOICE_PROMPT = 4);

define_enum!(AudioRoute, cnativeapi::native_audio_route_t, Unknown, Unknown => NATIVE_AUDIO_ROUTE_UNKNOWN = 0, BuiltInEarpiece => NATIVE_AUDIO_ROUTE_BUILT_IN_EARPIECE = 1, BuiltInSpeaker => NATIVE_AUDIO_ROUTE_BUILT_IN_SPEAKER = 2, WiredHeadset => NATIVE_AUDIO_ROUTE_WIRED_HEADSET = 3, Bluetooth => NATIVE_AUDIO_ROUTE_BLUETOOTH = 4, Usb => NATIVE_AUDIO_ROUTE_USB = 5, External => NATIVE_AUDIO_ROUTE_EXTERNAL = 6);

define_enum!(AudioInterruptionType, cnativeapi::native_audio_interruption_type_t, Ended, Ended => NATIVE_AUDIO_INTERRUPTION_TYPE_ENDED = 0, Began => NATIVE_AUDIO_INTERRUPTION_TYPE_BEGAN = 1);

define_enum!(AudioRouteChangeReason, cnativeapi::native_audio_route_change_reason_t, Unknown, Unknown => NATIVE_AUDIO_ROUTE_CHANGE_REASON_UNKNOWN = 0, NewDeviceAvailable => NATIVE_AUDIO_ROUTE_CHANGE_REASON_NEW_DEVICE_AVAILABLE = 1, OldDeviceUnavailable => NATIVE_AUDIO_ROUTE_CHANGE_REASON_OLD_DEVICE_UNAVAILABLE = 2, CategoryChange => NATIVE_AUDIO_ROUTE_CHANGE_REASON_CATEGORY_CHANGE = 3, Override => NATIVE_AUDIO_ROUTE_CHANGE_REASON_OVERRIDE = 4);

/// One `AudioSessionEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum AudioSessionEvent {
    Interrupted { interruption_type: AudioInterruptionType, should_resume: bool },
    RouteChanged { reason: AudioRouteChangeReason, current_route: AudioRoute },
}

impl AudioSessionEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_audio_session_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_AUDIO_SESSION_EVENT_TYPE_INTERRUPTED => Self::Interrupted { interruption_type: AudioInterruptionType::from_raw(raw.data.interrupted.interruption_type), should_resume: raw.data.interrupted.should_resume },
            cnativeapi::NATIVE_AUDIO_SESSION_EVENT_TYPE_ROUTE_CHANGED => Self::RouteChanged { reason: AudioRouteChangeReason::from_raw(raw.data.route_changed.reason), current_route: AudioRoute::from_raw(raw.data.route_changed.current_route) },
            _ => return None,
        })
    }
}

pub struct AudioSession;

impl AudioSession {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_audio_session_is_supported()
        }
    }

    pub fn configure(category: AudioSessionCategory, duck_others: bool) -> bool {
        unsafe {
            cnativeapi::native_audio_session_configure(category.to_raw(), duck_others)
        }
    }

    pub fn get_category() -> AudioSessionCategory {
        unsafe {
            AudioSessionCategory::from_raw(cnativeapi::native_audio_session_get_category())
        }
    }

    pub fn set_active(is_active: bool) -> bool {
        unsafe {
            cnativeapi::native_audio_session_set_active(is_active)
        }
    }

    pub fn is_active() -> bool {
        unsafe {
            cnativeapi::native_audio_session_is_active()
        }
    }

    pub fn set_speakerphone_on(is_speakerphone_on: bool) -> bool {
        unsafe {
            cnativeapi::native_audio_session_set_speakerphone_on(is_speakerphone_on)
        }
    }

    pub fn is_speakerphone_on() -> bool {
        unsafe {
            cnativeapi::native_audio_session_is_speakerphone_on()
        }
    }

    pub fn get_current_route() -> AudioRoute {
        unsafe {
            AudioRoute::from_raw(cnativeapi::native_audio_session_get_current_route())
        }
    }

    /// Registers `callback` for every `AudioSessionEvent` this `AudioSession` emits.
    pub fn add_listener(callback: impl Fn(&AudioSessionEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_audio_session_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&AudioSessionEvent) + Send + Sync>); if let Some(ev) = AudioSessionEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&AudioSessionEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_audio_session_add_listener(Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&AudioSessionEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_audio_session_remove_listener(listener_id) } }

}

