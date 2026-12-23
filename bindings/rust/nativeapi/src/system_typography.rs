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
pub enum ControlSize {
    Regular = 0,
    Mini = 1,
    Small = 2,
    Large = 3,
    ExtraLarge = 4,
}

impl ControlSize {
    pub(crate) fn from_raw(raw: cnativeapi::native_control_size_t) -> Self {
        match raw {
            cnativeapi::NATIVE_CONTROL_SIZE_REGULAR => Self::Regular,
            cnativeapi::NATIVE_CONTROL_SIZE_MINI => Self::Mini,
            cnativeapi::NATIVE_CONTROL_SIZE_SMALL => Self::Small,
            cnativeapi::NATIVE_CONTROL_SIZE_LARGE => Self::Large,
            cnativeapi::NATIVE_CONTROL_SIZE_EXTRA_LARGE => Self::ExtraLarge,
            _ => Self::Regular,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_control_size_t {
        self as cnativeapi::native_control_size_t
    }
}

#[derive(Debug, Clone, PartialEq)]
pub struct SystemFontInfo {
    pub family_name: Option<String>,
    pub size: f64,
    pub weight: i32,
    pub italic: bool,
}

impl SystemFontInfo {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_system_font_info_t) -> Self {
        Self {
            family_name: if raw.family_name.is_null() { None } else { Some(CStr::from_ptr(raw.family_name).to_string_lossy().into_owned()) },
            size: raw.size,
            weight: raw.weight,
            italic: raw.italic,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfSystemFontInfo {
        let mut raw = cnativeapi::native_system_font_info_t::default();
        let family_name_owned = self.family_name.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.family_name = family_name_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.size = self.size;
        raw.weight = self.weight;
        raw.italic = self.italic;
        RawOfSystemFontInfo { raw, _owned: (family_name_owned, ()) }
    }
}

/// `SystemFontInfo` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfSystemFontInfo {
    pub(crate) raw: cnativeapi::native_system_font_info_t,
    _owned: (Option<CString>, ()),
}

#[derive(Debug, Clone, PartialEq)]
pub struct ControlSizingMetrics {
    pub control_size: ControlSize,
    pub is_native_tier: bool,
    pub font_size: f64,
    pub standard_height: f64,
    pub min_height: f64,
}

impl ControlSizingMetrics {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_control_sizing_metrics_t) -> Self {
        Self {
            control_size: ControlSize::from_raw(raw.control_size),
            is_native_tier: raw.is_native_tier,
            font_size: raw.font_size,
            standard_height: raw.standard_height,
            min_height: raw.min_height,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfControlSizingMetrics {
        let mut raw = cnativeapi::native_control_sizing_metrics_t::default();
        raw.control_size = self.control_size.to_raw();
        raw.is_native_tier = self.is_native_tier;
        raw.font_size = self.font_size;
        raw.standard_height = self.standard_height;
        raw.min_height = self.min_height;
        RawOfControlSizingMetrics { raw, _owned: () }
    }
}

/// `ControlSizingMetrics` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfControlSizingMetrics {
    pub(crate) raw: cnativeapi::native_control_sizing_metrics_t,
    _owned: (),
}

#[derive(Debug, Clone, PartialEq)]
pub struct SystemTypographySnapshot {
    pub valid: bool,
    pub body_font: SystemFontInfo,
    pub label_font: SystemFontInfo,
    pub monospace_font: SystemFontInfo,
    pub text_scale_factor: f64,
    pub display_scale_factor: f64,
}

impl SystemTypographySnapshot {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_system_typography_snapshot_t) -> Self {
        Self {
            valid: raw.valid,
            body_font: SystemFontInfo::from_raw(&raw.body_font),
            label_font: SystemFontInfo::from_raw(&raw.label_font),
            monospace_font: SystemFontInfo::from_raw(&raw.monospace_font),
            text_scale_factor: raw.text_scale_factor,
            display_scale_factor: raw.display_scale_factor,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfSystemTypographySnapshot {
        let mut raw = cnativeapi::native_system_typography_snapshot_t::default();
        raw.valid = self.valid;
        let body_font_nested = self.body_font.to_raw();
        raw.body_font = body_font_nested.raw;
        let label_font_nested = self.label_font.to_raw();
        raw.label_font = label_font_nested.raw;
        let monospace_font_nested = self.monospace_font.to_raw();
        raw.monospace_font = monospace_font_nested.raw;
        raw.text_scale_factor = self.text_scale_factor;
        raw.display_scale_factor = self.display_scale_factor;
        RawOfSystemTypographySnapshot { raw, _owned: (body_font_nested, label_font_nested, monospace_font_nested) }
    }
}

/// `SystemTypographySnapshot` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfSystemTypographySnapshot {
    pub(crate) raw: cnativeapi::native_system_typography_snapshot_t,
    _owned: (RawOfSystemFontInfo, RawOfSystemFontInfo, RawOfSystemFontInfo),
}

/// One `SystemTypographyEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum SystemTypographyEvent {
    Changed { snapshot: SystemTypographySnapshot },
}

impl SystemTypographyEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_system_typography_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_SYSTEM_TYPOGRAPHY_EVENT_TYPE_CHANGED => Self::Changed { snapshot: SystemTypographySnapshot::from_raw(&raw.data.changed.snapshot) },
            _ => return None,
        })
    }
}

