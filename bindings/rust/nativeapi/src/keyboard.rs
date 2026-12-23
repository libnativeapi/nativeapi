// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

define_enum!(ModifierKey, cnativeapi::native_modifier_key_t, None, None => NATIVE_MODIFIER_KEY_NONE = 0, Shift => NATIVE_MODIFIER_KEY_SHIFT = 1, Ctrl => NATIVE_MODIFIER_KEY_CTRL = 2, Alt => NATIVE_MODIFIER_KEY_ALT = 4, Meta => NATIVE_MODIFIER_KEY_META = 8, Fn => NATIVE_MODIFIER_KEY_FN = 16, CapsLock => NATIVE_MODIFIER_KEY_CAPS_LOCK = 32, NumLock => NATIVE_MODIFIER_KEY_NUM_LOCK = 64, ScrollLock => NATIVE_MODIFIER_KEY_SCROLL_LOCK = 128);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct KeyboardAccelerator {
    pub modifiers: ModifierKey,
    pub key: Option<String>,
}

impl KeyboardAccelerator {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_keyboard_accelerator_t) -> Self {
        Self {
            modifiers: ModifierKey::from_raw(raw.modifiers),
            key: if raw.key.is_null() { None } else { Some(CStr::from_ptr(raw.key).to_string_lossy().into_owned()) },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfKeyboardAccelerator {
        let mut raw = cnativeapi::native_keyboard_accelerator_t::default();
        raw.modifiers = self.modifiers.to_raw();
        let key_owned = self.key.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.key = key_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        RawOfKeyboardAccelerator { raw, _owned: (key_owned, ()) }
    }
}

/// `KeyboardAccelerator` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfKeyboardAccelerator {
    pub(crate) raw: cnativeapi::native_keyboard_accelerator_t,
    _owned: (Option<CString>, ()),
}

/// One `KeyboardEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum KeyboardEvent {
    KeyPressed { keycode: i32 },
    KeyReleased { keycode: i32 },
    ModifierKeysChanged { keycode: i32, modifier_keys: u32 },
}

impl KeyboardEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_keyboard_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_KEYBOARD_EVENT_TYPE_KEY_PRESSED => Self::KeyPressed { keycode: raw.keycode },
            cnativeapi::NATIVE_KEYBOARD_EVENT_TYPE_KEY_RELEASED => Self::KeyReleased { keycode: raw.keycode },
            cnativeapi::NATIVE_KEYBOARD_EVENT_TYPE_MODIFIER_KEYS_CHANGED => Self::ModifierKeysChanged { keycode: raw.keycode, modifier_keys: raw.data.modifier_keys_changed.modifier_keys },
            _ => return None,
        })
    }
}

