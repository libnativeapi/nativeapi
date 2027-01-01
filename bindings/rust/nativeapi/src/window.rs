// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::color::Color;
use crate::event_request::{EventRequest, EventRequestRef};
use crate::geometry::{EdgeInsets, Point, Rectangle, Size};
use crate::image::Image;
use crate::view::View;
use crate::window_shadow::WindowShadow;
use crate::window_shape::WindowShape;
use crate::window_taskbar::WindowTaskbar;

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

pub type WindowId = u32;

pub type WindowFocusId = u32;

pub type WindowNumber = i64;

define_enum!(Brightness, cnativeapi::native_brightness_t, System, System => NATIVE_BRIGHTNESS_SYSTEM = 0, Light => NATIVE_BRIGHTNESS_LIGHT = 1, Dark => NATIVE_BRIGHTNESS_DARK = 2);

define_enum!(TitleBarStyle, cnativeapi::native_title_bar_style_t, Normal, Normal => NATIVE_TITLE_BAR_STYLE_NORMAL = 0, Hidden => NATIVE_TITLE_BAR_STYLE_HIDDEN = 1, Compact => NATIVE_TITLE_BAR_STYLE_COMPACT = 2);

define_enum!(WindowDockSide, cnativeapi::native_window_dock_side_t, None, None => NATIVE_WINDOW_DOCK_SIDE_NONE = 0, Left => NATIVE_WINDOW_DOCK_SIDE_LEFT = 1, Right => NATIVE_WINDOW_DOCK_SIDE_RIGHT = 2);

define_enum!(WindowCornerPreference, cnativeapi::native_window_corner_preference_t, Default, Default => NATIVE_WINDOW_CORNER_PREFERENCE_DEFAULT = 0, DoNotRound => NATIVE_WINDOW_CORNER_PREFERENCE_DO_NOT_ROUND = 1, Round => NATIVE_WINDOW_CORNER_PREFERENCE_ROUND = 2, RoundSmall => NATIVE_WINDOW_CORNER_PREFERENCE_ROUND_SMALL = 3);

define_enum!(WindowLevel, cnativeapi::native_window_level_t, Normal, Normal => NATIVE_WINDOW_LEVEL_NORMAL = 0, Floating => NATIVE_WINDOW_LEVEL_FLOATING = 1, Status => NATIVE_WINDOW_LEVEL_STATUS = 2, ScreenSaver => NATIVE_WINDOW_LEVEL_SCREEN_SAVER = 3);

define_enum!(WindowProperty, cnativeapi::native_window_property_t, Title, Title => NATIVE_WINDOW_PROPERTY_TITLE = 0, Resizable => NATIVE_WINDOW_PROPERTY_RESIZABLE = 1, Movable => NATIVE_WINDOW_PROPERTY_MOVABLE = 2, Minimizable => NATIVE_WINDOW_PROPERTY_MINIMIZABLE = 3, Maximizable => NATIVE_WINDOW_PROPERTY_MAXIMIZABLE = 4, FullScreenable => NATIVE_WINDOW_PROPERTY_FULL_SCREENABLE = 5, Closable => NATIVE_WINDOW_PROPERTY_CLOSABLE = 6, WindowControlButtonsVisible => NATIVE_WINDOW_PROPERTY_WINDOW_CONTROL_BUTTONS_VISIBLE = 7, AlwaysOnTop => NATIVE_WINDOW_PROPERTY_ALWAYS_ON_TOP = 8, AlwaysOnBottom => NATIVE_WINDOW_PROPERTY_ALWAYS_ON_BOTTOM = 9, TitleBarStyle => NATIVE_WINDOW_PROPERTY_TITLE_BAR_STYLE = 10, Frameless => NATIVE_WINDOW_PROPERTY_FRAMELESS = 11);

define_enum!(WindowOcclusionState, cnativeapi::native_window_occlusion_state_t, Unknown, Unknown => NATIVE_WINDOW_OCCLUSION_STATE_UNKNOWN = 0, Visible => NATIVE_WINDOW_OCCLUSION_STATE_VISIBLE = 1, Occluded => NATIVE_WINDOW_OCCLUSION_STATE_OCCLUDED = 2);

define_enum!(VisualEffect, cnativeapi::native_visual_effect_t, None, None => NATIVE_VISUAL_EFFECT_NONE = 0, Blur => NATIVE_VISUAL_EFFECT_BLUR = 1, Acrylic => NATIVE_VISUAL_EFFECT_ACRYLIC = 2, Mica => NATIVE_VISUAL_EFFECT_MICA = 3, MicaAlt => NATIVE_VISUAL_EFFECT_MICA_ALT = 4, Hud => NATIVE_VISUAL_EFFECT_HUD = 5, Popover => NATIVE_VISUAL_EFFECT_POPOVER = 6, Menu => NATIVE_VISUAL_EFFECT_MENU = 7);

