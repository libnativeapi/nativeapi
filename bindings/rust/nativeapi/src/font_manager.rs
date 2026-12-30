// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_enum!(FontMatchStatus, cnativeapi::native_font_match_status_t, Unavailable, Unavailable => NATIVE_FONT_MATCH_STATUS_UNAVAILABLE = 0, Resolved => NATIVE_FONT_MATCH_STATUS_RESOLVED = 1);

define_enum!(FontFallbackGranularity, cnativeapi::native_font_fallback_granularity_t, Unavailable, Unavailable => NATIVE_FONT_FALLBACK_GRANULARITY_UNAVAILABLE = 0, Family => NATIVE_FONT_FALLBACK_GRANULARITY_FAMILY = 1, Face => NATIVE_FONT_FALLBACK_GRANULARITY_FACE = 2, GlyphRun => NATIVE_FONT_FALLBACK_GRANULARITY_GLYPH_RUN = 3);

define_enum!(FontWeightMatchingMode, cnativeapi::native_font_weight_matching_mode_t, Unavailable, Unavailable => NATIVE_FONT_WEIGHT_MATCHING_MODE_UNAVAILABLE = 0, DiscreteFaces => NATIVE_FONT_WEIGHT_MATCHING_MODE_DISCRETE_FACES = 1, VariableAxis => NATIVE_FONT_WEIGHT_MATCHING_MODE_VARIABLE_AXIS = 2);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct FontFamilyInfo {
    pub name: Option<String>,
    pub display_name: Option<String>,
    pub is_monospace: bool,
    pub is_available: bool,
}

impl FontFamilyInfo {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_font_family_info_t) -> Self {
        Self {
            name: if raw.name.is_null() { None } else { Some(CStr::from_ptr(raw.name).to_string_lossy().into_owned()) },
            display_name: if raw.display_name.is_null() { None } else { Some(CStr::from_ptr(raw.display_name).to_string_lossy().into_owned()) },
            is_monospace: raw.is_monospace,
            is_available: raw.is_available,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfFontFamilyInfo {
        let mut raw = cnativeapi::native_font_family_info_t::default();
        let name_owned = self.name.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.name = name_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let display_name_owned = self.display_name.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.display_name = display_name_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.is_monospace = self.is_monospace;
        raw.is_available = self.is_available;
        RawOfFontFamilyInfo { raw, _owned: (name_owned, display_name_owned) }
    }
}

/// `FontFamilyInfo` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfFontFamilyInfo {
    pub(crate) raw: cnativeapi::native_font_family_info_t,
    _owned: (Option<CString>, Option<CString>),
}

#[derive(Debug, Clone, PartialEq)]
pub struct FontMatchOptions {
    pub font_family: Option<String>,
    pub font_size: f64,
    pub font_weight: i32,
    pub italic: bool,
    pub sample_text: Option<String>,
}

impl FontMatchOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_font_match_options_t) -> Self {
        Self {
            font_family: if raw.font_family.is_null() { None } else { Some(CStr::from_ptr(raw.font_family).to_string_lossy().into_owned()) },
            font_size: raw.font_size,
            font_weight: raw.font_weight,
            italic: raw.italic,
            sample_text: if raw.sample_text.is_null() { None } else { Some(CStr::from_ptr(raw.sample_text).to_string_lossy().into_owned()) },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfFontMatchOptions {
        let mut raw = cnativeapi::native_font_match_options_t::default();
        let font_family_owned = self.font_family.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.font_family = font_family_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.font_size = self.font_size;
        raw.font_weight = self.font_weight;
        raw.italic = self.italic;
        let sample_text_owned = self.sample_text.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.sample_text = sample_text_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        RawOfFontMatchOptions { raw, _owned: (font_family_owned, sample_text_owned) }
    }
}

/// `FontMatchOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfFontMatchOptions {
    pub(crate) raw: cnativeapi::native_font_match_options_t,
    _owned: (Option<CString>, Option<CString>),
}

#[derive(Debug, Clone, PartialEq)]
pub struct FontMatchResult {
    pub status: FontMatchStatus,
    pub is_available: bool,
    pub backend: Option<String>,
    pub requested_family: Option<String>,
    pub resolved_family: Option<String>,
    pub resolved_face: Option<String>,
    pub postscript_name: Option<String>,
    pub font_size: f64,
    pub requested_weight: i32,
    pub resolved_weight: i32,
    pub requested_italic: bool,
    pub resolved_italic: bool,
    pub is_variable_font: bool,
    pub is_synthetic_bold: bool,
    pub is_synthetic_italic: bool,
    pub is_family_fallback: bool,
    pub is_weight_approximated: bool,
    pub is_glyph_fallback: bool,
    pub is_fallback: bool,
    pub fallback_granularity: FontFallbackGranularity,
    pub glyph_fallback_families: Vec<String>,
}

