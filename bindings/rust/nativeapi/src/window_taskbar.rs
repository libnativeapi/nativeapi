// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::image::Image;

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

pub type TaskbarThumbnailButtonId = u32;

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum TaskbarProgressState {
    None = 0,
    Indeterminate = 1,
    Normal = 2,
    Paused = 3,
    Error = 4,
}

impl TaskbarProgressState {
    pub(crate) fn from_raw(raw: cnativeapi::native_taskbar_progress_state_t) -> Self {
        match raw {
            cnativeapi::NATIVE_TASKBAR_PROGRESS_STATE_NONE => Self::None,
            cnativeapi::NATIVE_TASKBAR_PROGRESS_STATE_INDETERMINATE => Self::Indeterminate,
            cnativeapi::NATIVE_TASKBAR_PROGRESS_STATE_NORMAL => Self::Normal,
            cnativeapi::NATIVE_TASKBAR_PROGRESS_STATE_PAUSED => Self::Paused,
            cnativeapi::NATIVE_TASKBAR_PROGRESS_STATE_ERROR => Self::Error,
            _ => Self::None,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_taskbar_progress_state_t {
        self as cnativeapi::native_taskbar_progress_state_t
    }
}

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum TaskbarFlashTarget {
    All = 0,
    Caption = 1,
    Taskbar = 2,
}

impl TaskbarFlashTarget {
    pub(crate) fn from_raw(raw: cnativeapi::native_taskbar_flash_target_t) -> Self {
        match raw {
            cnativeapi::NATIVE_TASKBAR_FLASH_TARGET_ALL => Self::All,
            cnativeapi::NATIVE_TASKBAR_FLASH_TARGET_CAPTION => Self::Caption,
            cnativeapi::NATIVE_TASKBAR_FLASH_TARGET_TASKBAR => Self::Taskbar,
            _ => Self::All,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_taskbar_flash_target_t {
        self as cnativeapi::native_taskbar_flash_target_t
    }
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct TaskbarFlashOptions {
    pub target: TaskbarFlashTarget,
    pub count: i32,
    pub timeout_ms: i32,
    pub stop_on_foreground: bool,
}

impl TaskbarFlashOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_taskbar_flash_options_t) -> Self {
        Self {
            target: TaskbarFlashTarget::from_raw(raw.target),
            count: raw.count,
            timeout_ms: raw.timeout_ms,
            stop_on_foreground: raw.stop_on_foreground,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfTaskbarFlashOptions {
        let mut raw = cnativeapi::native_taskbar_flash_options_t::default();
        raw.target = self.target.to_raw();
        raw.count = self.count;
        raw.timeout_ms = self.timeout_ms;
        raw.stop_on_foreground = self.stop_on_foreground;
        RawOfTaskbarFlashOptions { raw, _owned: () }
    }
}

/// `TaskbarFlashOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfTaskbarFlashOptions {
    pub(crate) raw: cnativeapi::native_taskbar_flash_options_t,
    _owned: (),
}

/// One `TaskbarEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum TaskbarEvent {
    ThumbnailButtonClicked { button_id: TaskbarThumbnailButtonId },
}

impl TaskbarEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_taskbar_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_TASKBAR_EVENT_TYPE_THUMBNAIL_BUTTON_CLICKED => Self::ThumbnailButtonClicked { button_id: raw.data.thumbnail_button_clicked.button_id },
            _ => return None,
        })
    }
}

/// Owned handle to a native `TaskbarThumbnailButton`.
#[derive(Debug)]
#[repr(transparent)]
pub struct TaskbarThumbnailButton {
    handle: cnativeapi::native_taskbar_thumbnail_button_t,
}

impl TaskbarThumbnailButton {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_taskbar_thumbnail_button_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_taskbar_thumbnail_button_t {
        self.handle
    }

    /// Creates a new `TaskbarThumbnailButton`; returns `None` if the native side failed.
    pub fn new(icon: Option<&Image>, tooltip: &str) -> Option<Self> {
        let tooltip_native = CString::new(tooltip).expect("string argument contains interior nul byte");
        unsafe {
            Self::from_raw(cnativeapi::native_taskbar_thumbnail_button_create(icon.map_or(0, |value| value.as_raw()), tooltip_native.as_ptr()))
        }
    }

