// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

pub type FileWatchId = u32;

define_enum!(FilePathKind, cnativeapi::native_file_path_kind_t, Unknown, Unknown => NATIVE_FILE_PATH_KIND_UNKNOWN = 0, File => NATIVE_FILE_PATH_KIND_FILE = 1, Directory => NATIVE_FILE_PATH_KIND_DIRECTORY = 2);

define_enum!(FileReadTextStatus, cnativeapi::native_file_read_text_status_t, Ok, Ok => NATIVE_FILE_READ_TEXT_STATUS_OK = 0, InvalidPath => NATIVE_FILE_READ_TEXT_STATUS_INVALID_PATH = 1, NotFound => NATIVE_FILE_READ_TEXT_STATUS_NOT_FOUND = 2, PermissionDenied => NATIVE_FILE_READ_TEXT_STATUS_PERMISSION_DENIED = 3, TooLarge => NATIVE_FILE_READ_TEXT_STATUS_TOO_LARGE = 4, InvalidUtf8 => NATIVE_FILE_READ_TEXT_STATUS_INVALID_UTF8 = 5, NotAFile => NATIVE_FILE_READ_TEXT_STATUS_NOT_A_FILE = 6, IoError => NATIVE_FILE_READ_TEXT_STATUS_IO_ERROR = 7, Unsupported => NATIVE_FILE_READ_TEXT_STATUS_UNSUPPORTED = 8);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct FileReadTextResult {
    pub status: FileReadTextStatus,
    pub content: Option<String>,
}

impl FileReadTextResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_file_read_text_result_t) -> Self {
        Self {
            status: FileReadTextStatus::from_raw(raw.status),
            content: if raw.content.is_null() { None } else { Some(CStr::from_ptr(raw.content).to_string_lossy().into_owned()) },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfFileReadTextResult {
        let mut raw = cnativeapi::native_file_read_text_result_t::default();
        raw.status = self.status.to_raw();
        let content_owned = self.content.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.content = content_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        RawOfFileReadTextResult { raw, _owned: (content_owned, ()) }
    }
}

/// `FileReadTextResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfFileReadTextResult {
    pub(crate) raw: cnativeapi::native_file_read_text_result_t,
    _owned: (Option<CString>, ()),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct DiskSpace {
    pub success: bool,
    pub total_bytes: u64,
    pub used_bytes: u64,
    pub available_bytes: u64,
}

impl DiskSpace {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_disk_space_t) -> Self {
        Self {
            success: raw.success,
            total_bytes: raw.total_bytes,
            used_bytes: raw.used_bytes,
            available_bytes: raw.available_bytes,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfDiskSpace {
        let mut raw = cnativeapi::native_disk_space_t::default();
        raw.success = self.success;
        raw.total_bytes = self.total_bytes;
        raw.used_bytes = self.used_bytes;
        raw.available_bytes = self.available_bytes;
        RawOfDiskSpace { raw, _owned: () }
    }
}

/// `DiskSpace` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfDiskSpace {
    pub(crate) raw: cnativeapi::native_disk_space_t,
    _owned: (),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct FileImportResult {
    pub status: FileReadTextStatus,
    pub local_path: Option<String>,
    pub display_name: Option<String>,
    pub mime_type: Option<String>,
    pub byte_size: i64,
}

impl FileImportResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_file_import_result_t) -> Self {
        Self {
            status: FileReadTextStatus::from_raw(raw.status),
            local_path: if raw.local_path.is_null() { None } else { Some(CStr::from_ptr(raw.local_path).to_string_lossy().into_owned()) },
            display_name: if raw.display_name.is_null() { None } else { Some(CStr::from_ptr(raw.display_name).to_string_lossy().into_owned()) },
            mime_type: if raw.mime_type.is_null() { None } else { Some(CStr::from_ptr(raw.mime_type).to_string_lossy().into_owned()) },
            byte_size: raw.byte_size,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfFileImportResult {
        let mut raw = cnativeapi::native_file_import_result_t::default();
        raw.status = self.status.to_raw();
        let local_path_owned = self.local_path.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.local_path = local_path_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let display_name_owned = self.display_name.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.display_name = display_name_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let mime_type_owned = self.mime_type.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.mime_type = mime_type_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.byte_size = self.byte_size;
        RawOfFileImportResult { raw, _owned: (local_path_owned, display_name_owned, mime_type_owned) }
    }
}

/// `FileImportResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfFileImportResult {
    pub(crate) raw: cnativeapi::native_file_import_result_t,
    _owned: (Option<CString>, Option<CString>, Option<CString>),
}

/// One `FileWatchEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum FileWatchEvent {
    Changed { watch_id: FileWatchId, path: Option<String> },
}

impl FileWatchEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_file_watch_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_FILE_WATCH_EVENT_TYPE_CHANGED => Self::Changed { watch_id: raw.watch_id, path: if raw.path.is_null() { None } else { Some(CStr::from_ptr(raw.path).to_string_lossy().into_owned()) } },
            _ => return None,
        })
    }
}

