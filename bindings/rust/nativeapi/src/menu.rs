// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::image::Image;
use crate::keyboard::KeyboardAccelerator;
use crate::placement::Placement;
use crate::positioning_strategy::PositioningStrategy;

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

pub type MenuId = u32;

pub type MenuItemId = u32;

define_enum!(MenuItemRole, cnativeapi::native_menu_item_role_t, None, None => NATIVE_MENU_ITEM_ROLE_NONE = 0, About => NATIVE_MENU_ITEM_ROLE_ABOUT = 1, Services => NATIVE_MENU_ITEM_ROLE_SERVICES = 2, Hide => NATIVE_MENU_ITEM_ROLE_HIDE = 3, HideOthers => NATIVE_MENU_ITEM_ROLE_HIDE_OTHERS = 4, ShowAll => NATIVE_MENU_ITEM_ROLE_SHOW_ALL = 5, Quit => NATIVE_MENU_ITEM_ROLE_QUIT = 6, Undo => NATIVE_MENU_ITEM_ROLE_UNDO = 7, Redo => NATIVE_MENU_ITEM_ROLE_REDO = 8, Cut => NATIVE_MENU_ITEM_ROLE_CUT = 9, Copy => NATIVE_MENU_ITEM_ROLE_COPY = 10, Paste => NATIVE_MENU_ITEM_ROLE_PASTE = 11, PasteAndMatchStyle => NATIVE_MENU_ITEM_ROLE_PASTE_AND_MATCH_STYLE = 12, Delete => NATIVE_MENU_ITEM_ROLE_DELETE = 13, SelectAll => NATIVE_MENU_ITEM_ROLE_SELECT_ALL = 14, Find => NATIVE_MENU_ITEM_ROLE_FIND = 15, FindNext => NATIVE_MENU_ITEM_ROLE_FIND_NEXT = 16, FindPrevious => NATIVE_MENU_ITEM_ROLE_FIND_PREVIOUS = 17, UseSelectionForFind => NATIVE_MENU_ITEM_ROLE_USE_SELECTION_FOR_FIND = 18, Spelling => NATIVE_MENU_ITEM_ROLE_SPELLING = 19, CheckSpelling => NATIVE_MENU_ITEM_ROLE_CHECK_SPELLING = 20, CheckSpellingWhileTyping => NATIVE_MENU_ITEM_ROLE_CHECK_SPELLING_WHILE_TYPING = 21, CloseWindow => NATIVE_MENU_ITEM_ROLE_CLOSE_WINDOW = 22, Minimize => NATIVE_MENU_ITEM_ROLE_MINIMIZE = 23, Zoom => NATIVE_MENU_ITEM_ROLE_ZOOM = 24, ToggleFullScreen => NATIVE_MENU_ITEM_ROLE_TOGGLE_FULL_SCREEN = 25, BringAllToFront => NATIVE_MENU_ITEM_ROLE_BRING_ALL_TO_FRONT = 26, Windows => NATIVE_MENU_ITEM_ROLE_WINDOWS = 27, Help => NATIVE_MENU_ITEM_ROLE_HELP = 28, FindAndReplace => NATIVE_MENU_ITEM_ROLE_FIND_AND_REPLACE = 29, JumpToSelection => NATIVE_MENU_ITEM_ROLE_JUMP_TO_SELECTION = 30, CheckGrammarWithSpelling => NATIVE_MENU_ITEM_ROLE_CHECK_GRAMMAR_WITH_SPELLING = 31, CorrectSpellingAutomatically => NATIVE_MENU_ITEM_ROLE_CORRECT_SPELLING_AUTOMATICALLY = 32, ShowSubstitutions => NATIVE_MENU_ITEM_ROLE_SHOW_SUBSTITUTIONS = 33, SmartCopyPaste => NATIVE_MENU_ITEM_ROLE_SMART_COPY_PASTE = 34, SmartQuotes => NATIVE_MENU_ITEM_ROLE_SMART_QUOTES = 35, SmartDashes => NATIVE_MENU_ITEM_ROLE_SMART_DASHES = 36, SmartLinks => NATIVE_MENU_ITEM_ROLE_SMART_LINKS = 37, DataDetectors => NATIVE_MENU_ITEM_ROLE_DATA_DETECTORS = 38, TextReplacement => NATIVE_MENU_ITEM_ROLE_TEXT_REPLACEMENT = 39, Uppercase => NATIVE_MENU_ITEM_ROLE_UPPERCASE = 40, Lowercase => NATIVE_MENU_ITEM_ROLE_LOWERCASE = 41, Capitalize => NATIVE_MENU_ITEM_ROLE_CAPITALIZE = 42, StartSpeaking => NATIVE_MENU_ITEM_ROLE_START_SPEAKING = 43, StopSpeaking => NATIVE_MENU_ITEM_ROLE_STOP_SPEAKING = 44);