    pub fn id(&self) -> TaskbarThumbnailButtonId {
        unsafe {
            cnativeapi::native_taskbar_thumbnail_button_get_id(self.handle)
        }
    }

    pub fn set_icon(&self, icon: Option<&Image>) {
        unsafe {
            cnativeapi::native_taskbar_thumbnail_button_set_icon(self.handle, icon.map_or(0, |value| value.as_raw()));
        }
    }

    pub fn icon(&self) -> Option<Image> {
        unsafe {
            Image::from_raw(cnativeapi::native_taskbar_thumbnail_button_get_icon(self.handle))
        }
    }

    pub fn set_tooltip(&self, tooltip: &str) {
        let tooltip_native = CString::new(tooltip).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_taskbar_thumbnail_button_set_tooltip(self.handle, tooltip_native.as_ptr());
        }
    }

    pub fn tooltip(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_taskbar_thumbnail_button_get_tooltip(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_enabled(&self, is_enabled: bool) {
        unsafe {
            cnativeapi::native_taskbar_thumbnail_button_set_enabled(self.handle, is_enabled);
        }
    }

    pub fn is_enabled(&self) -> bool {
        unsafe {
            cnativeapi::native_taskbar_thumbnail_button_is_enabled(self.handle)
        }
    }

    pub fn set_visible(&self, is_visible: bool) {
        unsafe {
            cnativeapi::native_taskbar_thumbnail_button_set_visible(self.handle, is_visible);
        }
    }

    pub fn is_visible(&self) -> bool {
        unsafe {
            cnativeapi::native_taskbar_thumbnail_button_is_visible(self.handle)
        }
    }

    pub fn set_interactive(&self, is_interactive: bool) {
        unsafe {
            cnativeapi::native_taskbar_thumbnail_button_set_interactive(self.handle, is_interactive);
        }
    }

    pub fn is_interactive(&self) -> bool {
        unsafe {
            cnativeapi::native_taskbar_thumbnail_button_is_interactive(self.handle)
        }
    }

    pub fn set_has_background(&self, has_background: bool) {
        unsafe {
            cnativeapi::native_taskbar_thumbnail_button_set_has_background(self.handle, has_background);
        }
    }

    pub fn has_background(&self) -> bool {
        unsafe {
            cnativeapi::native_taskbar_thumbnail_button_has_background(self.handle)
        }
    }

    pub fn set_dismiss_on_click(&self, is_dismiss_on_click: bool) {
        unsafe {
            cnativeapi::native_taskbar_thumbnail_button_set_dismiss_on_click(self.handle, is_dismiss_on_click);
        }
    }

    pub fn is_dismiss_on_click(&self) -> bool {
        unsafe {
            cnativeapi::native_taskbar_thumbnail_button_is_dismiss_on_click(self.handle)
        }
    }

    /// Registers `callback` for every `TaskbarEvent` this `TaskbarThumbnailButton` emits.
    ///
    /// The closure is dropped on the main thread once the listener is removed
    /// or its emitter destroyed.
    pub fn add_listener(&self, callback: impl Fn(&TaskbarEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_taskbar_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() {
                return;
            }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let callback = &*(user_data as *const Box<dyn Fn(&TaskbarEvent) + Send + Sync>);
                if let Some(event) = TaskbarEvent::from_raw(&*event) {
                    callback(&event);
                }
            }));
        }
        let boxed: Box<Box<dyn Fn(&TaskbarEvent) + Send + Sync>> = Box::new(Box::new(callback));
        let user_data = Box::into_raw(boxed) as *mut std::ffi::c_void;
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut Box<dyn Fn(&TaskbarEvent) + Send + Sync>));
                }));
            }
        }
        unsafe { cnativeapi::native_taskbar_thumbnail_button_add_listener(self.handle, Some(trampoline), user_data, Some(release)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool {
        unsafe { cnativeapi::native_taskbar_thumbnail_button_remove_listener(self.handle, listener_id) }
    }

}

impl Drop for TaskbarThumbnailButton {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_taskbar_thumbnail_button_free(self.handle) };
        }
    }
}

