// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum AccessibilityPreferenceState {
    Unavailable = 0,
    Disabled = 1,
    Enabled = 2,
}

impl AccessibilityPreferenceState {
    pub(crate) fn from_raw(raw: cnativeapi::native_accessibility_preference_state_t) -> Self {
        match raw {
            cnativeapi::NATIVE_ACCESSIBILITY_PREFERENCE_STATE_UNAVAILABLE => Self::Unavailable,
            cnativeapi::NATIVE_ACCESSIBILITY_PREFERENCE_STATE_DISABLED => Self::Disabled,
            cnativeapi::NATIVE_ACCESSIBILITY_PREFERENCE_STATE_ENABLED => Self::Enabled,
            _ => Self::Unavailable,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_accessibility_preference_state_t {
        self as cnativeapi::native_accessibility_preference_state_t
    }
}

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum AccessibilityAnnouncementPriority {
    Normal = 0,
    High = 1,
}

impl AccessibilityAnnouncementPriority {
    pub(crate) fn from_raw(raw: cnativeapi::native_accessibility_announcement_priority_t) -> Self {
        match raw {
            cnativeapi::NATIVE_ACCESSIBILITY_ANNOUNCEMENT_PRIORITY_NORMAL => Self::Normal,
            cnativeapi::NATIVE_ACCESSIBILITY_ANNOUNCEMENT_PRIORITY_HIGH => Self::High,
            _ => Self::Normal,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_accessibility_announcement_priority_t {
        self as cnativeapi::native_accessibility_announcement_priority_t
    }
}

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
    ///
    /// The closure is dropped on the main thread once the listener is removed
    /// or its emitter destroyed.
    pub fn add_listener(callback: impl Fn(&AccessibilityEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_accessibility_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() {
                return;
            }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let callback = &*(user_data as *const Box<dyn Fn(&AccessibilityEvent) + Send + Sync>);
                if let Some(event) = AccessibilityEvent::from_raw(&*event) {
                    callback(&event);
                }
            }));
        }
        let boxed: Box<Box<dyn Fn(&AccessibilityEvent) + Send + Sync>> = Box::new(Box::new(callback));
        let user_data = Box::into_raw(boxed) as *mut std::ffi::c_void;
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut Box<dyn Fn(&AccessibilityEvent) + Send + Sync>));
                }));
            }
        }
        unsafe { cnativeapi::native_accessibility_manager_add_listener(Some(trampoline), user_data, Some(release)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool {
        unsafe { cnativeapi::native_accessibility_manager_remove_listener(listener_id) }
    }

}

