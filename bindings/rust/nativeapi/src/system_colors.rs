// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::color::{Color, RawOfColor};
use crate::window::{Brightness, Window, WindowId};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_enum!(SystemColorRole, cnativeapi::native_system_color_role_t, PrimaryText, PrimaryText => NATIVE_SYSTEM_COLOR_ROLE_PRIMARY_TEXT = 0, SecondaryText => NATIVE_SYSTEM_COLOR_ROLE_SECONDARY_TEXT = 1, DisabledText => NATIVE_SYSTEM_COLOR_ROLE_DISABLED_TEXT = 2, WindowBackground => NATIVE_SYSTEM_COLOR_ROLE_WINDOW_BACKGROUND = 3, ControlBackground => NATIVE_SYSTEM_COLOR_ROLE_CONTROL_BACKGROUND = 4, Separator => NATIVE_SYSTEM_COLOR_ROLE_SEPARATOR = 5, Accent => NATIVE_SYSTEM_COLOR_ROLE_ACCENT = 6, SelectedBackground => NATIVE_SYSTEM_COLOR_ROLE_SELECTED_BACKGROUND = 7, SelectedText => NATIVE_SYSTEM_COLOR_ROLE_SELECTED_TEXT = 8, UnfocusedSelectedBackground => NATIVE_SYSTEM_COLOR_ROLE_UNFOCUSED_SELECTED_BACKGROUND = 9, UnfocusedSelectedText => NATIVE_SYSTEM_COLOR_ROLE_UNFOCUSED_SELECTED_TEXT = 10, FocusRing => NATIVE_SYSTEM_COLOR_ROLE_FOCUS_RING = 11);

define_enum!(SystemColorSpace, cnativeapi::native_system_color_space_t, Unknown, Unknown => NATIVE_SYSTEM_COLOR_SPACE_UNKNOWN = 0, Srgb => NATIVE_SYSTEM_COLOR_SPACE_SRGB = 1);

define_enum!(SystemColorSource, cnativeapi::native_system_color_source_t, Missing, Missing => NATIVE_SYSTEM_COLOR_SOURCE_MISSING = 0, Native => NATIVE_SYSTEM_COLOR_SOURCE_NATIVE = 1, HighContrast => NATIVE_SYSTEM_COLOR_SOURCE_HIGH_CONTRAST = 2, Derived => NATIVE_SYSTEM_COLOR_SOURCE_DERIVED = 3, SystemFallback => NATIVE_SYSTEM_COLOR_SOURCE_SYSTEM_FALLBACK = 4);

define_enum!(SystemColorBackend, cnativeapi::native_system_color_backend_t, Auto, Auto => NATIVE_SYSTEM_COLOR_BACKEND_AUTO = 0, Native => NATIVE_SYSTEM_COLOR_BACKEND_NATIVE = 1, WinUi3 => NATIVE_SYSTEM_COLOR_BACKEND_WIN_UI3 = 2);

define_enum!(SystemColorChangeReason, cnativeapi::native_system_color_change_reason_t, Unknown, Unknown => NATIVE_SYSTEM_COLOR_CHANGE_REASON_UNKNOWN = 0, Theme => NATIVE_SYSTEM_COLOR_CHANGE_REASON_THEME = 1, AccentColor => NATIVE_SYSTEM_COLOR_CHANGE_REASON_ACCENT_COLOR = 2, HighContrast => NATIVE_SYSTEM_COLOR_CHANGE_REASON_HIGH_CONTRAST = 3, WindowActivation => NATIVE_SYSTEM_COLOR_CHANGE_REASON_WINDOW_ACTIVATION = 4, WindowAppearance => NATIVE_SYSTEM_COLOR_CHANGE_REASON_WINDOW_APPEARANCE = 5);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct SystemColorEntry {
    pub available: bool,
    pub color: Color,
    pub source: SystemColorSource,
}

