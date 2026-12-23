// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::geometry::{Point, Rectangle, Size};

pub type DisplayId = u32;

define_enum!(DisplayOrientation, cnativeapi::native_display_orientation_t, Portrait, Portrait => NATIVE_DISPLAY_ORIENTATION_PORTRAIT = 0, Landscape => NATIVE_DISPLAY_ORIENTATION_LANDSCAPE = 90, PortraitFlipped => NATIVE_DISPLAY_ORIENTATION_PORTRAIT_FLIPPED = 180, LandscapeFlipped => NATIVE_DISPLAY_ORIENTATION_LANDSCAPE_FLIPPED = 270);

/// One `DisplayEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum DisplayEvent {
    Added { display: DisplayRef },
    Removed { display: DisplayRef },
    Changed { display: DisplayRef },
}

impl DisplayEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_display_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_DISPLAY_EVENT_TYPE_ADDED => Self::Added { display: DisplayRef::from_raw(raw.display) },
            cnativeapi::NATIVE_DISPLAY_EVENT_TYPE_REMOVED => Self::Removed { display: DisplayRef::from_raw(raw.display) },
            cnativeapi::NATIVE_DISPLAY_EVENT_TYPE_CHANGED => Self::Changed { display: DisplayRef::from_raw(raw.display) },
            _ => return None,
        })
    }
}

define_handle!(Display, DisplayRef, cnativeapi::native_display_t, native_display_free, native_object = native_display_get_native_object);

impl Display {
    /// Creates a new `Display`; returns `None` if the native side failed.
    ///
    /// # Safety
    /// Raw pointers must reference valid platform objects of the expected type.
    /// The caller must uphold the native API's thread and lifetime requirements,
    /// including keeping objects alive while the returned wrapper uses them.
    pub unsafe fn new(display: *mut std::ffi::c_void) -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_display_create(display))
        }
    }

    pub fn id(&self) -> DisplayId {
        unsafe {
            cnativeapi::native_display_get_id(self.handle)
        }
    }

    pub fn name(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_display_get_name(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn position(&self) -> Point {
        unsafe {
            let raw = cnativeapi::native_display_get_position(self.handle);
            Point::from_raw(&raw)
        }
    }

    pub fn size(&self) -> Size {
        unsafe {
            let raw = cnativeapi::native_display_get_size(self.handle);
            Size::from_raw(&raw)
        }
    }

    pub fn work_area(&self) -> Rectangle {
        unsafe {
            let raw = cnativeapi::native_display_get_work_area(self.handle);
            Rectangle::from_raw(&raw)
        }
    }

    pub fn scale_factor(&self) -> f64 {
        unsafe {
            cnativeapi::native_display_get_scale_factor(self.handle)
        }
    }

    pub fn is_primary(&self) -> bool {
        unsafe {
            cnativeapi::native_display_is_primary(self.handle)
        }
    }

    pub fn orientation(&self) -> DisplayOrientation {
        unsafe {
            DisplayOrientation::from_raw(cnativeapi::native_display_get_orientation(self.handle))
        }
    }

    pub fn refresh_rate(&self) -> i32 {
        unsafe {
            cnativeapi::native_display_get_refresh_rate(self.handle)
        }
    }

    pub fn bit_depth(&self) -> i32 {
        unsafe {
            cnativeapi::native_display_get_bit_depth(self.handle)
        }
    }

}

