// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_enum!(AudioPlayerState, cnativeapi::native_audio_player_state_t, Idle, Idle => NATIVE_AUDIO_PLAYER_STATE_IDLE = 0, Loading => NATIVE_AUDIO_PLAYER_STATE_LOADING = 1, Ready => NATIVE_AUDIO_PLAYER_STATE_READY = 2, Playing => NATIVE_AUDIO_PLAYER_STATE_PLAYING = 3, Paused => NATIVE_AUDIO_PLAYER_STATE_PAUSED = 4, Completed => NATIVE_AUDIO_PLAYER_STATE_COMPLETED = 5, Error => NATIVE_AUDIO_PLAYER_STATE_ERROR = 6);

/// One `AudioPlayerEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum AudioPlayerEvent {
    StateChanged { state: AudioPlayerState },
    Completed,
    Failed { message: Option<String> },
}

impl AudioPlayerEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_audio_player_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_AUDIO_PLAYER_EVENT_TYPE_STATE_CHANGED => Self::StateChanged { state: AudioPlayerState::from_raw(raw.data.state_changed.state) },
            cnativeapi::NATIVE_AUDIO_PLAYER_EVENT_TYPE_COMPLETED => Self::Completed,
            cnativeapi::NATIVE_AUDIO_PLAYER_EVENT_TYPE_FAILED => Self::Failed { message: if raw.data.failed.message.is_null() { None } else { Some(CStr::from_ptr(raw.data.failed.message).to_string_lossy().into_owned()) } },
            _ => return None,
        })
    }
}

define_handle!(AudioPlayer, AudioPlayerRef, cnativeapi::native_audio_player_t, native_audio_player_free);

impl AudioPlayer {
    /// Creates a new `AudioPlayer`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_audio_player_create())
        }
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_audio_player_is_supported()
        }
    }

    pub fn set_source_file(&self, file_path: &str) -> bool {
        let file_path_native = CString::new(file_path).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_audio_player_set_source_file(self.handle, file_path_native.as_ptr())
        }
    }

    pub fn set_source_url(&self, url: &str) -> bool {
        let url_native = CString::new(url).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_audio_player_set_source_url(self.handle, url_native.as_ptr())
        }
    }

    pub fn play(&self) -> bool {
        unsafe {
            cnativeapi::native_audio_player_play(self.handle)
        }
    }

    pub fn pause(&self) -> bool {
        unsafe {
            cnativeapi::native_audio_player_pause(self.handle)
        }
    }

    pub fn stop(&self) -> bool {
        unsafe {
            cnativeapi::native_audio_player_stop(self.handle)
        }
    }

    pub fn seek(&self, position_seconds: f64) -> bool {
        unsafe {
            cnativeapi::native_audio_player_seek(self.handle, position_seconds)
        }
    }

    pub fn set_volume(&self, volume: f64) {
        unsafe {
            cnativeapi::native_audio_player_set_volume(self.handle, volume);
        }
    }

    pub fn volume(&self) -> f64 {
        unsafe {
            cnativeapi::native_audio_player_get_volume(self.handle)
        }
    }

    pub fn set_playback_rate(&self, rate: f64) -> bool {
        unsafe {
            cnativeapi::native_audio_player_set_playback_rate(self.handle, rate)
        }
    }

    pub fn playback_rate(&self) -> f64 {
        unsafe {
            cnativeapi::native_audio_player_get_playback_rate(self.handle)
        }
    }

    pub fn set_looping(&self, is_looping: bool) {
        unsafe {
            cnativeapi::native_audio_player_set_looping(self.handle, is_looping);
        }
    }

    pub fn is_looping(&self) -> bool {
        unsafe {
            cnativeapi::native_audio_player_is_looping(self.handle)
        }
    }

    pub fn duration(&self) -> f64 {
        unsafe {
            cnativeapi::native_audio_player_get_duration(self.handle)
        }
    }

    pub fn position(&self) -> f64 {
        unsafe {
            cnativeapi::native_audio_player_get_position(self.handle)
        }
    }

    pub fn state(&self) -> AudioPlayerState {
        unsafe {
            AudioPlayerState::from_raw(cnativeapi::native_audio_player_get_state(self.handle))
        }
    }

    pub fn is_playing(&self) -> bool {
        unsafe {
            cnativeapi::native_audio_player_is_playing(self.handle)
        }
    }

    /// Registers `callback` for every `AudioPlayerEvent` this `AudioPlayer` emits.
    pub fn add_listener(&self, callback: impl Fn(&AudioPlayerEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_audio_player_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&AudioPlayerEvent) + Send + Sync>); if let Some(ev) = AudioPlayerEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&AudioPlayerEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_audio_player_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&AudioPlayerEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_audio_player_remove_listener(self.handle, listener_id) } }

}