define_enum!(ResizeEdge, cnativeapi::native_resize_edge_t, Top, Top => NATIVE_RESIZE_EDGE_TOP = 0, Left => NATIVE_RESIZE_EDGE_LEFT = 1, Right => NATIVE_RESIZE_EDGE_RIGHT = 2, Bottom => NATIVE_RESIZE_EDGE_BOTTOM = 3, TopLeft => NATIVE_RESIZE_EDGE_TOP_LEFT = 4, TopRight => NATIVE_RESIZE_EDGE_TOP_RIGHT = 5, BottomLeft => NATIVE_RESIZE_EDGE_BOTTOM_LEFT = 6, BottomRight => NATIVE_RESIZE_EDGE_BOTTOM_RIGHT = 7);

define_enum!(WindowOrientation, cnativeapi::native_window_orientation_t, Unspecified, Unspecified => NATIVE_WINDOW_ORIENTATION_UNSPECIFIED = 0, Portrait => NATIVE_WINDOW_ORIENTATION_PORTRAIT = 1, Landscape => NATIVE_WINDOW_ORIENTATION_LANDSCAPE = 2, PortraitInverted => NATIVE_WINDOW_ORIENTATION_PORTRAIT_INVERTED = 3, LandscapeInverted => NATIVE_WINDOW_ORIENTATION_LANDSCAPE_INVERTED = 4, Sensor => NATIVE_WINDOW_ORIENTATION_SENSOR = 5, SensorLandscape => NATIVE_WINDOW_ORIENTATION_SENSOR_LANDSCAPE = 6, UserLocked => NATIVE_WINDOW_ORIENTATION_USER_LOCKED = 7);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PopupWindowOptions {
    pub non_activating: bool,
    pub frameless: bool,
    pub visible_in_taskbar: bool,
    pub light_dismiss: bool,
    pub has_shadow: bool,
    pub level: WindowLevel,
}

impl PopupWindowOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_popup_window_options_t) -> Self {
        Self {
            non_activating: raw.non_activating,
            frameless: raw.frameless,
            visible_in_taskbar: raw.visible_in_taskbar,
            light_dismiss: raw.light_dismiss,
            has_shadow: raw.has_shadow,
            level: WindowLevel::from_raw(raw.level),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfPopupWindowOptions {
        let mut raw = cnativeapi::native_popup_window_options_t::default();
        raw.non_activating = self.non_activating;
        raw.frameless = self.frameless;
        raw.visible_in_taskbar = self.visible_in_taskbar;
        raw.light_dismiss = self.light_dismiss;
        raw.has_shadow = self.has_shadow;
        raw.level = self.level.to_raw();
        RawOfPopupWindowOptions { raw, _owned: () }
    }
}

/// `PopupWindowOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfPopupWindowOptions {
    pub(crate) raw: cnativeapi::native_popup_window_options_t,
    _owned: (),
}

/// One `WindowEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum WindowEvent {
    Focused { window_id: WindowId },
    Blurred { window_id: WindowId },
    Minimized { window_id: WindowId },
    Maximized { window_id: WindowId },
    Restored { window_id: WindowId },
    Moved { window_id: WindowId, new_position: Point },
    Resized { window_id: WindowId, new_size: Size },
    Created { window_id: WindowId },
    Closed { window_id: WindowId },
    EnteredFullScreen { window_id: WindowId },
    ExitedFullScreen { window_id: WindowId },
    CloseRequested { window_id: WindowId, request: EventRequestRef },
    PropertyChanged { window_id: WindowId, property: WindowProperty },
    OcclusionChanged { window_id: WindowId, occlusion_state: WindowOcclusionState },
    Docked { window_id: WindowId, side: WindowDockSide },
    Undocked { window_id: WindowId },
    ScaleFactorChanged { window_id: WindowId, scale_factor: f64 },
    DismissRequested { window_id: WindowId },
    ModifiersChanged { window_id: WindowId, modifiers: u32 },
    SafeAreaInsetsChanged { window_id: WindowId, safe_area_insets: EdgeInsets, keyboard_insets: EdgeInsets },
    BecameKey { window_id: WindowId },
    ResignedKey { window_id: WindowId },
    BecameMain { window_id: WindowId },
    ResignedMain { window_id: WindowId },
    PasteRequested { window_id: WindowId },
}

