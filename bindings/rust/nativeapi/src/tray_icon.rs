// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::geometry::{Rectangle, Size};
use crate::image::Image;
use crate::menu::Menu;
use crate::view::View;

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

pub type TrayIconId = u32;

define_enum!(ContextMenuTrigger, cnativeapi::native_context_menu_trigger_t, None, None => NATIVE_CONTEXT_MENU_TRIGGER_NONE = 0, Clicked => NATIVE_CONTEXT_MENU_TRIGGER_CLICKED = 1, RightClicked => NATIVE_CONTEXT_MENU_TRIGGER_RIGHT_CLICKED = 2, DoubleClicked => NATIVE_CONTEXT_MENU_TRIGGER_DOUBLE_CLICKED = 3);

define_enum!(TrayIconPosition, cnativeapi::native_tray_icon_position_t, Left, Left => NATIVE_TRAY_ICON_POSITION_LEFT = 0, Right => NATIVE_TRAY_ICON_POSITION_RIGHT = 1);

/// One `TrayIconEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum TrayIconEvent {
    Clicked { tray_icon_id: TrayIconId },
    RightClicked { tray_icon_id: TrayIconId },
    DoubleClicked { tray_icon_id: TrayIconId },
}

impl TrayIconEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_tray_icon_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_TRAY_ICON_EVENT_TYPE_CLICKED => Self::Clicked { tray_icon_id: raw.data.clicked.tray_icon_id },
            cnativeapi::NATIVE_TRAY_ICON_EVENT_TYPE_RIGHT_CLICKED => Self::RightClicked { tray_icon_id: raw.data.right_clicked.tray_icon_id },
            cnativeapi::NATIVE_TRAY_ICON_EVENT_TYPE_DOUBLE_CLICKED => Self::DoubleClicked { tray_icon_id: raw.data.double_clicked.tray_icon_id },
            _ => return None,
        })
    }
}

define_handle!(TrayIcon, TrayIconRef, cnativeapi::native_tray_icon_t, native_tray_icon_free, native_object = native_tray_icon_get_native_object);

