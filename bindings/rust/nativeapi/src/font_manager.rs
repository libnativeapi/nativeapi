// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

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

    pub fn refresh() -> bool {
        unsafe {
            cnativeapi::native_font_manager_refresh()
        }
    }

    /// Registers `callback` for every `FontManagerEvent` this `FontManager` emits.
    ///
    /// The closure is dropped on the main thread once the listener is removed
    /// or its emitter destroyed.
    pub fn add_listener(callback: impl Fn(&FontManagerEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_font_manager_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() {
                return;
            }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let callback = &*(user_data as *const Box<dyn Fn(&FontManagerEvent) + Send + Sync>);
                if let Some(event) = FontManagerEvent::from_raw(&*event) {
                    callback(&event);
                }
            }));
        }
        let boxed: Box<Box<dyn Fn(&FontManagerEvent) + Send + Sync>> = Box::new(Box::new(callback));
        let user_data = Box::into_raw(boxed) as *mut std::ffi::c_void;
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut Box<dyn Fn(&FontManagerEvent) + Send + Sync>));
                }));
            }
        }
        unsafe { cnativeapi::native_font_manager_add_listener(Some(trampoline), user_data, Some(release)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool {
        unsafe { cnativeapi::native_font_manager_remove_listener(listener_id) }
    }

}