pub struct FileManager;

impl FileManager {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_file_manager_is_supported()
        }
    }

    pub fn get_path_kind(path: &str) -> FilePathKind {
        if path.contains('\0') { return FilePathKind::Unknown; }
        let path_native = CString::new(path).expect("string argument contains interior nul byte");
        unsafe {
            FilePathKind::from_raw(cnativeapi::native_file_manager_get_path_kind(path_native.as_ptr()))
        }
    }

    pub fn is_disk_space_supported() -> bool {
        unsafe {
            cnativeapi::native_file_manager_is_disk_space_supported()
        }
    }

    pub fn get_disk_mount_points() -> Vec<String> {
        unsafe {
            let mut list = cnativeapi::native_file_manager_get_disk_mount_points();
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

    pub fn get_disk_space_for_path(path: &str) -> DiskSpace {
        let path_native = CString::new(path).expect("string argument contains interior nul byte");
        unsafe {
            let raw = cnativeapi::native_file_manager_get_disk_space_for_path(path_native.as_ptr());
            DiskSpace::from_raw(&raw)
        }
    }

    pub fn is_directory_watching_supported() -> bool {
        unsafe {
            cnativeapi::native_file_manager_is_directory_watching_supported()
        }
    }

    pub fn reveal(path: &str) -> bool {
        let path_native = CString::new(path).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_file_manager_reveal(path_native.as_ptr())
        }
    }

    pub fn open_path(path: &str) -> bool {
        let path_native = CString::new(path).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_file_manager_open_path(path_native.as_ptr())
        }
    }

    pub fn move_to_trash(path: &str) -> bool {
        let path_native = CString::new(path).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_file_manager_move_to_trash(path_native.as_ptr())
        }
    }

    pub fn open_path_with_application(path: &str, application_path: &str) -> bool {
        let path_native = CString::new(path).expect("string argument contains interior nul byte");
        let application_path_native = CString::new(application_path).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_file_manager_open_path_with_application(path_native.as_ptr(), application_path_native.as_ptr())
        }
    }

    pub fn watch_directory(path: &str) -> FileWatchId {
        let path_native = CString::new(path).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_file_manager_watch_directory(path_native.as_ptr())
        }
    }

    pub fn unwatch_directory(watch_id: FileWatchId) -> bool {
        unsafe {
            cnativeapi::native_file_manager_unwatch_directory(watch_id)
        }
    }

    pub fn is_watching_directory(watch_id: FileWatchId) -> bool {
        unsafe {
            cnativeapi::native_file_manager_is_watching_directory(watch_id)
        }
    }

    pub fn read_utf8_text_file(path: &str, max_bytes: std::os::raw::c_ulong) -> FileReadTextResult {
        let path_native = CString::new(path).expect("string argument contains interior nul byte");
        unsafe {
            let mut raw = cnativeapi::native_file_manager_read_utf8_text_file(path_native.as_ptr(), max_bytes);
            let result = FileReadTextResult::from_raw(&raw);
            cnativeapi::native_file_read_text_result_free(&mut raw);
            result
        }
    }

    pub fn write_private_utf8_text_file_atomically(path: &str, text: &str) -> bool {
        let path_native = CString::new(path).expect("string argument contains interior nul byte");
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_file_manager_write_private_utf8_text_file_atomically(path_native.as_ptr(), text_native.as_ptr())
        }
    }

    pub fn get_user_config_directory() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_file_manager_get_user_config_directory();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn get_user_state_directory() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_file_manager_get_user_state_directory();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn get_documents_directory() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_file_manager_get_documents_directory();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn get_cache_directory() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_file_manager_get_cache_directory();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn get_temp_directory() -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_file_manager_get_temp_directory();
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn import_uri_to_cache_async(uri: &str, callback: impl Fn(FileImportResult) + Send + Sync + 'static) {
        let uri_native = CString::new(uri).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(arg0: *const cnativeapi::native_file_import_result_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg0.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(FileImportResult) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(FileImportResult::from_raw(&(*arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(FileImportResult) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_file_manager_import_uri_to_cache_async(uri_native.as_ptr(), Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(FileImportResult) + Send + Sync>>));
        }
    }

    pub fn export_file_to_uri_async(source_path: &str, destination_uri: &str, callback: impl Fn(bool) + Send + Sync + 'static) {
        let source_path_native = CString::new(source_path).expect("string argument contains interior nul byte");
        let destination_uri_native = CString::new(destination_uri).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(arg0: bool, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_file_manager_export_file_to_uri_async(source_path_native.as_ptr(), destination_uri_native.as_ptr(), Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>));
        }
    }

    /// Registers `callback` for every `FileWatchEvent` this `FileManager` emits.
    pub fn add_listener(callback: impl Fn(&FileWatchEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_file_watch_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&FileWatchEvent) + Send + Sync>); if let Some(ev) = FileWatchEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&FileWatchEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_file_manager_add_listener(Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&FileWatchEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_file_manager_remove_listener(listener_id) } }

}