impl FontMatchResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_font_match_result_t) -> Self {
        Self {
            status: FontMatchStatus::from_raw(raw.status),
            is_available: raw.is_available,
            backend: if raw.backend.is_null() { None } else { Some(CStr::from_ptr(raw.backend).to_string_lossy().into_owned()) },
            requested_family: if raw.requested_family.is_null() { None } else { Some(CStr::from_ptr(raw.requested_family).to_string_lossy().into_owned()) },
            resolved_family: if raw.resolved_family.is_null() { None } else { Some(CStr::from_ptr(raw.resolved_family).to_string_lossy().into_owned()) },
            resolved_face: if raw.resolved_face.is_null() { None } else { Some(CStr::from_ptr(raw.resolved_face).to_string_lossy().into_owned()) },
            postscript_name: if raw.postscript_name.is_null() { None } else { Some(CStr::from_ptr(raw.postscript_name).to_string_lossy().into_owned()) },
            font_size: raw.font_size,
            requested_weight: raw.requested_weight,
            resolved_weight: raw.resolved_weight,
            requested_italic: raw.requested_italic,
            resolved_italic: raw.resolved_italic,
            is_variable_font: raw.is_variable_font,
            is_synthetic_bold: raw.is_synthetic_bold,
            is_synthetic_italic: raw.is_synthetic_italic,
            is_family_fallback: raw.is_family_fallback,
            is_weight_approximated: raw.is_weight_approximated,
            is_glyph_fallback: raw.is_glyph_fallback,
            is_fallback: raw.is_fallback,
            fallback_granularity: FontFallbackGranularity::from_raw(raw.fallback_granularity),
            glyph_fallback_families: if raw.glyph_fallback_families.items.is_null() { Vec::new() } else { (0..raw.glyph_fallback_families.count as usize).map(|index| { let ptr = *raw.glyph_fallback_families.items.add(index); if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() } }).collect() },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfFontMatchResult {
        let mut raw = cnativeapi::native_font_match_result_t::default();
        raw.status = self.status.to_raw();
        raw.is_available = self.is_available;
        let backend_owned = self.backend.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.backend = backend_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let requested_family_owned = self.requested_family.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.requested_family = requested_family_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let resolved_family_owned = self.resolved_family.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.resolved_family = resolved_family_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let resolved_face_owned = self.resolved_face.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.resolved_face = resolved_face_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let postscript_name_owned = self.postscript_name.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.postscript_name = postscript_name_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.font_size = self.font_size;
        raw.requested_weight = self.requested_weight;
        raw.resolved_weight = self.resolved_weight;
        raw.requested_italic = self.requested_italic;
        raw.resolved_italic = self.resolved_italic;
        raw.is_variable_font = self.is_variable_font;
        raw.is_synthetic_bold = self.is_synthetic_bold;
        raw.is_synthetic_italic = self.is_synthetic_italic;
        raw.is_family_fallback = self.is_family_fallback;
        raw.is_weight_approximated = self.is_weight_approximated;
        raw.is_glyph_fallback = self.is_glyph_fallback;
        raw.is_fallback = self.is_fallback;
        raw.fallback_granularity = self.fallback_granularity.to_raw();
        let glyph_fallback_families_owned: Vec<CString> = self.glyph_fallback_families.iter().map(|v| CString::new(v.as_str()).expect("interior NUL")).collect();
        let mut glyph_fallback_families_items: Vec<*mut std::os::raw::c_char> = glyph_fallback_families_owned.iter().map(|v| v.as_ptr() as *mut _).collect();
        raw.glyph_fallback_families = cnativeapi::native_string_list_t { items: glyph_fallback_families_items.as_mut_ptr(), count: glyph_fallback_families_items.len() as _ };
        RawOfFontMatchResult { raw, _owned: (backend_owned, requested_family_owned, resolved_family_owned, resolved_face_owned, postscript_name_owned, glyph_fallback_families_owned, glyph_fallback_families_items) }
    }
}

/// `FontMatchResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfFontMatchResult {
    pub(crate) raw: cnativeapi::native_font_match_result_t,
    _owned: (Option<CString>, Option<CString>, Option<CString>, Option<CString>, Option<CString>, Vec<CString>, Vec<*mut std::os::raw::c_char>),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct FontFaceInfo {
    pub is_available: bool,
    pub family_name: Option<String>,
    pub face_name: Option<String>,
    pub postscript_name: Option<String>,
    pub weight: i32,
    pub italic: bool,
    pub is_variable: bool,
    pub min_weight: i32,
    pub max_weight: i32,
}

