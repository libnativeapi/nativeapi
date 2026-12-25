// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

define_enum!(HapticImpactStyle, cnativeapi::native_haptic_impact_style_t, Medium, Medium => NATIVE_HAPTIC_IMPACT_STYLE_MEDIUM = 0, Light => NATIVE_HAPTIC_IMPACT_STYLE_LIGHT = 1, Heavy => NATIVE_HAPTIC_IMPACT_STYLE_HEAVY = 2, Soft => NATIVE_HAPTIC_IMPACT_STYLE_SOFT = 3, Rigid => NATIVE_HAPTIC_IMPACT_STYLE_RIGID = 4);

define_enum!(HapticNotificationType, cnativeapi::native_haptic_notification_type_t, Success, Success => NATIVE_HAPTIC_NOTIFICATION_TYPE_SUCCESS = 0, Warning => NATIVE_HAPTIC_NOTIFICATION_TYPE_WARNING = 1, Error => NATIVE_HAPTIC_NOTIFICATION_TYPE_ERROR = 2);

pub struct Haptics;

impl Haptics {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_haptics_is_supported()
        }
    }

    pub fn is_custom_vibration_supported() -> bool {
        unsafe {
            cnativeapi::native_haptics_is_custom_vibration_supported()
        }
    }

    pub fn prepare() {
        unsafe {
            cnativeapi::native_haptics_prepare();
        }
    }

    pub fn impact(style: HapticImpactStyle) -> bool {
        unsafe {
            cnativeapi::native_haptics_impact(style.to_raw())
        }
    }

    pub fn notify(r#type: HapticNotificationType) -> bool {
        unsafe {
            cnativeapi::native_haptics_notify(r#type.to_raw())
        }
    }

    pub fn selection_changed() -> bool {
        unsafe {
            cnativeapi::native_haptics_selection_changed()
        }
    }

    pub fn vibrate(duration_ms: i64, intensity: f64) -> bool {
        unsafe {
            cnativeapi::native_haptics_vibrate(duration_ms, intensity)
        }
    }

    pub fn cancel() {
        unsafe {
            cnativeapi::native_haptics_cancel();
        }
    }

}