/// A `TaskbarThumbnailButton` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct TaskbarThumbnailButtonRef(cnativeapi::native_taskbar_thumbnail_button_t);

impl TaskbarThumbnailButtonRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_taskbar_thumbnail_button_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_taskbar_thumbnail_button_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `TaskbarThumbnailButton` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&TaskbarThumbnailButton) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(TaskbarThumbnailButton { handle: self.0 });
        f(&borrowed)
    }
}

/// Owned handle to a native `WindowTaskbar`.
#[derive(Debug)]
#[repr(transparent)]
pub struct WindowTaskbar {
    handle: cnativeapi::native_window_taskbar_t,
}

impl WindowTaskbar {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_window_taskbar_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_window_taskbar_t {
        self.handle
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_window_taskbar_is_supported()
        }
    }

    pub fn get_max_thumbnail_button_count() -> std::os::raw::c_ulong {
        unsafe {
            cnativeapi::native_window_taskbar_get_max_thumbnail_button_count()
        }
    }

    pub fn set_progress_state(&self, state: TaskbarProgressState) -> bool {
        unsafe {
            cnativeapi::native_window_taskbar_set_progress_state(self.handle, state.to_raw())
        }
    }

    pub fn progress_state(&self) -> TaskbarProgressState {
        unsafe {
            TaskbarProgressState::from_raw(cnativeapi::native_window_taskbar_get_progress_state(self.handle))
        }
    }

    pub fn set_progress_value(&self, progress: f64) -> bool {
        unsafe {
            cnativeapi::native_window_taskbar_set_progress_value(self.handle, progress)
        }
    }

    pub fn progress_value(&self) -> f64 {
        unsafe {
            cnativeapi::native_window_taskbar_get_progress_value(self.handle)
        }
    }

    pub fn set_overlay_icon(&self, icon: Option<&Image>, description: &str) -> bool {
        let description_native = CString::new(description).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_window_taskbar_set_overlay_icon(self.handle, icon.map_or(0, |value| value.as_raw()), description_native.as_ptr())
        }
    }

    pub fn overlay_icon(&self) -> Option<Image> {
        unsafe {
            Image::from_raw(cnativeapi::native_window_taskbar_get_overlay_icon(self.handle))
        }
    }

    pub fn overlay_icon_description(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_window_taskbar_get_overlay_icon_description(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_thumbnail(&self, thumbnail: Option<&Image>) -> bool {
        unsafe {
            cnativeapi::native_window_taskbar_set_thumbnail(self.handle, thumbnail.map_or(0, |value| value.as_raw()))
        }
    }

    pub fn thumbnail(&self) -> Option<Image> {
        unsafe {
            Image::from_raw(cnativeapi::native_window_taskbar_get_thumbnail(self.handle))
        }
    }

    pub fn reset_thumbnail(&self) -> bool {
        unsafe {
            cnativeapi::native_window_taskbar_reset_thumbnail(self.handle)
        }
    }

    pub fn add_thumbnail_button(&self, button: Option<&TaskbarThumbnailButton>) -> bool {
        unsafe {
            cnativeapi::native_window_taskbar_add_thumbnail_button(self.handle, button.map_or(0, |value| value.as_raw()))
        }
    }

    pub fn insert_thumbnail_button(&self, index: std::os::raw::c_ulong, button: Option<&TaskbarThumbnailButton>) -> bool {
        unsafe {
            cnativeapi::native_window_taskbar_insert_thumbnail_button(self.handle, index, button.map_or(0, |value| value.as_raw()))
        }
    }

    pub fn remove_thumbnail_button(&self, button: Option<&TaskbarThumbnailButton>) -> bool {
        unsafe {
            cnativeapi::native_window_taskbar_remove_thumbnail_button(self.handle, button.map_or(0, |value| value.as_raw()))
        }
    }

    pub fn remove_thumbnail_button_by_id(&self, button_id: TaskbarThumbnailButtonId) -> bool {
        unsafe {
            cnativeapi::native_window_taskbar_remove_thumbnail_button_by_id(self.handle, button_id)
        }
    }

    pub fn remove_thumbnail_button_at(&self, index: std::os::raw::c_ulong) -> bool {
        unsafe {
            cnativeapi::native_window_taskbar_remove_thumbnail_button_at(self.handle, index)
        }
    }

    pub fn clear_thumbnail_buttons(&self) {
        unsafe {
            cnativeapi::native_window_taskbar_clear_thumbnail_buttons(self.handle);
        }
    }

    pub fn thumbnail_button_count(&self) -> std::os::raw::c_ulong {
        unsafe {
            cnativeapi::native_window_taskbar_get_thumbnail_button_count(self.handle)
        }
    }

    pub fn get_thumbnail_button_at(&self, index: std::os::raw::c_ulong) -> Option<TaskbarThumbnailButton> {
        unsafe {
            TaskbarThumbnailButton::from_raw(cnativeapi::native_window_taskbar_get_thumbnail_button_at(self.handle, index))
        }
    }

    pub fn get_thumbnail_button_by_id(&self, button_id: TaskbarThumbnailButtonId) -> Option<TaskbarThumbnailButton> {
        unsafe {
            TaskbarThumbnailButton::from_raw(cnativeapi::native_window_taskbar_get_thumbnail_button_by_id(self.handle, button_id))
        }
    }

    pub fn all_thumbnail_buttons(&self) -> Vec<TaskbarThumbnailButton> {
        unsafe {
            let mut list = cnativeapi::native_window_taskbar_get_all_thumbnail_buttons(self.handle);
            let mut items = Vec::new();
            if !list.taskbar_thumbnail_buttons.is_null() {
                for index in 0..list.count as isize {
                    if let Some(item) = TaskbarThumbnailButton::from_raw(*list.taskbar_thumbnail_buttons.offset(index)) {
                        items.push(item);
                    }
                }
            }
            // Handles are now owned by `items`; drop just the array.
            cnativeapi::native_taskbar_thumbnail_button_list_release(&mut list);
            items
        }
    }

    pub fn start_flashing(&self, options: &TaskbarFlashOptions) -> bool {
        let options_raw = options.to_raw();
        unsafe {
            cnativeapi::native_window_taskbar_start_flashing(self.handle, options_raw.raw)
        }
    }

    pub fn stop_flashing(&self) -> bool {
        unsafe {
            cnativeapi::native_window_taskbar_stop_flashing(self.handle)
        }
    }

    /// Registers `callback` for every `TaskbarEvent` this `WindowTaskbar` emits.
    ///
    /// The closure is dropped on the main thread once the listener is removed
    /// or its emitter destroyed.
    pub fn add_listener(&self, callback: impl Fn(&TaskbarEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_taskbar_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() {
                return;
            }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let callback = &*(user_data as *const Box<dyn Fn(&TaskbarEvent) + Send + Sync>);
                if let Some(event) = TaskbarEvent::from_raw(&*event) {
                    callback(&event);
                }
            }));
        }
        let boxed: Box<Box<dyn Fn(&TaskbarEvent) + Send + Sync>> = Box::new(Box::new(callback));
        let user_data = Box::into_raw(boxed) as *mut std::ffi::c_void;
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut Box<dyn Fn(&TaskbarEvent) + Send + Sync>));
                }));
            }
        }
        unsafe { cnativeapi::native_window_taskbar_add_listener(self.handle, Some(trampoline), user_data, Some(release)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool {
        unsafe { cnativeapi::native_window_taskbar_remove_listener(self.handle, listener_id) }
    }

}

impl Drop for WindowTaskbar {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_window_taskbar_free(self.handle) };
        }
    }
}

/// A `WindowTaskbar` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct WindowTaskbarRef(cnativeapi::native_window_taskbar_t);

impl WindowTaskbarRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_window_taskbar_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_window_taskbar_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `WindowTaskbar` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&WindowTaskbar) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(WindowTaskbar { handle: self.0 });
        f(&borrowed)
    }
}