define_enum!(MenuBackend, cnativeapi::native_menu_backend_t, Native, Native => NATIVE_MENU_BACKEND_NATIVE = 0, WinUi3 => NATIVE_MENU_BACKEND_WIN_UI3 = 1);

define_enum!(MenuItemType, cnativeapi::native_menu_item_type_t, Normal, Normal => NATIVE_MENU_ITEM_TYPE_NORMAL = 0, Checkbox => NATIVE_MENU_ITEM_TYPE_CHECKBOX = 1, Radio => NATIVE_MENU_ITEM_TYPE_RADIO = 2, Separator => NATIVE_MENU_ITEM_TYPE_SEPARATOR = 3, Submenu => NATIVE_MENU_ITEM_TYPE_SUBMENU = 4);

define_enum!(MenuItemState, cnativeapi::native_menu_item_state_t, Unchecked, Unchecked => NATIVE_MENU_ITEM_STATE_UNCHECKED = 0, Checked => NATIVE_MENU_ITEM_STATE_CHECKED = 1, Mixed => NATIVE_MENU_ITEM_STATE_MIXED = 2);

/// One `MenuEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum MenuEvent {
    Opened { menu_id: MenuId },
    Closed { menu_id: MenuId },
    ItemClicked { item_id: MenuItemId },
    ItemSubmenuOpened { item_id: MenuItemId },
    ItemSubmenuClosed { item_id: MenuItemId },
    ItemValidating { item_id: MenuItemId },
}

impl MenuEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_menu_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_MENU_EVENT_TYPE_OPENED => Self::Opened { menu_id: raw.data.opened.menu_id },
            cnativeapi::NATIVE_MENU_EVENT_TYPE_CLOSED => Self::Closed { menu_id: raw.data.closed.menu_id },
            cnativeapi::NATIVE_MENU_EVENT_TYPE_ITEM_CLICKED => Self::ItemClicked { item_id: raw.data.item_clicked.item_id },
            cnativeapi::NATIVE_MENU_EVENT_TYPE_ITEM_SUBMENU_OPENED => Self::ItemSubmenuOpened { item_id: raw.data.item_submenu_opened.item_id },
            cnativeapi::NATIVE_MENU_EVENT_TYPE_ITEM_SUBMENU_CLOSED => Self::ItemSubmenuClosed { item_id: raw.data.item_submenu_closed.item_id },
            cnativeapi::NATIVE_MENU_EVENT_TYPE_ITEM_VALIDATING => Self::ItemValidating { item_id: raw.data.item_validating.item_id },
            _ => return None,
        })
    }
}

define_handle!(MenuItem, MenuItemRef, cnativeapi::native_menu_item_t, native_menu_item_free, native_object = native_menu_item_get_native_object);

