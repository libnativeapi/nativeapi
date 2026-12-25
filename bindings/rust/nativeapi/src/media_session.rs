// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::image::Image;

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_enum!(MediaPlaybackState, cnativeapi::native_media_playback_state_t, None, None => NATIVE_MEDIA_PLAYBACK_STATE_NONE = 0, Stopped => NATIVE_MEDIA_PLAYBACK_STATE_STOPPED = 1, Paused => NATIVE_MEDIA_PLAYBACK_STATE_PAUSED = 2, Playing => NATIVE_MEDIA_PLAYBACK_STATE_PLAYING = 3, Buffering => NATIVE_MEDIA_PLAYBACK_STATE_BUFFERING = 4);

define_enum!(MediaRemoteCommand, cnativeapi::native_media_remote_command_t, None, None => NATIVE_MEDIA_REMOTE_COMMAND_NONE = 0, Play => NATIVE_MEDIA_REMOTE_COMMAND_PLAY = 1, Pause => NATIVE_MEDIA_REMOTE_COMMAND_PAUSE = 2, TogglePlayPause => NATIVE_MEDIA_REMOTE_COMMAND_TOGGLE_PLAY_PAUSE = 3, Stop => NATIVE_MEDIA_REMOTE_COMMAND_STOP = 4, NextTrack => NATIVE_MEDIA_REMOTE_COMMAND_NEXT_TRACK = 5, PreviousTrack => NATIVE_MEDIA_REMOTE_COMMAND_PREVIOUS_TRACK = 6, SeekForward => NATIVE_MEDIA_REMOTE_COMMAND_SEEK_FORWARD = 7, SeekBackward => NATIVE_MEDIA_REMOTE_COMMAND_SEEK_BACKWARD = 8, SeekTo => NATIVE_MEDIA_REMOTE_COMMAND_SEEK_TO = 9);

#[derive(Debug)]
pub struct NowPlayingMetadata {
    pub title: Option<String>,
    pub artist: Option<String>,
    pub album: Option<String>,
    pub duration_seconds: f64,
    pub elapsed_seconds: f64,
    pub playback_rate: f64,
    pub artwork: Option<Image>,
}

impl NowPlayingMetadata {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_now_playing_metadata_t) -> Self {
        Self {
            title: if raw.title.is_null() { None } else { Some(CStr::from_ptr(raw.title).to_string_lossy().into_owned()) },
            artist: if raw.artist.is_null() { None } else { Some(CStr::from_ptr(raw.artist).to_string_lossy().into_owned()) },
            album: if raw.album.is_null() { None } else { Some(CStr::from_ptr(raw.album).to_string_lossy().into_owned()) },
            duration_seconds: raw.duration_seconds,
            elapsed_seconds: raw.elapsed_seconds,
            playback_rate: raw.playback_rate,
            artwork: Image::from_raw(cnativeapi::native_handle_retain(raw.artwork)),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfNowPlayingMetadata {
        let mut raw = cnativeapi::native_now_playing_metadata_t::default();
        let title_owned = self.title.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.title = title_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let artist_owned = self.artist.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.artist = artist_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let album_owned = self.album.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.album = album_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.duration_seconds = self.duration_seconds;
        raw.elapsed_seconds = self.elapsed_seconds;
        raw.playback_rate = self.playback_rate;
        raw.artwork = self.artwork.as_ref().map_or(0, |v| v.as_raw());
        RawOfNowPlayingMetadata { raw, _owned: (title_owned, artist_owned, album_owned) }
    }
}

/// `NowPlayingMetadata` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfNowPlayingMetadata {
    pub(crate) raw: cnativeapi::native_now_playing_metadata_t,
    _owned: (Option<CString>, Option<CString>, Option<CString>),
}

/// One `MediaSessionEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum MediaSessionEvent {
    MediaRemoteCommand { command: MediaRemoteCommand, seek_position_seconds: f64 },
}

impl MediaSessionEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_media_session_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_MEDIA_SESSION_EVENT_TYPE_MEDIA_REMOTE_COMMAND => Self::MediaRemoteCommand { command: MediaRemoteCommand::from_raw(raw.data.media_remote_command.command), seek_position_seconds: raw.data.media_remote_command.seek_position_seconds },
            _ => return None,
        })
    }
}

pub struct MediaSession;

impl MediaSession {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_media_session_is_supported()
        }
    }

    pub fn set_metadata(metadata: &NowPlayingMetadata) {
        let metadata_raw = metadata.to_raw();
        unsafe {
            cnativeapi::native_media_session_set_metadata(metadata_raw.raw);
        }
    }

    pub fn set_playback_state(state: MediaPlaybackState) {
        unsafe {
            cnativeapi::native_media_session_set_playback_state(state.to_raw());
        }
    }

    pub fn get_playback_state() -> MediaPlaybackState {
        unsafe {
            MediaPlaybackState::from_raw(cnativeapi::native_media_session_get_playback_state())
        }
    }

    pub fn set_command_enabled(command: MediaRemoteCommand, is_enabled: bool) {
        unsafe {
            cnativeapi::native_media_session_set_command_enabled(command.to_raw(), is_enabled);
        }
    }

    pub fn is_command_enabled(command: MediaRemoteCommand) -> bool {
        unsafe {
            cnativeapi::native_media_session_is_command_enabled(command.to_raw())
        }
    }

    pub fn set_active(is_active: bool) -> bool {
        unsafe {
            cnativeapi::native_media_session_set_active(is_active)
        }
    }

    pub fn is_active() -> bool {
        unsafe {
            cnativeapi::native_media_session_is_active()
        }
    }

    pub fn clear() {
        unsafe {
            cnativeapi::native_media_session_clear();
        }
    }

    /// Registers `callback` for every `MediaSessionEvent` this `MediaSession` emits.
    pub fn add_listener(callback: impl Fn(&MediaSessionEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_media_session_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&MediaSessionEvent) + Send + Sync>); if let Some(ev) = MediaSessionEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&MediaSessionEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_media_session_add_listener(Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&MediaSessionEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_media_session_remove_listener(listener_id) } }

}