impl FontFaceInfo {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_font_face_info_t) -> Self {
        Self {
            is_available: raw.is_available,
            family_name: if raw.family_name.is_null() { None } else { Some(CStr::from_ptr(raw.family_name).to_string_lossy().into_owned()) },
            face_name: if raw.face_name.is_null() { None } else { Some(CStr::from_ptr(raw.face_name).to_string_lossy().into_owned()) },
            postscript_name: if raw.postscript_name.is_null() { None } else { Some(CStr::from_ptr(raw.postscript_name).to_string_lossy().into_owned()) },
            weight: raw.weight,
            italic: raw.italic,
            is_variable: raw.is_variable,
            min_weight: raw.min_weight,
            max_weight: raw.max_weight,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfFontFaceInfo {
        let mut raw = cnativeapi::native_font_face_info_t::default();
        raw.is_available = self.is_available;
        let family_name_owned = self.family_name.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.family_name = family_name_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let face_name_owned = self.face_name.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.face_name = face_name_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let postscript_name_owned = self.postscript_name.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.postscript_name = postscript_name_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.weight = self.weight;
        raw.italic = self.italic;
        raw.is_variable = self.is_variable;
        raw.min_weight = self.min_weight;
        raw.max_weight = self.max_weight;
        RawOfFontFaceInfo { raw, _owned: (family_name_owned, face_name_owned, postscript_name_owned) }
    }
}

/// `FontFaceInfo` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfFontFaceInfo {
    pub(crate) raw: cnativeapi::native_font_face_info_t,
    _owned: (Option<CString>, Option<CString>, Option<CString>),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct FontFamilyCapabilities {
    pub is_available: bool,
    pub backend: Option<String>,
    pub requested_family: Option<String>,
    pub resolved_family: Option<String>,
    pub weight_matching_mode: FontWeightMatchingMode,
    pub is_variable_weight: bool,
    pub min_weight: i32,
    pub max_weight: i32,
    pub supports_italic: bool,
    pub fallback_granularity: FontFallbackGranularity,
    pub face_count: std::os::raw::c_ulong,
    pub face_names: Vec<String>,
}

impl FontFamilyCapabilities {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_font_family_capabilities_t) -> Self {
        Self {
            is_available: raw.is_available,
            backend: if raw.backend.is_null() { None } else { Some(CStr::from_ptr(raw.backend).to_string_lossy().into_owned()) },
            requested_family: if raw.requested_family.is_null() { None } else { Some(CStr::from_ptr(raw.requested_family).to_string_lossy().into_owned()) },
            resolved_family: if raw.resolved_family.is_null() { None } else { Some(CStr::from_ptr(raw.resolved_family).to_string_lossy().into_owned()) },
            weight_matching_mode: FontWeightMatchingMode::from_raw(raw.weight_matching_mode),
            is_variable_weight: raw.is_variable_weight,
            min_weight: raw.min_weight,
            max_weight: raw.max_weight,
            supports_italic: raw.supports_italic,
            fallback_granularity: FontFallbackGranularity::from_raw(raw.fallback_granularity),
            face_count: raw.face_count,
            face_names: if raw.face_names.items.is_null() { Vec::new() } else { (0..raw.face_names.count as usize).map(|index| { let ptr = *raw.face_names.items.add(index); if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() } }).collect() },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfFontFamilyCapabilities {
        let mut raw = cnativeapi::native_font_family_capabilities_t::default();
        raw.is_available = self.is_available;
        let backend_owned = self.backend.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.backend = backend_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let requested_family_owned = self.requested_family.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.requested_family = requested_family_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let resolved_family_owned = self.resolved_family.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.resolved_family = resolved_family_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.weight_matching_mode = self.weight_matching_mode.to_raw();
        raw.is_variable_weight = self.is_variable_weight;
        raw.min_weight = self.min_weight;
        raw.max_weight = self.max_weight;
        raw.supports_italic = self.supports_italic;
        raw.fallback_granularity = self.fallback_granularity.to_raw();
        raw.face_count = self.face_count;
        let face_names_owned: Vec<CString> = self.face_names.iter().map(|v| CString::new(v.as_str()).expect("interior NUL")).collect();
        let mut face_names_items: Vec<*mut std::os::raw::c_char> = face_names_owned.iter().map(|v| v.as_ptr() as *mut _).collect();
        raw.face_names = cnativeapi::native_string_list_t { items: face_names_items.as_mut_ptr(), count: face_names_items.len() as _ };
        RawOfFontFamilyCapabilities { raw, _owned: (backend_owned, requested_family_owned, resolved_family_owned, face_names_owned, face_names_items) }
    }
}

/// `FontFamilyCapabilities` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfFontFamilyCapabilities {
    pub(crate) raw: cnativeapi::native_font_family_capabilities_t,
    _owned: (Option<CString>, Option<CString>, Option<CString>, Vec<CString>, Vec<*mut std::os::raw::c_char>),
}