impl TrayIcon {
    /// Creates a new `TrayIcon`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_tray_icon_create())
        }
    }

    /// Creates a new `TrayIcon`; returns `None` if the native side failed.
    pub fn with_identifier(identifier: &str) -> Option<Self> {
        let identifier_native = CString::new(identifier).expect("string argument contains interior nul byte");
        unsafe {
            Self::from_raw(cnativeapi::native_tray_icon_create_with_identifier(identifier_native.as_ptr()))
        }
    }

    /// Creates a new `TrayIcon`; returns `None` if the native side failed.
    ///
    /// # Safety
    /// Raw pointers must reference valid platform objects of the expected type.
    /// The caller must uphold the native API's thread and lifetime requirements,
    /// including keeping objects alive while the returned wrapper uses them.
    pub unsafe fn with_tray(tray: *mut std::ffi::c_void) -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_tray_icon_create_with_tray(tray))
        }
    }

    pub fn get_id(&self) -> TrayIconId {
        unsafe {
            cnativeapi::native_tray_icon_get_id(self.handle)
        }
    }

    pub fn identifier(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_tray_icon_get_identifier(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_icon(&self, image: Option<&Image>) {
        unsafe {
            cnativeapi::native_tray_icon_set_icon(self.handle, image.map_or(0, |value| value.as_raw()));
        }
    }

    pub fn icon(&self) -> Option<Image> {
        unsafe {
            Image::from_raw(cnativeapi::native_tray_icon_get_icon(self.handle))
        }
    }

    pub fn set_icon_template(&self, is_icon_template: bool) {
        unsafe {
            cnativeapi::native_tray_icon_set_icon_template(self.handle, is_icon_template);
        }
    }

    pub fn is_icon_template(&self) -> bool {
        unsafe {
            cnativeapi::native_tray_icon_is_icon_template(self.handle)
        }
    }

    pub fn set_icon_size(&self, size: &Size) {
        let size_raw = size.to_raw();
        unsafe {
            cnativeapi::native_tray_icon_set_icon_size(self.handle, size_raw.raw);
        }
    }

    pub fn icon_size(&self) -> Size {
        unsafe {
            let raw = cnativeapi::native_tray_icon_get_icon_size(self.handle);
            Size::from_raw(&raw)
        }
    }

    pub fn set_icon_position(&self, position: TrayIconPosition) {
        unsafe {
            cnativeapi::native_tray_icon_set_icon_position(self.handle, position.to_raw());
        }
    }

    pub fn icon_position(&self) -> TrayIconPosition {
        unsafe {
            TrayIconPosition::from_raw(cnativeapi::native_tray_icon_get_icon_position(self.handle))
        }
    }

    pub fn set_title(&self, title: Option<&str>) {
        let title_native = title.map(|value| CString::new(value).expect("string argument contains interior nul byte"));
        unsafe {
            cnativeapi::native_tray_icon_set_title(self.handle, title_native.as_ref().map_or(std::ptr::null(), |value| value.as_ptr()));
        }
    }

    pub fn get_title(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_tray_icon_get_title(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_tooltip(&self, tooltip: Option<&str>) {
        let tooltip_native = tooltip.map(|value| CString::new(value).expect("string argument contains interior nul byte"));
        unsafe {
            cnativeapi::native_tray_icon_set_tooltip(self.handle, tooltip_native.as_ref().map_or(std::ptr::null(), |value| value.as_ptr()));
        }
    }

    pub fn get_tooltip(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_tray_icon_get_tooltip(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_content_view(&self, view: Option<&View>) {
        unsafe {
            cnativeapi::native_tray_icon_set_content_view(self.handle, view.map_or(0, |value| value.as_raw()));
        }
    }

    pub fn content_view(&self) -> Option<View> {
        unsafe {
            View::from_raw(cnativeapi::native_tray_icon_get_content_view(self.handle))
        }
    }

    pub fn set_context_menu(&self, menu: Option<&Menu>) {
        unsafe {
            cnativeapi::native_tray_icon_set_context_menu(self.handle, menu.map_or(0, |value| value.as_raw()));
        }
    }

    pub fn get_context_menu(&self) -> Option<Menu> {
        unsafe {
            Menu::from_raw(cnativeapi::native_tray_icon_get_context_menu(self.handle))
        }
    }

    pub fn set_context_menu_trigger(&self, trigger: ContextMenuTrigger) {
        unsafe {
            cnativeapi::native_tray_icon_set_context_menu_trigger(self.handle, trigger.to_raw());
        }
    }

    pub fn get_context_menu_trigger(&self) -> ContextMenuTrigger {
        unsafe {
            ContextMenuTrigger::from_raw(cnativeapi::native_tray_icon_get_context_menu_trigger(self.handle))
        }
    }

    pub fn configure_platform_defaults(&self) {
        unsafe {
            cnativeapi::native_tray_icon_configure_platform_defaults(self.handle);
        }
    }

    pub fn get_bounds(&self) -> Rectangle {
        unsafe {
            let raw = cnativeapi::native_tray_icon_get_bounds(self.handle);
            Rectangle::from_raw(&raw)
        }
    }

    pub fn set_visible(&self, visible: bool) -> bool {
        unsafe {
            cnativeapi::native_tray_icon_set_visible(self.handle, visible)
        }
    }

    pub fn is_visible(&self) -> bool {
        unsafe {
            cnativeapi::native_tray_icon_is_visible(self.handle)
        }
    }

    pub fn open_context_menu(&self) -> bool {
        unsafe {
            cnativeapi::native_tray_icon_open_context_menu(self.handle)
        }
    }

    pub fn close_context_menu(&self) -> bool {
        unsafe {
            cnativeapi::native_tray_icon_close_context_menu(self.handle)
        }
    }

    /// Registers `callback` for every `TrayIconEvent` this `TrayIcon` emits.
    pub fn add_listener(&self, callback: impl Fn(&TrayIconEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_tray_icon_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&TrayIconEvent) + Send + Sync>); if let Some(ev) = TrayIconEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&TrayIconEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_tray_icon_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&TrayIconEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_tray_icon_remove_listener(self.handle, listener_id) } }

}