impl SystemColorEntry {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_system_color_entry_t) -> Self {
        Self {
            available: raw.available,
            color: Color::from_raw(&raw.color),
            source: SystemColorSource::from_raw(raw.source),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfSystemColorEntry {
        let mut raw = cnativeapi::native_system_color_entry_t::default();
        raw.available = self.available;
        let color_nested = self.color.to_raw();
        raw.color = color_nested.raw;
        raw.source = self.source.to_raw();
        RawOfSystemColorEntry { raw, _owned: (color_nested, ()) }
    }
}

/// `SystemColorEntry` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfSystemColorEntry {
    pub(crate) raw: cnativeapi::native_system_color_entry_t,
    _owned: (RawOfColor, ()),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct SystemColorsSnapshot {
    pub valid: bool,
    pub window_id: WindowId,
    pub backend: SystemColorBackend,
    pub color_space: SystemColorSpace,
    pub effective_brightness: Brightness,
    pub high_contrast: bool,
    pub window_active: bool,
    pub per_window_appearance_supported: bool,
    pub primary_text: SystemColorEntry,
    pub secondary_text: SystemColorEntry,
    pub disabled_text: SystemColorEntry,
    pub window_background: SystemColorEntry,
    pub control_background: SystemColorEntry,
    pub separator: SystemColorEntry,
    pub accent: SystemColorEntry,
    pub selected_background: SystemColorEntry,
    pub selected_text: SystemColorEntry,
    pub unfocused_selected_background: SystemColorEntry,
    pub unfocused_selected_text: SystemColorEntry,
    pub focus_ring: SystemColorEntry,
}

impl SystemColorsSnapshot {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_system_colors_snapshot_t) -> Self {
        Self {
            valid: raw.valid,
            window_id: raw.window_id,
            backend: SystemColorBackend::from_raw(raw.backend),
            color_space: SystemColorSpace::from_raw(raw.color_space),
            effective_brightness: Brightness::from_raw(raw.effective_brightness),
            high_contrast: raw.high_contrast,
            window_active: raw.window_active,
            per_window_appearance_supported: raw.per_window_appearance_supported,
            primary_text: SystemColorEntry::from_raw(&raw.primary_text),
            secondary_text: SystemColorEntry::from_raw(&raw.secondary_text),
            disabled_text: SystemColorEntry::from_raw(&raw.disabled_text),
            window_background: SystemColorEntry::from_raw(&raw.window_background),
            control_background: SystemColorEntry::from_raw(&raw.control_background),
            separator: SystemColorEntry::from_raw(&raw.separator),
            accent: SystemColorEntry::from_raw(&raw.accent),
            selected_background: SystemColorEntry::from_raw(&raw.selected_background),
            selected_text: SystemColorEntry::from_raw(&raw.selected_text),
            unfocused_selected_background: SystemColorEntry::from_raw(&raw.unfocused_selected_background),
            unfocused_selected_text: SystemColorEntry::from_raw(&raw.unfocused_selected_text),
            focus_ring: SystemColorEntry::from_raw(&raw.focus_ring),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfSystemColorsSnapshot {
        let mut raw = cnativeapi::native_system_colors_snapshot_t::default();
        raw.valid = self.valid;
        raw.window_id = self.window_id;
        raw.backend = self.backend.to_raw();
        raw.color_space = self.color_space.to_raw();
        raw.effective_brightness = self.effective_brightness.to_raw();
        raw.high_contrast = self.high_contrast;
        raw.window_active = self.window_active;
        raw.per_window_appearance_supported = self.per_window_appearance_supported;
        let primary_text_nested = self.primary_text.to_raw();
        raw.primary_text = primary_text_nested.raw;
        let secondary_text_nested = self.secondary_text.to_raw();
        raw.secondary_text = secondary_text_nested.raw;
        let disabled_text_nested = self.disabled_text.to_raw();
        raw.disabled_text = disabled_text_nested.raw;
        let window_background_nested = self.window_background.to_raw();
        raw.window_background = window_background_nested.raw;
        let control_background_nested = self.control_background.to_raw();
        raw.control_background = control_background_nested.raw;
        let separator_nested = self.separator.to_raw();
        raw.separator = separator_nested.raw;
        let accent_nested = self.accent.to_raw();
        raw.accent = accent_nested.raw;
        let selected_background_nested = self.selected_background.to_raw();
        raw.selected_background = selected_background_nested.raw;
        let selected_text_nested = self.selected_text.to_raw();
        raw.selected_text = selected_text_nested.raw;
        let unfocused_selected_background_nested = self.unfocused_selected_background.to_raw();
        raw.unfocused_selected_background = unfocused_selected_background_nested.raw;
        let unfocused_selected_text_nested = self.unfocused_selected_text.to_raw();
        raw.unfocused_selected_text = unfocused_selected_text_nested.raw;
        let focus_ring_nested = self.focus_ring.to_raw();
        raw.focus_ring = focus_ring_nested.raw;
        RawOfSystemColorsSnapshot { raw, _owned: (primary_text_nested, secondary_text_nested, disabled_text_nested, window_background_nested, control_background_nested, separator_nested, accent_nested, selected_background_nested, selected_text_nested, unfocused_selected_background_nested, unfocused_selected_text_nested, focus_ring_nested) }
    }
}

/// `SystemColorsSnapshot` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfSystemColorsSnapshot {
    pub(crate) raw: cnativeapi::native_system_colors_snapshot_t,
    _owned: (RawOfSystemColorEntry, RawOfSystemColorEntry, RawOfSystemColorEntry, RawOfSystemColorEntry, RawOfSystemColorEntry, RawOfSystemColorEntry, RawOfSystemColorEntry, RawOfSystemColorEntry, RawOfSystemColorEntry, RawOfSystemColorEntry, RawOfSystemColorEntry, RawOfSystemColorEntry),
}

/// One `SystemColorsEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum SystemColorsEvent {
    Changed { window_id: WindowId, change_reason: SystemColorChangeReason, snapshot: SystemColorsSnapshot },
}