impl WindowEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_window_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_FOCUSED => Self::Focused { window_id: raw.window_id },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_BLURRED => Self::Blurred { window_id: raw.window_id },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_MINIMIZED => Self::Minimized { window_id: raw.window_id },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_MAXIMIZED => Self::Maximized { window_id: raw.window_id },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_RESTORED => Self::Restored { window_id: raw.window_id },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_MOVED => Self::Moved { window_id: raw.window_id, new_position: Point::from_raw(&raw.data.moved.new_position) },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_RESIZED => Self::Resized { window_id: raw.window_id, new_size: Size::from_raw(&raw.data.resized.new_size) },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_CREATED => Self::Created { window_id: raw.window_id },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_CLOSED => Self::Closed { window_id: raw.window_id },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_ENTERED_FULL_SCREEN => Self::EnteredFullScreen { window_id: raw.window_id },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_EXITED_FULL_SCREEN => Self::ExitedFullScreen { window_id: raw.window_id },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_CLOSE_REQUESTED => Self::CloseRequested { window_id: raw.window_id, request: EventRequestRef::from_raw(raw.data.close_requested.request) },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_PROPERTY_CHANGED => Self::PropertyChanged { window_id: raw.window_id, property: WindowProperty::from_raw(raw.data.property_changed.property) },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_OCCLUSION_CHANGED => Self::OcclusionChanged { window_id: raw.window_id, occlusion_state: WindowOcclusionState::from_raw(raw.data.occlusion_changed.occlusion_state) },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_DOCKED => Self::Docked { window_id: raw.window_id, side: WindowDockSide::from_raw(raw.data.docked.side) },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_UNDOCKED => Self::Undocked { window_id: raw.window_id },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_SCALE_FACTOR_CHANGED => Self::ScaleFactorChanged { window_id: raw.window_id, scale_factor: raw.data.scale_factor_changed.scale_factor },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_DISMISS_REQUESTED => Self::DismissRequested { window_id: raw.window_id },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_MODIFIERS_CHANGED => Self::ModifiersChanged { window_id: raw.window_id, modifiers: raw.data.modifiers_changed.modifiers },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_SAFE_AREA_INSETS_CHANGED => Self::SafeAreaInsetsChanged { window_id: raw.window_id, safe_area_insets: EdgeInsets::from_raw(&raw.data.safe_area_insets_changed.safe_area_insets), keyboard_insets: EdgeInsets::from_raw(&raw.data.safe_area_insets_changed.keyboard_insets) },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_BECAME_KEY => Self::BecameKey { window_id: raw.window_id },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_RESIGNED_KEY => Self::ResignedKey { window_id: raw.window_id },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_BECAME_MAIN => Self::BecameMain { window_id: raw.window_id },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_RESIGNED_MAIN => Self::ResignedMain { window_id: raw.window_id },
            cnativeapi::NATIVE_WINDOW_EVENT_TYPE_PASTE_REQUESTED => Self::PasteRequested { window_id: raw.window_id },
            _ => return None,
        })
    }
}

define_handle!(Window, WindowRef, cnativeapi::native_window_t, native_window_free, native_object = native_window_get_native_object);