/// One `FontManagerEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum FontManagerEvent {
    FontListChanged { added_families: Vec<String>, removed_families: Vec<String> },
}

impl FontManagerEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_font_manager_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_FONT_MANAGER_EVENT_TYPE_FONT_LIST_CHANGED => Self::FontListChanged { added_families: if raw.data.font_list_changed.added_families.items.is_null() { Vec::new() } else { (0..raw.data.font_list_changed.added_families.count as usize).map(|index| { let ptr = *raw.data.font_list_changed.added_families.items.add(index); if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() } }).collect() }, removed_families: if raw.data.font_list_changed.removed_families.items.is_null() { Vec::new() } else { (0..raw.data.font_list_changed.removed_families.count as usize).map(|index| { let ptr = *raw.data.font_list_changed.removed_families.items.add(index); if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() } }).collect() } },
            _ => return None,
        })
    }
}

pub struct FontManager;

impl FontManager {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_font_manager_is_supported()
        }
    }

    pub fn is_font_matching_supported() -> bool {
        unsafe {
            cnativeapi::native_font_manager_is_font_matching_supported()
        }
    }

    pub fn get_families() -> Vec<String> {
        unsafe {
            let mut list = cnativeapi::native_font_manager_get_families();
            let mut items = Vec::new();
            if !list.items.is_null() {
                for index in 0..list.count as isize {
                    let ptr = *list.items.offset(index);
                    items.push(if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() });
                }
            }
            cnativeapi::native_string_list_free(&mut list);
            items
        }
    }

    pub fn get_family_display_names() -> std::collections::HashMap<String, String> {
        unsafe {
            let mut raw = cnativeapi::native_font_manager_get_family_display_names();
            let mut entries = std::collections::HashMap::new();
            if !raw.keys.is_null() && !raw.values.is_null() {
                for index in 0..raw.count as isize {
                    let key = *raw.keys.offset(index);
                    let value = *raw.values.offset(index);
                    if key.is_null() {
                        continue;
                    }
                    entries.insert(
                        CStr::from_ptr(key).to_string_lossy().into_owned(),
                        if value.is_null() { String::new() } else { CStr::from_ptr(value).to_string_lossy().into_owned() },
                    );
                }
            }
            cnativeapi::native_string_map_free(&mut raw);
            entries
        }
    }

    pub fn get_family_info(family_name: &str) -> FontFamilyInfo {
        let family_name_native = CString::new(family_name).expect("string argument contains interior nul byte");
        unsafe {
            let mut raw = cnativeapi::native_font_manager_get_family_info(family_name_native.as_ptr());
            let result = FontFamilyInfo::from_raw(&raw);
            cnativeapi::native_font_family_info_free(&mut raw);
            result
        }
    }

    pub fn has_family(family_name: &str) -> bool {
        let family_name_native = CString::new(family_name).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_font_manager_has_family(family_name_native.as_ptr())
        }
    }

    pub fn resolve_font(options: &FontMatchOptions) -> FontMatchResult {
        let options_raw = options.to_raw();
        unsafe {
            let mut raw = cnativeapi::native_font_manager_resolve_font(options_raw.raw);
            let result = FontMatchResult::from_raw(&raw);
            cnativeapi::native_font_match_result_free(&mut raw);
            result
        }
    }

    pub fn get_family_capabilities(family_name: &str) -> FontFamilyCapabilities {
        let family_name_native = CString::new(family_name).expect("string argument contains interior nul byte");
        unsafe {
            let mut raw = cnativeapi::native_font_manager_get_family_capabilities(family_name_native.as_ptr());
            let result = FontFamilyCapabilities::from_raw(&raw);
            cnativeapi::native_font_family_capabilities_free(&mut raw);
            result
        }
    }

    pub fn get_family_face_at(family_name: &str, index: std::os::raw::c_ulong) -> FontFaceInfo {
        let family_name_native = CString::new(family_name).expect("string argument contains interior nul byte");
        unsafe {
            let mut raw = cnativeapi::native_font_manager_get_family_face_at(family_name_native.as_ptr(), index);
            let result = FontFaceInfo::from_raw(&raw);
            cnativeapi::native_font_face_info_free(&mut raw);
            result
        }
    }

    pub fn refresh() -> bool {
        unsafe {
            cnativeapi::native_font_manager_refresh()
        }
    }

    /// Registers `callback` for every `FontManagerEvent` this `FontManager` emits.
    pub fn add_listener(callback: impl Fn(&FontManagerEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_font_manager_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&FontManagerEvent) + Send + Sync>); if let Some(ev) = FontManagerEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&FontManagerEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_font_manager_add_listener(Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&FontManagerEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_font_manager_remove_listener(listener_id) } }

}

