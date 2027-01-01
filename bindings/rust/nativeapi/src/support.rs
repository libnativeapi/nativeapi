// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]

use std::ffi::{c_void, CStr};
use std::panic::{catch_unwind, AssertUnwindSafe};

pub(crate) struct DeliveryGuard(cnativeapi::native_event_delivery_t, bool);

impl DeliveryGuard {
    pub(crate) fn new(delivery: cnativeapi::native_event_delivery_t) -> Self {
        Self(delivery, false)
    }
    pub(crate) fn accept(&mut self) {
        self.1 = true;
    }
}

impl Drop for DeliveryGuard {
    fn drop(&mut self) {
        unsafe { cnativeapi::native_event_delivery_complete(self.0, self.1); }
    }
}

pub(crate) fn box_user_data<T>(value: T) -> *mut c_void {
    Box::into_raw(Box::new(value)) as *mut c_void
}

pub(crate) unsafe extern "C" fn release_user_data<T>(user_data: *mut c_void) {
    if !user_data.is_null() {
        let _ = catch_unwind(AssertUnwindSafe(|| {
            drop(Box::from_raw(user_data as *mut T));
        }));
    }
}

pub(crate) unsafe fn read_c_string(ptr: *const std::os::raw::c_char) -> Option<String> {
    if ptr.is_null() { None } else { Some(CStr::from_ptr(ptr).to_string_lossy().into_owned()) }
}

pub(crate) unsafe fn read_string_list(list: &cnativeapi::native_string_list_t) -> Vec<String> {
    if list.items.is_null() {
        return Vec::new();
    }
    (0..list.count as usize)
        .map(|i| {
            let ptr = *list.items.add(i);
            if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() }
        })
        .collect()
}

pub(crate) unsafe fn read_string_map(map: &cnativeapi::native_string_map_t) -> std::collections::HashMap<String, String> {
    let mut entries = std::collections::HashMap::new();
    if map.keys.is_null() || map.values.is_null() || map.count <= 0 {
        return entries;
    }
    for i in 0..map.count as usize {
        let key = *map.keys.add(i);
        if key.is_null() {
            continue;
        }
        let value = *map.values.add(i);
        entries.insert(
            CStr::from_ptr(key).to_string_lossy().into_owned(),
            if value.is_null() { String::new() } else { CStr::from_ptr(value).to_string_lossy().into_owned() },
        );
    }
    entries
}

pub(crate) unsafe fn read_bytes(bytes: cnativeapi::native_bytes_t) -> Vec<u8> {
    if bytes.data.is_null() || bytes.length == 0 {
        Vec::new()
    } else {
        std::slice::from_raw_parts(bytes.data, bytes.length).to_vec()
    }
}

pub(crate) unsafe fn read_bytes_view(view: cnativeapi::native_bytes_view_t) -> Vec<u8> {
    if view.data.is_null() || view.length == 0 {
        Vec::new()
    } else {
        std::slice::from_raw_parts(view.data, view.length).to_vec()
    }
}

pub(crate) fn bytes_view(slice: &[u8]) -> cnativeapi::native_bytes_view_t {
    cnativeapi::native_bytes_view_t {
        data: if slice.is_empty() { std::ptr::null() } else { slice.as_ptr() },
        length: slice.len(),
    }
}

macro_rules! define_enum {
    ($name:ident, $c_ty:ty, $fallback:ident, $($variant:ident => $c_const:ident = $val:expr),* $(,)?) => {
        #[repr(i32)]
        #[derive(Debug, Copy, Clone, PartialEq, Eq)]
        pub enum $name { $($variant = $val),* }
        impl $name {
            pub(crate) fn from_raw(raw: $c_ty) -> Self {
                match raw { $(cnativeapi::$c_const => Self::$variant,)* _ => Self::$fallback }
            }
            pub(crate) fn to_raw(self) -> $c_ty { self as $c_ty }
        }
    };
}

macro_rules! define_handle {
    ($name:ident, $ref_name:ident, $c_ty:ty, $free_fn:ident $(, base = $base:ident)? $(, native_object = $native_obj:ident)?) => {
        #[derive(Debug)]
        #[repr(transparent)]
        pub struct $name { handle: $c_ty }
        impl $name {
            /// Adopts a handle returned by the C API.
            ///
            /// # Safety
            /// `handle` must be a live handle that is not owned elsewhere.
            pub unsafe fn from_raw(handle: $c_ty) -> Option<Self> {
                (handle != 0).then_some(Self { handle })
            }
            /// Borrows the underlying C handle.
            pub fn as_raw(&self) -> $c_ty { self.handle }
            $(
                /// Platform-specific native object behind this handle.
                pub fn native_object(&self) -> *mut std::ffi::c_void {
                    unsafe { cnativeapi::$native_obj(self.handle) }
                }
            )?
        }
        $(
            impl std::ops::Deref for $name {
                type Target = $base;
                fn deref(&self) -> &$base { unsafe { &*(self as *const $name as *const $base) } }
            }
            impl AsRef<$base> for $name { fn as_ref(&self) -> &$base { self } }
        )?
        impl Drop for $name {
            fn drop(&mut self) {
                if self.handle != 0 { unsafe { cnativeapi::$free_fn(self.handle) }; }
            }
        }
        #[derive(Debug, Clone, Copy, PartialEq, Eq)]
        pub struct $ref_name($c_ty);
        impl $ref_name {
            pub(crate) fn from_raw(handle: $c_ty) -> Self { Self(handle) }
            pub fn as_raw(&self) -> $c_ty { self.0 }
            pub fn with<R>(&self, f: impl FnOnce(&$name) -> R) -> R {
                let borrowed = std::mem::ManuallyDrop::new($name { handle: self.0 });
                f(&borrowed)
            }
        }
    };
}
