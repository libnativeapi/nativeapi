// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_enum!(AccessibilityPreferenceState, cnativeapi::native_accessibility_preference_state_t, Unavailable, Unavailable => NATIVE_ACCESSIBILITY_PREFERENCE_STATE_UNAVAILABLE = 0, Disabled => NATIVE_ACCESSIBILITY_PREFERENCE_STATE_DISABLED = 1, Enabled => NATIVE_ACCESSIBILITY_PREFERENCE_STATE_ENABLED = 2);

define_enum!(AccessibilityAnnouncementPriority, cnativeapi::native_accessibility_announcement_priority_t, Normal, Normal => NATIVE_ACCESSIBILITY_ANNOUNCEMENT_PRIORITY_NORMAL = 0, High => NATIVE_ACCESSIBILITY_ANNOUNCEMENT_PRIORITY_HIGH = 1);

#[derive(Debug, Clone, PartialEq)]
pub struct AccessibilityDisplayPreferences {
    pub increase_contrast: AccessibilityPreferenceState,
    pub reduce_transparency: AccessibilityPreferenceState,
    pub reduce_motion: AccessibilityPreferenceState,
    pub has_text_scale: bool,
    pub text_scale: f64,
}

impl AccessibilityDisplayPreferences {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_accessibility_display_preferences_t) -> Self {
        Self {
            increase_contrast: AccessibilityPreferenceState::from_raw(raw.increase_contrast),
            reduce_transparency: AccessibilityPreferenceState::from_raw(raw.reduce_transparency),
            reduce_motion: AccessibilityPreferenceState::from_raw(raw.reduce_motion),
            has_text_scale: raw.has_text_scale,
            text_scale: raw.text_scale,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfAccessibilityDisplayPreferences {
        let mut raw = cnativeapi::native_accessibility_display_preferences_t::default();
        raw.increase_contrast = self.increase_contrast.to_raw();
        raw.reduce_transparency = self.reduce_transparency.to_raw();
        raw.reduce_motion = self.reduce_motion.to_raw();
        raw.has_text_scale = self.has_text_scale;
        raw.text_scale = self.text_scale;
        RawOfAccessibilityDisplayPreferences { raw, _owned: () }
    }
}

/// `AccessibilityDisplayPreferences` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfAccessibilityDisplayPreferences {
    pub(crate) raw: cnativeapi::native_accessibility_display_preferences_t,
    _owned: (),
}

/// One `AccessibilityEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum AccessibilityEvent {
    DisplayPreferencesChanged { preferences: AccessibilityDisplayPreferences },
}

impl AccessibilityEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_accessibility_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_ACCESSIBILITY_EVENT_TYPE_DISPLAY_PREFERENCES_CHANGED => Self::DisplayPreferencesChanged { preferences: AccessibilityDisplayPreferences::from_raw(&raw.data.display_preferences_changed.preferences) },
            _ => return None,
        })
    }
}

pub struct AccessibilityManager;

impl AccessibilityManager {
    pub fn enable() {
        unsafe {
            cnativeapi::native_accessibility_manager_enable();
        }
    }

    pub fn is_enabled() -> bool {
        unsafe {
            cnativeapi::native_accessibility_manager_is_enabled()
        }
    }

    pub fn open_permission_settings() -> bool {
        unsafe {
            cnativeapi::native_accessibility_manager_open_permission_settings()
        }
    }

    pub fn is_display_preferences_supported() -> bool {
        unsafe {
            cnativeapi::native_accessibility_manager_is_display_preferences_supported()
        }
    }

    pub fn get_display_preferences() -> AccessibilityDisplayPreferences {
        unsafe {
            let raw = cnativeapi::native_accessibility_manager_get_display_preferences();
            AccessibilityDisplayPreferences::from_raw(&raw)
        }
    }

    pub fn is_announcement_supported() -> bool {
        unsafe {
            cnativeapi::native_accessibility_manager_is_announcement_supported()
        }
    }

    pub fn announce(message: &str, priority: AccessibilityAnnouncementPriority) -> bool {
        let message_native = CString::new(message).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_accessibility_manager_announce(message_native.as_ptr(), priority.to_raw())
        }
    }

    /// Registers `callback` for every `AccessibilityEvent` this `AccessibilityManager` emits.
    pub fn add_listener(callback: impl Fn(&AccessibilityEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_accessibility_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&AccessibilityEvent) + Send + Sync>); if let Some(ev) = AccessibilityEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&AccessibilityEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_accessibility_manager_add_listener(Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&AccessibilityEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_accessibility_manager_remove_listener(listener_id) } }

}