impl Window {
    /// Creates a new `Window`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_window_create())
        }
    }

    /// Creates a new `Window`; returns `None` if the native side failed.
    ///
    /// # Safety
    /// Raw pointers must reference valid platform objects of the expected type.
    /// The caller must uphold the native API's thread and lifetime requirements,
    /// including keeping objects alive while the returned wrapper uses them.
    pub unsafe fn with_native_window(native_window: *mut std::ffi::c_void) -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_window_create_with_native_window(native_window))
        }
    }

    pub fn is_close_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_close_supported()
        }
    }

    pub fn close(&self) -> bool {
        unsafe {
            cnativeapi::native_window_close(self.handle)
        }
    }

    pub fn id(&self) -> WindowId {
        unsafe {
            cnativeapi::native_window_get_id(self.handle)
        }
    }

    pub fn native_number(&self) -> WindowNumber {
        unsafe {
            cnativeapi::native_window_get_native_number(self.handle)
        }
    }

    pub fn content_view(&self) -> Option<View> {
        unsafe {
            View::from_raw(cnativeapi::native_window_get_content_view(self.handle))
        }
    }

    pub fn capture_content_image(&self) -> Option<Image> {
        unsafe {
            Image::from_raw(cnativeapi::native_window_capture_content_image(self.handle))
        }
    }

    pub fn focus(&self) {
        unsafe {
            cnativeapi::native_window_focus(self.handle);
        }
    }

    pub fn blur(&self) {
        unsafe {
            cnativeapi::native_window_blur(self.handle);
        }
    }

    pub fn is_focused(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_focused(self.handle)
        }
    }

    pub fn is_key_window(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_key_window(self.handle)
        }
    }

    pub fn is_key_window_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_key_window_supported()
        }
    }

    pub fn is_main_window(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_main_window(self.handle)
        }
    }

    pub fn is_main_window_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_main_window_supported()
        }
    }

    pub fn current_modifiers(&self) -> u32 {
        unsafe {
            cnativeapi::native_window_get_current_modifiers(self.handle)
        }
    }

    pub fn is_caps_lock_on(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_caps_lock_on(self.handle)
        }
    }

    pub fn save_focus(&self) -> WindowFocusId {
        unsafe {
            cnativeapi::native_window_save_focus(self.handle)
        }
    }

    pub fn clear_focus(&self) {
        unsafe {
            cnativeapi::native_window_clear_focus(self.handle);
        }
    }

    pub fn restore_focus(&self, focus_id: WindowFocusId) -> bool {
        unsafe {
            cnativeapi::native_window_restore_focus(self.handle, focus_id)
        }
    }

    pub fn discard_saved_focus(&self, focus_id: WindowFocusId) -> bool {
        unsafe {
            cnativeapi::native_window_discard_saved_focus(self.handle, focus_id)
        }
    }

    pub fn is_text_composing(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_text_composing(self.handle)
        }
    }

    pub fn show(&self) {
        unsafe {
            cnativeapi::native_window_show(self.handle);
        }
    }

    pub fn show_inactive(&self) {
        unsafe {
            cnativeapi::native_window_show_inactive(self.handle);
        }
    }

    pub fn hide(&self) {
        unsafe {
            cnativeapi::native_window_hide(self.handle);
        }
    }

    pub fn is_visible(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_visible(self.handle)
        }
    }

    pub fn occlusion_state(&self) -> WindowOcclusionState {
        unsafe {
            WindowOcclusionState::from_raw(cnativeapi::native_window_get_occlusion_state(self.handle))
        }
    }

    pub fn is_occlusion_state_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_occlusion_state_supported()
        }
    }

    pub fn maximize(&self) {
        unsafe {
            cnativeapi::native_window_maximize(self.handle);
        }
    }

    pub fn set_maximized_vertically(&self, is_maximized_vertically: bool) -> bool {
        unsafe {
            cnativeapi::native_window_set_maximized_vertically(self.handle, is_maximized_vertically)
        }
    }

    pub fn is_maximized_vertically(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_maximized_vertically(self.handle)
        }
    }

    pub fn is_vertical_maximize_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_vertical_maximize_supported()
        }
    }

    pub fn dock(&self, side: WindowDockSide, width: f64) -> bool {
        unsafe {
            cnativeapi::native_window_dock(self.handle, side.to_raw(), width)
        }
    }

    pub fn undock(&self) -> bool {
        unsafe {
            cnativeapi::native_window_undock(self.handle)
        }
    }

    pub fn dock_side(&self) -> WindowDockSide {
        unsafe {
            WindowDockSide::from_raw(cnativeapi::native_window_get_dock_side(self.handle))
        }
    }

    pub fn is_docking_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_docking_supported()
        }
    }

    pub fn unmaximize(&self) {
        unsafe {
            cnativeapi::native_window_unmaximize(self.handle);
        }
    }

    pub fn is_maximized(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_maximized(self.handle)
        }
    }

    pub fn minimize(&self) {
        unsafe {
            cnativeapi::native_window_minimize(self.handle);
        }
    }

    pub fn restore(&self) {
        unsafe {
            cnativeapi::native_window_restore(self.handle);
        }
    }

    pub fn is_minimized(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_minimized(self.handle)
        }
    }

    pub fn set_full_screen(&self, is_full_screen: bool) {
        unsafe {
            cnativeapi::native_window_set_full_screen(self.handle, is_full_screen);
        }
    }

    pub fn is_full_screen(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_full_screen(self.handle)
        }
    }

    pub fn set_bounds(&self, bounds: &Rectangle) {
        let bounds_raw = bounds.to_raw();
        unsafe {
            cnativeapi::native_window_set_bounds(self.handle, bounds_raw.raw);
        }
    }

    pub fn animate_bounds(&self, bounds: &Rectangle) -> bool {
        let bounds_raw = bounds.to_raw();
        unsafe {
            cnativeapi::native_window_animate_bounds(self.handle, bounds_raw.raw)
        }
    }

    pub fn is_bounds_animation_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_bounds_animation_supported()
        }
    }

    pub fn bounds(&self) -> Rectangle {
        unsafe {
            let raw = cnativeapi::native_window_get_bounds(self.handle);
            Rectangle::from_raw(&raw)
        }
    }

    pub fn set_content_bounds(&self, bounds: &Rectangle) {
        let bounds_raw = bounds.to_raw();
        unsafe {
            cnativeapi::native_window_set_content_bounds(self.handle, bounds_raw.raw);
        }
    }

    pub fn content_bounds(&self) -> Rectangle {
        unsafe {
            let raw = cnativeapi::native_window_get_content_bounds(self.handle);
            Rectangle::from_raw(&raw)
        }
    }

    pub fn client_to_screen(&self, client_point: &Point) -> Point {
        let client_point_raw = client_point.to_raw();
        unsafe {
            let raw = cnativeapi::native_window_client_to_screen(self.handle, client_point_raw.raw);
            Point::from_raw(&raw)
        }
    }

    pub fn screen_to_client(&self, screen_point: &Point) -> Point {
        let screen_point_raw = screen_point.to_raw();
        unsafe {
            let raw = cnativeapi::native_window_screen_to_client(self.handle, screen_point_raw.raw);
            Point::from_raw(&raw)
        }
    }

    pub fn client_rect_to_screen(&self, client_rect: &Rectangle) -> Rectangle {
        let client_rect_raw = client_rect.to_raw();
        unsafe {
            let raw = cnativeapi::native_window_client_rect_to_screen(self.handle, client_rect_raw.raw);
            Rectangle::from_raw(&raw)
        }
    }

    pub fn screen_rect_to_client(&self, screen_rect: &Rectangle) -> Rectangle {
        let screen_rect_raw = screen_rect.to_raw();
        unsafe {
            let raw = cnativeapi::native_window_screen_rect_to_client(self.handle, screen_rect_raw.raw);
            Rectangle::from_raw(&raw)
        }
    }

    pub fn frame_insets(&self) -> EdgeInsets {
        unsafe {
            let raw = cnativeapi::native_window_get_frame_insets(self.handle);
            EdgeInsets::from_raw(&raw)
        }
    }

    pub fn scale_factor(&self) -> f64 {
        unsafe {
            cnativeapi::native_window_get_scale_factor(self.handle)
        }
    }

    pub fn set_size(&self, size: &Size, animate: bool) {
        let size_raw = size.to_raw();
        unsafe {
            cnativeapi::native_window_set_size(self.handle, size_raw.raw, animate);
        }
    }

    pub fn size(&self) -> Size {
        unsafe {
            let raw = cnativeapi::native_window_get_size(self.handle);
            Size::from_raw(&raw)
        }
    }

    pub fn set_content_size(&self, size: &Size) {
        let size_raw = size.to_raw();
        unsafe {
            cnativeapi::native_window_set_content_size(self.handle, size_raw.raw);
        }
    }

    pub fn content_size(&self) -> Size {
        unsafe {
            let raw = cnativeapi::native_window_get_content_size(self.handle);
            Size::from_raw(&raw)
        }
    }

    pub fn set_minimum_size(&self, size: &Size) {
        let size_raw = size.to_raw();
        unsafe {
            cnativeapi::native_window_set_minimum_size(self.handle, size_raw.raw);
        }
    }

    pub fn minimum_size(&self) -> Size {
        unsafe {
            let raw = cnativeapi::native_window_get_minimum_size(self.handle);
            Size::from_raw(&raw)
        }
    }

    pub fn set_maximum_size(&self, size: &Size) {
        let size_raw = size.to_raw();
        unsafe {
            cnativeapi::native_window_set_maximum_size(self.handle, size_raw.raw);
        }
    }

    pub fn maximum_size(&self) -> Size {
        unsafe {
            let raw = cnativeapi::native_window_get_maximum_size(self.handle);
            Size::from_raw(&raw)
        }
    }

    pub fn set_aspect_ratio(&self, aspect_ratio: f64) {
        unsafe {
            cnativeapi::native_window_set_aspect_ratio(self.handle, aspect_ratio);
        }
    }

    pub fn aspect_ratio(&self) -> f64 {
        unsafe {
            cnativeapi::native_window_get_aspect_ratio(self.handle)
        }
    }

    pub fn set_resizable(&self, is_resizable: bool) {
        unsafe {
            cnativeapi::native_window_set_resizable(self.handle, is_resizable);
        }
    }

    pub fn is_resizable(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_resizable(self.handle)
        }
    }

    pub fn set_movable(&self, is_movable: bool) {
        unsafe {
            cnativeapi::native_window_set_movable(self.handle, is_movable);
        }
    }

    pub fn is_movable(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_movable(self.handle)
        }
    }

    pub fn set_minimizable(&self, is_minimizable: bool) {
        unsafe {
            cnativeapi::native_window_set_minimizable(self.handle, is_minimizable);
        }
    }

    pub fn is_minimizable(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_minimizable(self.handle)
        }
    }

    pub fn set_maximizable(&self, is_maximizable: bool) {
        unsafe {
            cnativeapi::native_window_set_maximizable(self.handle, is_maximizable);
        }
    }

    pub fn is_maximizable(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_maximizable(self.handle)
        }
    }

    pub fn set_full_screenable(&self, is_full_screenable: bool) {
        unsafe {
            cnativeapi::native_window_set_full_screenable(self.handle, is_full_screenable);
        }
    }

    pub fn is_full_screenable(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_full_screenable(self.handle)
        }
    }

    pub fn set_closable(&self, is_closable: bool) {
        unsafe {
            cnativeapi::native_window_set_closable(self.handle, is_closable);
        }
    }

    pub fn is_closable(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_closable(self.handle)
        }
    }

    pub fn set_window_control_buttons_visible(&self, is_visible: bool) {
        unsafe {
            cnativeapi::native_window_set_window_control_buttons_visible(self.handle, is_visible);
        }
    }

    pub fn is_window_control_buttons_visible(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_window_control_buttons_visible(self.handle)
        }
    }

    pub fn set_always_on_top(&self, is_always_on_top: bool) {
        unsafe {
            cnativeapi::native_window_set_always_on_top(self.handle, is_always_on_top);
        }
    }

    pub fn is_always_on_top(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_always_on_top(self.handle)
        }
    }

    pub fn set_level(&self, level: WindowLevel) -> bool {
        unsafe {
            cnativeapi::native_window_set_level(self.handle, level.to_raw())
        }
    }

    pub fn level(&self) -> WindowLevel {
        unsafe {
            WindowLevel::from_raw(cnativeapi::native_window_get_level(self.handle))
        }
    }

    pub fn set_always_on_bottom(&self, is_always_on_bottom: bool) {
        unsafe {
            cnativeapi::native_window_set_always_on_bottom(self.handle, is_always_on_bottom);
        }
    }

    pub fn is_always_on_bottom(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_always_on_bottom(self.handle)
        }
    }

    pub fn set_parent_window(&self, parent: Option<&Window>) -> bool {
        unsafe {
            cnativeapi::native_window_set_parent_window(self.handle, parent.map_or(0, |value| value.as_raw()))
        }
    }

    pub fn parent_window(&self) -> Option<Window> {
        unsafe {
            Window::from_raw(cnativeapi::native_window_get_parent_window(self.handle))
        }
    }

    pub fn set_non_activating(&self, is_non_activating: bool) {
        unsafe {
            cnativeapi::native_window_set_non_activating(self.handle, is_non_activating);
        }
    }

    pub fn is_non_activating(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_non_activating(self.handle)
        }
    }

    pub fn set_light_dismiss(&self, is_light_dismiss: bool) -> bool {
        unsafe {
            cnativeapi::native_window_set_light_dismiss(self.handle, is_light_dismiss)
        }
    }

    pub fn is_light_dismiss(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_light_dismiss(self.handle)
        }
    }

    pub fn set_popup_window(&self, parent: Option<&Window>, options: &PopupWindowOptions) -> bool {
        let options_raw = options.to_raw();
        unsafe {
            cnativeapi::native_window_set_popup_window(self.handle, parent.map_or(0, |value| value.as_raw()), options_raw.raw)
        }
    }

    pub fn is_popup_window(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_popup_window(self.handle)
        }
    }

    pub fn popup_window_options(&self) -> PopupWindowOptions {
        unsafe {
            let raw = cnativeapi::native_window_get_popup_window_options(self.handle);
            PopupWindowOptions::from_raw(&raw)
        }
    }

    pub fn set_position(&self, point: &Point) {
        let point_raw = point.to_raw();
        unsafe {
            cnativeapi::native_window_set_position(self.handle, point_raw.raw);
        }
    }

    pub fn position(&self) -> Point {
        unsafe {
            let raw = cnativeapi::native_window_get_position(self.handle);
            Point::from_raw(&raw)
        }
    }

    pub fn is_positioning_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_positioning_supported()
        }
    }

    pub fn center(&self) {
        unsafe {
            cnativeapi::native_window_center(self.handle);
        }
    }

    pub fn center_on_active_display(&self) {
        unsafe {
            cnativeapi::native_window_center_on_active_display(self.handle);
        }
    }

    pub fn set_title(&self, title: &str) {
        let title_native = CString::new(title).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_window_set_title(self.handle, title_native.as_ptr());
        }
    }

    pub fn title(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_window_get_title(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_title_bar_colors(&self, background: &Color, foreground: &Color) -> bool {
        let background_raw = background.to_raw();
        let foreground_raw = foreground.to_raw();
        unsafe {
            cnativeapi::native_window_set_title_bar_colors(self.handle, background_raw.raw, foreground_raw.raw)
        }
    }

    pub fn reset_title_bar_colors(&self) -> bool {
        unsafe {
            cnativeapi::native_window_reset_title_bar_colors(self.handle)
        }
    }

    pub fn set_frameless(&self, is_frameless: bool) -> bool {
        unsafe {
            cnativeapi::native_window_set_frameless(self.handle, is_frameless)
        }
    }

    pub fn is_frameless(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_frameless(self.handle)
        }
    }

    pub fn set_title_bar_style(&self, style: TitleBarStyle) {
        unsafe {
            cnativeapi::native_window_set_title_bar_style(self.handle, style.to_raw());
        }
    }

    pub fn title_bar_style(&self) -> TitleBarStyle {
        unsafe {
            TitleBarStyle::from_raw(cnativeapi::native_window_get_title_bar_style(self.handle))
        }
    }

    pub fn set_corner_preference(&self, preference: WindowCornerPreference) -> bool {
        unsafe {
            cnativeapi::native_window_set_corner_preference(self.handle, preference.to_raw())
        }
    }

    pub fn corner_preference(&self) -> WindowCornerPreference {
        unsafe {
            WindowCornerPreference::from_raw(cnativeapi::native_window_get_corner_preference(self.handle))
        }
    }

    pub fn is_corner_preference_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_corner_preference_supported()
        }
    }

    pub fn set_corner_radius(&self, radius: f64) -> bool {
        unsafe {
            cnativeapi::native_window_set_corner_radius(self.handle, radius)
        }
    }

    pub fn corner_radius(&self) -> f64 {
        unsafe {
            cnativeapi::native_window_get_corner_radius(self.handle)
        }
    }

    pub fn has_attached_sheet(&self) -> bool {
        unsafe {
            cnativeapi::native_window_has_attached_sheet(self.handle)
        }
    }

    pub fn set_accessibility_title(&self, title: &str) {
        let title_native = CString::new(title).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_window_set_accessibility_title(self.handle, title_native.as_ptr());
        }
    }

    pub fn accessibility_title(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_window_get_accessibility_title(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_close_button_accessibility_identifier(&self, identifier: &str) {
        let identifier_native = CString::new(identifier).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_window_set_close_button_accessibility_identifier(self.handle, identifier_native.as_ptr());
        }
    }

    pub fn close_button_accessibility_identifier(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_window_get_close_button_accessibility_identifier(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_content_under_title_bar(&self, is_content_under_title_bar: bool) -> bool {
        unsafe {
            cnativeapi::native_window_set_content_under_title_bar(self.handle, is_content_under_title_bar)
        }
    }

    pub fn is_content_under_title_bar(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_content_under_title_bar(self.handle)
        }
    }

    pub fn is_content_under_title_bar_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_content_under_title_bar_supported()
        }
    }

    pub fn set_content_protection(&self, is_content_protected: bool) -> bool {
        unsafe {
            cnativeapi::native_window_set_content_protection(self.handle, is_content_protected)
        }
    }

    pub fn is_content_protected(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_content_protected(self.handle)
        }
    }

    pub fn is_content_protection_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_content_protection_supported()
        }
    }

    pub fn set_has_shadow(&self, has_shadow: bool) {
        unsafe {
            cnativeapi::native_window_set_has_shadow(self.handle, has_shadow);
        }
    }

    pub fn has_shadow(&self) -> bool {
        unsafe {
            cnativeapi::native_window_has_shadow(self.handle)
        }
    }

    pub fn set_custom_shadow(&self, shadow: Option<&WindowShadow>) -> bool {
        unsafe {
            cnativeapi::native_window_set_custom_shadow(self.handle, shadow.map_or(0, |value| value.as_raw()))
        }
    }

    pub fn custom_shadow(&self) -> Option<WindowShadow> {
        unsafe {
            WindowShadow::from_raw(cnativeapi::native_window_get_custom_shadow(self.handle))
        }
    }

    pub fn set_opacity(&self, opacity: f32) {
        unsafe {
            cnativeapi::native_window_set_opacity(self.handle, opacity);
        }
    }

    pub fn opacity(&self) -> f32 {
        unsafe {
            cnativeapi::native_window_get_opacity(self.handle)
        }
    }

    pub fn set_visual_effect(&self, effect: VisualEffect) -> bool {
        unsafe {
            cnativeapi::native_window_set_visual_effect(self.handle, effect.to_raw())
        }
    }

    pub fn visual_effect(&self) -> VisualEffect {
        unsafe {
            VisualEffect::from_raw(cnativeapi::native_window_get_visual_effect(self.handle))
        }
    }

    pub fn is_visual_effect_supported(effect: VisualEffect) -> bool {
        unsafe {
            cnativeapi::native_window_is_visual_effect_supported(effect.to_raw())
        }
    }

    pub fn set_brightness(&self, brightness: Brightness) -> bool {
        unsafe {
            cnativeapi::native_window_set_brightness(self.handle, brightness.to_raw())
        }
    }

    pub fn brightness(&self) -> Brightness {
        unsafe {
            Brightness::from_raw(cnativeapi::native_window_get_brightness(self.handle))
        }
    }

    pub fn is_brightness_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_brightness_supported()
        }
    }

    pub fn is_status_bar_window(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_status_bar_window(self.handle)
        }
    }

    pub fn set_shape(&self, shape: Option<&WindowShape>) -> bool {
        unsafe {
            cnativeapi::native_window_set_shape(self.handle, shape.map_or(0, |value| value.as_raw()))
        }
    }

    pub fn is_shaped(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_shaped(self.handle)
        }
    }

    pub fn is_shape_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_shape_supported()
        }
    }

    pub fn set_input_shape(&self, shape: Option<&WindowShape>) -> bool {
        unsafe {
            cnativeapi::native_window_set_input_shape(self.handle, shape.map_or(0, |value| value.as_raw()))
        }
    }

    pub fn is_input_shaped(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_input_shaped(self.handle)
        }
    }

    pub fn is_input_shape_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_input_shape_supported()
        }
    }

    pub fn set_background_color(&self, color: &Color) {
        let color_raw = color.to_raw();
        unsafe {
            cnativeapi::native_window_set_background_color(self.handle, color_raw.raw);
        }
    }

    pub fn background_color(&self) -> Color {
        unsafe {
            let raw = cnativeapi::native_window_get_background_color(self.handle);
            Color::from_raw(&raw)
        }
    }

    pub fn set_visible_on_all_workspaces(&self, is_visible_on_all_workspaces: bool) {
        unsafe {
            cnativeapi::native_window_set_visible_on_all_workspaces(self.handle, is_visible_on_all_workspaces);
        }
    }

    pub fn is_visible_on_all_workspaces(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_visible_on_all_workspaces(self.handle)
        }
    }

    pub fn set_visible_on_full_screen(&self, is_visible_on_full_screen: bool) -> bool {
        unsafe {
            cnativeapi::native_window_set_visible_on_full_screen(self.handle, is_visible_on_full_screen)
        }
    }

    pub fn is_visible_on_full_screen(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_visible_on_full_screen(self.handle)
        }
    }

    pub fn is_visible_on_full_screen_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_visible_on_full_screen_supported()
        }
    }

    pub fn grab_keyboard(&self) -> bool {
        unsafe {
            cnativeapi::native_window_grab_keyboard(self.handle)
        }
    }

    pub fn ungrab_keyboard(&self) -> bool {
        unsafe {
            cnativeapi::native_window_ungrab_keyboard(self.handle)
        }
    }

    pub fn is_keyboard_grabbed(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_keyboard_grabbed(self.handle)
        }
    }

    pub fn is_keyboard_grab_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_keyboard_grab_supported()
        }
    }

    pub fn set_visible_in_taskbar(&self, is_visible_in_taskbar: bool) {
        unsafe {
            cnativeapi::native_window_set_visible_in_taskbar(self.handle, is_visible_in_taskbar);
        }
    }

    pub fn is_visible_in_taskbar(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_visible_in_taskbar(self.handle)
        }
    }

    pub fn taskbar(&self) -> Option<WindowTaskbar> {
        unsafe {
            WindowTaskbar::from_raw(cnativeapi::native_window_get_taskbar(self.handle))
        }
    }

    pub fn set_ignore_mouse_events(&self, is_ignore_mouse_events: bool, forward: bool) -> bool {
        unsafe {
            cnativeapi::native_window_set_ignore_mouse_events(self.handle, is_ignore_mouse_events, forward)
        }
    }

    pub fn is_ignore_mouse_events(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_ignore_mouse_events(self.handle)
        }
    }

    pub fn is_mouse_move_forwarding_enabled(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_mouse_move_forwarding_enabled(self.handle)
        }
    }

    pub fn is_mouse_move_forwarding_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_mouse_move_forwarding_supported()
        }
    }

    pub fn set_focusable(&self, is_focusable: bool) {
        unsafe {
            cnativeapi::native_window_set_focusable(self.handle, is_focusable);
        }
    }

    pub fn is_focusable(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_focusable(self.handle)
        }
    }

    pub fn show_system_menu(&self, position: &Point) -> bool {
        let position_raw = position.to_raw();
        unsafe {
            cnativeapi::native_window_show_system_menu(self.handle, position_raw.raw)
        }
    }

    pub fn is_system_menu_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_system_menu_supported()
        }
    }

    pub fn set_maximize_button_bounds(&self, bounds: &Rectangle) -> bool {
        let bounds_raw = bounds.to_raw();
        unsafe {
            cnativeapi::native_window_set_maximize_button_bounds(self.handle, bounds_raw.raw)
        }
    }

    pub fn maximize_button_bounds(&self) -> Rectangle {
        unsafe {
            let raw = cnativeapi::native_window_get_maximize_button_bounds(self.handle);
            Rectangle::from_raw(&raw)
        }
    }

    pub fn is_maximize_button_bounds_supported() -> bool {
        unsafe {
            cnativeapi::native_window_is_maximize_button_bounds_supported()
        }
    }

    pub fn perform_title_bar_double_click(&self) -> bool {
        unsafe {
            cnativeapi::native_window_perform_title_bar_double_click(self.handle)
        }
    }

    pub fn start_dragging(&self) {
        unsafe {
            cnativeapi::native_window_start_dragging(self.handle);
        }
    }

    pub fn start_resizing(&self, edge: ResizeEdge) {
        unsafe {
            cnativeapi::native_window_start_resizing(self.handle, edge.to_raw());
        }
    }

    pub fn safe_area_insets(&self) -> EdgeInsets {
        unsafe {
            let raw = cnativeapi::native_window_get_safe_area_insets(self.handle);
            EdgeInsets::from_raw(&raw)
        }
    }

    pub fn keyboard_insets(&self) -> EdgeInsets {
        unsafe {
            let raw = cnativeapi::native_window_get_keyboard_insets(self.handle);
            EdgeInsets::from_raw(&raw)
        }
    }

    pub fn set_edge_to_edge(&self, is_edge_to_edge: bool) -> bool {
        unsafe {
            cnativeapi::native_window_set_edge_to_edge(self.handle, is_edge_to_edge)
        }
    }

    pub fn is_edge_to_edge(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_edge_to_edge(self.handle)
        }
    }

    pub fn set_system_bar_content_brightness(&self, brightness: Brightness) -> bool {
        unsafe {
            cnativeapi::native_window_set_system_bar_content_brightness(self.handle, brightness.to_raw())
        }
    }

    pub fn system_bar_content_brightness(&self) -> Brightness {
        unsafe {
            Brightness::from_raw(cnativeapi::native_window_get_system_bar_content_brightness(self.handle))
        }
    }

    pub fn set_keep_screen_on(&self, is_keep_screen_on: bool) -> bool {
        unsafe {
            cnativeapi::native_window_set_keep_screen_on(self.handle, is_keep_screen_on)
        }
    }

    pub fn is_keep_screen_on(&self) -> bool {
        unsafe {
            cnativeapi::native_window_is_keep_screen_on(self.handle)
        }
    }

    pub fn set_preferred_orientation(&self, orientation: WindowOrientation) -> bool {
        unsafe {
            cnativeapi::native_window_set_preferred_orientation(self.handle, orientation.to_raw())
        }
    }

    pub fn preferred_orientation(&self) -> WindowOrientation {
        unsafe {
            WindowOrientation::from_raw(cnativeapi::native_window_get_preferred_orientation(self.handle))
        }
    }

    pub fn set_screen_luminance(&self, luminance: f64) -> bool {
        unsafe {
            cnativeapi::native_window_set_screen_luminance(self.handle, luminance)
        }
    }

    pub fn screen_luminance(&self) -> f64 {
        unsafe {
            cnativeapi::native_window_get_screen_luminance(self.handle)
        }
    }

    /// Registers `callback` for every `WindowEvent` this `Window` emits.
    pub fn add_listener(&self, callback: impl Fn(&WindowEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_window_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&WindowEvent) + Send + Sync>); if let Some(ev) = WindowEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&WindowEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_window_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&WindowEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_window_remove_listener(self.handle, listener_id) } }

}