impl MenuItem {
    /// Creates a new `MenuItem`; returns `None` if the native side failed.
    pub fn with_label_and_type(label: &str, r#type: MenuItemType) -> Option<Self> {
        let label_native = CString::new(label).expect("string argument contains interior nul byte");
        unsafe {
            Self::from_raw(cnativeapi::native_menu_item_create_with_label_and_type(label_native.as_ptr(), r#type.to_raw()))
        }
    }

    /// Creates a new `MenuItem`; returns `None` if the native side failed.
    ///
    /// # Safety
    /// Raw pointers must reference valid platform objects of the expected type.
    /// The caller must uphold the native API's thread and lifetime requirements,
    /// including keeping objects alive while the returned wrapper uses them.
    pub unsafe fn with_native_item(native_item: *mut std::ffi::c_void) -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_menu_item_create_with_native_item(native_item))
        }
    }

    pub fn id(&self) -> MenuItemId {
        unsafe {
            cnativeapi::native_menu_item_get_id(self.handle)
        }
    }

    pub fn r#type(&self) -> MenuItemType {
        unsafe {
            MenuItemType::from_raw(cnativeapi::native_menu_item_get_type(self.handle))
        }
    }

    pub fn set_label(&self, label: Option<&str>) {
        let label_native = label.map(|value| CString::new(value).expect("string argument contains interior nul byte"));
        unsafe {
            cnativeapi::native_menu_item_set_label(self.handle, label_native.as_ref().map_or(std::ptr::null(), |value| value.as_ptr()));
        }
    }

    pub fn label(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_menu_item_get_label(self.handle);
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
            cnativeapi::native_menu_item_set_icon(self.handle, image.map_or(0, |value| value.as_raw()));
        }
    }

    pub fn icon(&self) -> Option<Image> {
        unsafe {
            Image::from_raw(cnativeapi::native_menu_item_get_icon(self.handle))
        }
    }

    pub fn set_tooltip(&self, tooltip: Option<&str>) {
        let tooltip_native = tooltip.map(|value| CString::new(value).expect("string argument contains interior nul byte"));
        unsafe {
            cnativeapi::native_menu_item_set_tooltip(self.handle, tooltip_native.as_ref().map_or(std::ptr::null(), |value| value.as_ptr()));
        }
    }

    pub fn tooltip(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_menu_item_get_tooltip(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_accelerator(&self, accelerator: Option<&KeyboardAccelerator>) {
        let accelerator_raw = accelerator.map(|value| value.to_raw());
        unsafe {
            cnativeapi::native_menu_item_set_accelerator(self.handle, accelerator_raw.as_ref().map_or(std::ptr::null(), |value| &value.raw as *const _));
        }
    }

    pub fn accelerator(&self) -> KeyboardAccelerator {
        unsafe {
            let mut raw = cnativeapi::native_menu_item_get_accelerator(self.handle);
            let result = KeyboardAccelerator::from_raw(&raw);
            cnativeapi::native_keyboard_accelerator_free(&mut raw);
            result
        }
    }

    pub fn set_enabled(&self, enabled: bool) {
        unsafe {
            cnativeapi::native_menu_item_set_enabled(self.handle, enabled);
        }
    }

    pub fn is_enabled(&self) -> bool {
        unsafe {
            cnativeapi::native_menu_item_is_enabled(self.handle)
        }
    }

    pub fn set_role(&self, role: MenuItemRole) -> bool {
        unsafe {
            cnativeapi::native_menu_item_set_role(self.handle, role.to_raw())
        }
    }

    pub fn role(&self) -> MenuItemRole {
        unsafe {
            MenuItemRole::from_raw(cnativeapi::native_menu_item_get_role(self.handle))
        }
    }

    pub fn set_state(&self, state: MenuItemState) {
        unsafe {
            cnativeapi::native_menu_item_set_state(self.handle, state.to_raw());
        }
    }

    pub fn state(&self) -> MenuItemState {
        unsafe {
            MenuItemState::from_raw(cnativeapi::native_menu_item_get_state(self.handle))
        }
    }

    pub fn set_radio_group(&self, group_id: i32) {
        unsafe {
            cnativeapi::native_menu_item_set_radio_group(self.handle, group_id);
        }
    }

    pub fn radio_group(&self) -> i32 {
        unsafe {
            cnativeapi::native_menu_item_get_radio_group(self.handle)
        }
    }

    pub fn set_submenu(&self, submenu: Option<&Menu>) {
        unsafe {
            cnativeapi::native_menu_item_set_submenu(self.handle, submenu.map_or(0, |value| value.as_raw()));
        }
    }

    pub fn submenu(&self) -> Option<Menu> {
        unsafe {
            Menu::from_raw(cnativeapi::native_menu_item_get_submenu(self.handle))
        }
    }

    /// Registers `callback` for every `MenuEvent` this `MenuItem` emits.
    pub fn add_listener(&self, callback: impl Fn(&MenuEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_menu_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&MenuEvent) + Send + Sync>); if let Some(ev) = MenuEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&MenuEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_menu_item_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&MenuEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_menu_item_remove_listener(self.handle, listener_id) } }

}

define_handle!(Menu, MenuRef, cnativeapi::native_menu_t, native_menu_free, native_object = native_menu_get_native_object);

