// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::geometry::Size;

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ImageRGBABuffer {
    pub width: i32,
    pub height: i32,
    pub pixels: Vec<u8>,
}

impl ImageRGBABuffer {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_image_rgba_buffer_t) -> Self {
        Self {
            width: raw.width,
            height: raw.height,
            pixels: crate::support::read_bytes(raw.pixels),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfImageRGBABuffer {
        let mut raw = cnativeapi::native_image_rgba_buffer_t::default();
        raw.width = self.width;
        raw.height = self.height;
        let mut pixels_owned = self.pixels.clone();
        raw.pixels = cnativeapi::native_bytes_t { data: if pixels_owned.is_empty() { std::ptr::null_mut() } else { pixels_owned.as_mut_ptr() }, length: pixels_owned.len() };
        RawOfImageRGBABuffer { raw, _owned: (pixels_owned, ()) }
    }
}

/// `ImageRGBABuffer` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfImageRGBABuffer {
    pub(crate) raw: cnativeapi::native_image_rgba_buffer_t,
    _owned: (Vec<u8>, ()),
}

define_handle!(Image, ImageRef, cnativeapi::native_image_t, native_image_free, native_object = native_image_get_native_object);

impl Image {
    pub fn from_file(file_path: &str) -> Option<Image> {
        let file_path_native = CString::new(file_path).expect("string argument contains interior nul byte");
        unsafe {
            Image::from_raw(cnativeapi::native_image_from_file(file_path_native.as_ptr()))
        }
    }

    pub fn from_base64(base64_data: &str) -> Option<Image> {
        let base64_data_native = CString::new(base64_data).expect("string argument contains interior nul byte");
        unsafe {
            Image::from_raw(cnativeapi::native_image_from_base64(base64_data_native.as_ptr()))
        }
    }

    pub fn from_bytes(data: &[u8]) -> Option<Image> {
        unsafe {
            Image::from_raw(cnativeapi::native_image_from_bytes(crate::support::bytes_view(data)))
        }
    }

    pub fn size(&self) -> Size {
        unsafe {
            let raw = cnativeapi::native_image_get_size(self.handle);
            Size::from_raw(&raw)
        }
    }

    pub fn format(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_image_get_format(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn to_base64(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_image_to_base64(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn to_png_data(&self) -> Vec<u8> {
        unsafe {
            let raw = cnativeapi::native_image_to_png_data(self.handle);
            let value = crate::support::read_bytes(raw);
            cnativeapi::free_native_bytes(raw);
            value
        }
    }

    pub fn make_thumbnail(&self, max_pixel_size: i32) -> Option<Image> {
        unsafe {
            Image::from_raw(cnativeapi::native_image_make_thumbnail(self.handle, max_pixel_size))
        }
    }

    pub fn decode_oriented_rgba(&self, max_dimension: i32) -> ImageRGBABuffer {
        unsafe {
            let mut raw = cnativeapi::native_image_decode_oriented_rgba(self.handle, max_dimension);
            let result = ImageRGBABuffer::from_raw(&raw);
            cnativeapi::native_image_rgba_buffer_free(&mut raw);
            result
        }
    }

    pub fn save_to_file(&self, file_path: &str) -> bool {
        let file_path_native = CString::new(file_path).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_image_save_to_file(self.handle, file_path_native.as_ptr())
        }
    }

}