pub struct SystemTypography;

impl SystemTypography {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_system_typography_is_supported()
        }
    }

    pub fn get_snapshot() -> SystemTypographySnapshot {
        unsafe {
            let mut raw = cnativeapi::native_system_typography_get_snapshot();
            let result = SystemTypographySnapshot::from_raw(&raw);
            cnativeapi::native_system_typography_snapshot_free(&mut raw);
            result
        }
    }

    pub fn get_body_font() -> SystemFontInfo {
        unsafe {
            let mut raw = cnativeapi::native_system_typography_get_body_font();
            let result = SystemFontInfo::from_raw(&raw);
            cnativeapi::native_system_font_info_free(&mut raw);
            result
        }
    }

    pub fn get_control_sizing(size: ControlSize) -> ControlSizingMetrics {
        unsafe {
            let raw = cnativeapi::native_system_typography_get_control_sizing(size.to_raw());
            ControlSizingMetrics::from_raw(&raw)
        }
    }

    pub fn get_supported_control_sizes() -> Vec<ControlSize> {
        unsafe {
            let mut list = cnativeapi::native_system_typography_get_supported_control_sizes();
            let mut items = Vec::new();
            if !list.values.is_null() {
                for index in 0..list.count as isize {
                    items.push(ControlSize::from_raw(*list.values.offset(index)));
                }
            }
            cnativeapi::native_control_size_list_free(&mut list);
            items
        }
    }

    pub fn refresh() -> bool {
        unsafe {
            cnativeapi::native_system_typography_refresh()
        }
    }

    /// Registers `callback` for every `SystemTypographyEvent` this `SystemTypography` emits.
    ///
    /// The closure is dropped on the main thread once the listener is removed
    /// or its emitter destroyed.
    pub fn add_listener(callback: impl Fn(&SystemTypographyEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_system_typography_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() {
                return;
            }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let callback = &*(user_data as *const Box<dyn Fn(&SystemTypographyEvent) + Send + Sync>);
                if let Some(event) = SystemTypographyEvent::from_raw(&*event) {
                    callback(&event);
                }
            }));
        }
        let boxed: Box<Box<dyn Fn(&SystemTypographyEvent) + Send + Sync>> = Box::new(Box::new(callback));
        let user_data = Box::into_raw(boxed) as *mut std::ffi::c_void;
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut Box<dyn Fn(&SystemTypographyEvent) + Send + Sync>));
                }));
            }
        }
        unsafe { cnativeapi::native_system_typography_add_listener(Some(trampoline), user_data, Some(release)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool {
        unsafe { cnativeapi::native_system_typography_remove_listener(listener_id) }
    }

}