impl Menu {
    /// Creates a new `Menu`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_menu_create())
        }
    }

    /// Creates a new `Menu`; returns `None` if the native side failed.
    ///
    /// # Safety
    /// Raw pointers must reference valid platform objects of the expected type.
    /// The caller must uphold the native API's thread and lifetime requirements,
    /// including keeping objects alive while the returned wrapper uses them.
    pub unsafe fn with_native_menu(native_menu: *mut std::ffi::c_void) -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_menu_create_with_native_menu(native_menu))
        }
    }

    pub fn id(&self) -> MenuId {
        unsafe {
            cnativeapi::native_menu_get_id(self.handle)
        }
    }

    pub fn set_backend(&self, backend: MenuBackend) -> bool {
        unsafe {
            cnativeapi::native_menu_set_backend(self.handle, backend.to_raw())
        }
    }

    pub fn backend(&self) -> MenuBackend {
        unsafe {
            MenuBackend::from_raw(cnativeapi::native_menu_get_backend(self.handle))
        }
    }

    pub fn is_backend_supported(backend: MenuBackend) -> bool {
        unsafe {
            cnativeapi::native_menu_is_backend_supported(backend.to_raw())
        }
    }

    pub fn add_item(&self, item: Option<&MenuItem>) {
        unsafe {
            cnativeapi::native_menu_add_item(self.handle, item.map_or(0, |value| value.as_raw()));
        }
    }

    pub fn insert_item(&self, index: std::os::raw::c_ulong, item: Option<&MenuItem>) {
        unsafe {
            cnativeapi::native_menu_insert_item(self.handle, index, item.map_or(0, |value| value.as_raw()));
        }
    }

    pub fn remove_item(&self, item: Option<&MenuItem>) -> bool {
        unsafe {
            cnativeapi::native_menu_remove_item(self.handle, item.map_or(0, |value| value.as_raw()))
        }
    }

    pub fn remove_item_by_id(&self, item_id: MenuItemId) -> bool {
        unsafe {
            cnativeapi::native_menu_remove_item_by_id(self.handle, item_id)
        }
    }

    pub fn remove_item_at(&self, index: std::os::raw::c_ulong) -> bool {
        unsafe {
            cnativeapi::native_menu_remove_item_at(self.handle, index)
        }
    }

    pub fn clear(&self) {
        unsafe {
            cnativeapi::native_menu_clear(self.handle);
        }
    }

    pub fn add_separator(&self) {
        unsafe {
            cnativeapi::native_menu_add_separator(self.handle);
        }
    }

    pub fn insert_separator(&self, index: std::os::raw::c_ulong) {
        unsafe {
            cnativeapi::native_menu_insert_separator(self.handle, index);
        }
    }

    pub fn item_count(&self) -> std::os::raw::c_ulong {
        unsafe {
            cnativeapi::native_menu_get_item_count(self.handle)
        }
    }

    pub fn get_item_at(&self, index: std::os::raw::c_ulong) -> Option<MenuItem> {
        unsafe {
            MenuItem::from_raw(cnativeapi::native_menu_get_item_at(self.handle, index))
        }
    }

    pub fn get_item_by_id(&self, item_id: MenuItemId) -> Option<MenuItem> {
        unsafe {
            MenuItem::from_raw(cnativeapi::native_menu_get_item_by_id(self.handle, item_id))
        }
    }

    pub fn all_items(&self) -> Vec<MenuItem> {
        unsafe {
            let mut list = cnativeapi::native_menu_get_all_items(self.handle);
            let mut items = Vec::new();
            if !list.menu_items.is_null() {
                for index in 0..list.count as isize {
                    if let Some(item) = MenuItem::from_raw(*list.menu_items.offset(index)) {
                        items.push(item);
                    }
                }
            }
            // Handles are now owned by `items`; drop just the array.
            cnativeapi::native_menu_item_list_release(&mut list);
            items
        }
    }

    pub fn open(&self, strategy: &PositioningStrategy, placement: Placement) -> bool {
        unsafe {
            cnativeapi::native_menu_open(self.handle, strategy.as_raw(), placement.to_raw())
        }
    }

    pub fn close(&self) -> bool {
        unsafe {
            cnativeapi::native_menu_close(self.handle)
        }
    }

    /// Registers `callback` for every `MenuEvent` this `Menu` emits.
    pub fn add_listener(&self, callback: impl Fn(&MenuEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_menu_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&MenuEvent) + Send + Sync>); if let Some(ev) = MenuEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&MenuEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_menu_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&MenuEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_menu_remove_listener(self.handle, listener_id) } }

}