impl SystemColorsEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_system_colors_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_SYSTEM_COLORS_EVENT_TYPE_CHANGED => Self::Changed { window_id: raw.data.changed.window_id, change_reason: SystemColorChangeReason::from_raw(raw.data.changed.change_reason), snapshot: SystemColorsSnapshot::from_raw(&raw.data.changed.snapshot) },
            _ => return None,
        })
    }
}

pub struct SystemColors;

impl SystemColors {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_system_colors_is_supported()
        }
    }

    pub fn is_backend_supported(backend: SystemColorBackend) -> bool {
        unsafe {
            cnativeapi::native_system_colors_is_backend_supported(backend.to_raw())
        }
    }

    pub fn is_per_window_appearance_supported(backend: SystemColorBackend) -> bool {
        unsafe {
            cnativeapi::native_system_colors_is_per_window_appearance_supported(backend.to_raw())
        }
    }

    pub fn get_system_snapshot(backend: SystemColorBackend) -> SystemColorsSnapshot {
        unsafe {
            let mut raw = cnativeapi::native_system_colors_get_system_snapshot(backend.to_raw());
            let result = SystemColorsSnapshot::from_raw(&raw);
            cnativeapi::native_system_colors_snapshot_free(&mut raw);
            result
        }
    }

    pub fn get_window_snapshot(window: Option<&Window>, backend: SystemColorBackend) -> SystemColorsSnapshot {
        unsafe {
            let mut raw = cnativeapi::native_system_colors_get_window_snapshot(window.map_or(0, |value| value.as_raw()), backend.to_raw());
            let result = SystemColorsSnapshot::from_raw(&raw);
            cnativeapi::native_system_colors_snapshot_free(&mut raw);
            result
        }
    }

    pub fn get_system_color(role: SystemColorRole, backend: SystemColorBackend) -> SystemColorEntry {
        unsafe {
            let mut raw = cnativeapi::native_system_colors_get_system_color(role.to_raw(), backend.to_raw());
            let result = SystemColorEntry::from_raw(&raw);
            cnativeapi::native_system_color_entry_free(&mut raw);
            result
        }
    }

    pub fn get_window_color(window: Option<&Window>, role: SystemColorRole, backend: SystemColorBackend) -> SystemColorEntry {
        unsafe {
            let mut raw = cnativeapi::native_system_colors_get_window_color(window.map_or(0, |value| value.as_raw()), role.to_raw(), backend.to_raw());
            let result = SystemColorEntry::from_raw(&raw);
            cnativeapi::native_system_color_entry_free(&mut raw);
            result
        }
    }

    pub fn observe_window(window: Option<&Window>, backend: SystemColorBackend) -> bool {
        unsafe {
            cnativeapi::native_system_colors_observe_window(window.map_or(0, |value| value.as_raw()), backend.to_raw())
        }
    }

    pub fn unobserve_window(window_id: WindowId) -> bool {
        unsafe {
            cnativeapi::native_system_colors_unobserve_window(window_id)
        }
    }

    pub fn is_observing_window(window_id: WindowId) -> bool {
        unsafe {
            cnativeapi::native_system_colors_is_observing_window(window_id)
        }
    }

    pub fn refresh() -> bool {
        unsafe {
            cnativeapi::native_system_colors_refresh()
        }
    }

    pub fn refresh_window(window: Option<&Window>, backend: SystemColorBackend) -> bool {
        unsafe {
            cnativeapi::native_system_colors_refresh_window(window.map_or(0, |value| value.as_raw()), backend.to_raw())
        }
    }

    /// Registers `callback` for every `SystemColorsEvent` this `SystemColors` emits.
    pub fn add_listener(callback: impl Fn(&SystemColorsEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_system_colors_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&SystemColorsEvent) + Send + Sync>); if let Some(ev) = SystemColorsEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&SystemColorsEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_system_colors_add_listener(Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&SystemColorsEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_system_colors_remove_listener(listener_id) } }

}

