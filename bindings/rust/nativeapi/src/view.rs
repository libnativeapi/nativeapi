// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::color::{Color, RawOfColor};
use crate::event_request::{EventRequest, EventRequestRef};
use crate::geometry::{EdgeInsets, RawOfRectangle, Rectangle, Size};
use crate::image::Image;
use crate::window::Window;

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

pub type ViewId = u32;

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum ViewLayout {
    Absolute = 0,
    Row = 1,
    Column = 2,
}

impl ViewLayout {
    pub(crate) fn from_raw(raw: cnativeapi::native_view_layout_t) -> Self {
        match raw {
            cnativeapi::NATIVE_VIEW_LAYOUT_ABSOLUTE => Self::Absolute,
            cnativeapi::NATIVE_VIEW_LAYOUT_ROW => Self::Row,
            cnativeapi::NATIVE_VIEW_LAYOUT_COLUMN => Self::Column,
            _ => Self::Absolute,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_view_layout_t {
        self as cnativeapi::native_view_layout_t
    }
}

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum ViewAlignment {
    Stretch = 0,
    Start = 1,
    Center = 2,
    End = 3,
}

impl ViewAlignment {
    pub(crate) fn from_raw(raw: cnativeapi::native_view_alignment_t) -> Self {
        match raw {
            cnativeapi::NATIVE_VIEW_ALIGNMENT_STRETCH => Self::Stretch,
            cnativeapi::NATIVE_VIEW_ALIGNMENT_START => Self::Start,
            cnativeapi::NATIVE_VIEW_ALIGNMENT_CENTER => Self::Center,
            cnativeapi::NATIVE_VIEW_ALIGNMENT_END => Self::End,
            _ => Self::Stretch,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_view_alignment_t {
        self as cnativeapi::native_view_alignment_t
    }
}

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum TextAlignment {
    Start = 0,
    Center = 1,
    End = 2,
}

impl TextAlignment {
    pub(crate) fn from_raw(raw: cnativeapi::native_text_alignment_t) -> Self {
        match raw {
            cnativeapi::NATIVE_TEXT_ALIGNMENT_START => Self::Start,
            cnativeapi::NATIVE_TEXT_ALIGNMENT_CENTER => Self::Center,
            cnativeapi::NATIVE_TEXT_ALIGNMENT_END => Self::End,
            _ => Self::Start,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_text_alignment_t {
        self as cnativeapi::native_text_alignment_t
    }
}

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum ViewCursor {
    Inherit = 0,
    Default = 1,
    Pointer = 2,
    Text = 3,
    Crosshair = 4,
    Grab = 5,
    Grabbing = 6,
    ResizeHorizontal = 7,
    ResizeVertical = 8,
    NotAllowed = 9,
}

impl ViewCursor {
    pub(crate) fn from_raw(raw: cnativeapi::native_view_cursor_t) -> Self {
        match raw {
            cnativeapi::NATIVE_VIEW_CURSOR_INHERIT => Self::Inherit,
            cnativeapi::NATIVE_VIEW_CURSOR_DEFAULT => Self::Default,
            cnativeapi::NATIVE_VIEW_CURSOR_POINTER => Self::Pointer,
            cnativeapi::NATIVE_VIEW_CURSOR_TEXT => Self::Text,
            cnativeapi::NATIVE_VIEW_CURSOR_CROSSHAIR => Self::Crosshair,
            cnativeapi::NATIVE_VIEW_CURSOR_GRAB => Self::Grab,
            cnativeapi::NATIVE_VIEW_CURSOR_GRABBING => Self::Grabbing,
            cnativeapi::NATIVE_VIEW_CURSOR_RESIZE_HORIZONTAL => Self::ResizeHorizontal,
            cnativeapi::NATIVE_VIEW_CURSOR_RESIZE_VERTICAL => Self::ResizeVertical,
            cnativeapi::NATIVE_VIEW_CURSOR_NOT_ALLOWED => Self::NotAllowed,
            _ => Self::Inherit,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_view_cursor_t {
        self as cnativeapi::native_view_cursor_t
    }
}

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum ViewBackend {
    Native = 0,
    WinUi3 = 1,
}

impl ViewBackend {
    pub(crate) fn from_raw(raw: cnativeapi::native_view_backend_t) -> Self {
        match raw {
            cnativeapi::NATIVE_VIEW_BACKEND_NATIVE => Self::Native,
            cnativeapi::NATIVE_VIEW_BACKEND_WIN_UI3 => Self::WinUi3,
            _ => Self::Native,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_view_backend_t {
        self as cnativeapi::native_view_backend_t
    }
}

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum ViewPointerEventKind {
    Down = 0,
    Move = 1,
    Up = 2,
    Cancel = 3,
    Enter = 4,
    Leave = 5,
    SecondaryDown = 6,
}

impl ViewPointerEventKind {
    pub(crate) fn from_raw(raw: cnativeapi::native_view_pointer_event_kind_t) -> Self {
        match raw {
            cnativeapi::NATIVE_VIEW_POINTER_EVENT_KIND_DOWN => Self::Down,
            cnativeapi::NATIVE_VIEW_POINTER_EVENT_KIND_MOVE => Self::Move,
            cnativeapi::NATIVE_VIEW_POINTER_EVENT_KIND_UP => Self::Up,
            cnativeapi::NATIVE_VIEW_POINTER_EVENT_KIND_CANCEL => Self::Cancel,
            cnativeapi::NATIVE_VIEW_POINTER_EVENT_KIND_ENTER => Self::Enter,
            cnativeapi::NATIVE_VIEW_POINTER_EVENT_KIND_LEAVE => Self::Leave,
            cnativeapi::NATIVE_VIEW_POINTER_EVENT_KIND_SECONDARY_DOWN => Self::SecondaryDown,
            _ => Self::Down,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_view_pointer_event_kind_t {
        self as cnativeapi::native_view_pointer_event_kind_t
    }
}

#[repr(i32)]
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub enum TextViewSubmitMode {
    Newline = 0,
    Return = 1,
    CommandReturn = 2,
}

impl TextViewSubmitMode {
    pub(crate) fn from_raw(raw: cnativeapi::native_text_view_submit_mode_t) -> Self {
        match raw {
            cnativeapi::NATIVE_TEXT_VIEW_SUBMIT_MODE_NEWLINE => Self::Newline,
            cnativeapi::NATIVE_TEXT_VIEW_SUBMIT_MODE_RETURN => Self::Return,
            cnativeapi::NATIVE_TEXT_VIEW_SUBMIT_MODE_COMMAND_RETURN => Self::CommandReturn,
            _ => Self::Newline,
        }
    }

    pub(crate) fn to_raw(self) -> cnativeapi::native_text_view_submit_mode_t {
        self as cnativeapi::native_text_view_submit_mode_t
    }
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct TextRange {
    pub start: std::os::raw::c_ulong,
    pub length: std::os::raw::c_ulong,
}

impl TextRange {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_text_range_t) -> Self {
        Self {
            start: raw.start,
            length: raw.length,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfTextRange {
        let mut raw = cnativeapi::native_text_range_t::default();
        raw.start = self.start;
        raw.length = self.length;
        RawOfTextRange { raw, _owned: () }
    }
}

/// `TextRange` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfTextRange {
    pub(crate) raw: cnativeapi::native_text_range_t,
    _owned: (),
}

#[derive(Debug, Clone, PartialEq)]
pub struct TextMeasureOptions {
    pub font_family: Option<String>,
    pub font_size: f64,
    pub font_weight: i32,
    pub italic: bool,
    pub max_width: f64,
    pub line_limit: i32,
    pub line_spacing: f64,
    pub tracking: f64,
}

impl TextMeasureOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_text_measure_options_t) -> Self {
        Self {
            font_family: if raw.font_family.is_null() { None } else { Some(CStr::from_ptr(raw.font_family).to_string_lossy().into_owned()) },
            font_size: raw.font_size,
            font_weight: raw.font_weight,
            italic: raw.italic,
            max_width: raw.max_width,
            line_limit: raw.line_limit,
            line_spacing: raw.line_spacing,
            tracking: raw.tracking,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfTextMeasureOptions {
        let mut raw = cnativeapi::native_text_measure_options_t::default();
        let font_family_owned = self.font_family.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.font_family = font_family_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.font_size = self.font_size;
        raw.font_weight = self.font_weight;
        raw.italic = self.italic;
        raw.max_width = self.max_width;
        raw.line_limit = self.line_limit;
        raw.line_spacing = self.line_spacing;
        raw.tracking = self.tracking;
        RawOfTextMeasureOptions { raw, _owned: (font_family_owned, ()) }
    }
}

/// `TextMeasureOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfTextMeasureOptions {
    pub(crate) raw: cnativeapi::native_text_measure_options_t,
    _owned: (Option<CString>, ()),
}

#[derive(Debug, Clone, PartialEq)]
pub struct FontMetricsOptions {
    pub font_family: Option<String>,
    pub font_size: f64,
    pub font_weight: i32,
    pub italic: bool,
}

impl FontMetricsOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_font_metrics_options_t) -> Self {
        Self {
            font_family: if raw.font_family.is_null() { None } else { Some(CStr::from_ptr(raw.font_family).to_string_lossy().into_owned()) },
            font_size: raw.font_size,
            font_weight: raw.font_weight,
            italic: raw.italic,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfFontMetricsOptions {
        let mut raw = cnativeapi::native_font_metrics_options_t::default();
        let font_family_owned = self.font_family.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.font_family = font_family_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.font_size = self.font_size;
        raw.font_weight = self.font_weight;
        raw.italic = self.italic;
        RawOfFontMetricsOptions { raw, _owned: (font_family_owned, ()) }
    }
}

/// `FontMetricsOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfFontMetricsOptions {
    pub(crate) raw: cnativeapi::native_font_metrics_options_t,
    _owned: (Option<CString>, ()),
}

#[derive(Debug, Clone, PartialEq)]
pub struct FontMetrics {
    pub valid: bool,
    pub is_fallback: bool,
    pub resolved_family: Option<String>,
    pub font_size: f64,
    pub ascent: f64,
    pub descent: f64,
    pub leading: f64,
    pub line_height: f64,
    pub cap_height: f64,
    pub x_height: f64,
}

impl FontMetrics {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_font_metrics_t) -> Self {
        Self {
            valid: raw.valid,
            is_fallback: raw.is_fallback,
            resolved_family: if raw.resolved_family.is_null() { None } else { Some(CStr::from_ptr(raw.resolved_family).to_string_lossy().into_owned()) },
            font_size: raw.font_size,
            ascent: raw.ascent,
            descent: raw.descent,
            leading: raw.leading,
            line_height: raw.line_height,
            cap_height: raw.cap_height,
            x_height: raw.x_height,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfFontMetrics {
        let mut raw = cnativeapi::native_font_metrics_t::default();
        raw.valid = self.valid;
        raw.is_fallback = self.is_fallback;
        let resolved_family_owned = self.resolved_family.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.resolved_family = resolved_family_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.font_size = self.font_size;
        raw.ascent = self.ascent;
        raw.descent = self.descent;
        raw.leading = self.leading;
        raw.line_height = self.line_height;
        raw.cap_height = self.cap_height;
        raw.x_height = self.x_height;
        RawOfFontMetrics { raw, _owned: (resolved_family_owned, ()) }
    }
}

/// `FontMetrics` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfFontMetrics {
    pub(crate) raw: cnativeapi::native_font_metrics_t,
    _owned: (Option<CString>, ()),
}

#[derive(Debug, Clone, PartialEq)]
pub struct ViewFrameUpdate {
    pub view_id: ViewId,
    pub frame: Rectangle,
}

impl ViewFrameUpdate {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_view_frame_update_t) -> Self {
        Self {
            view_id: raw.view_id,
            frame: Rectangle::from_raw(&raw.frame),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfViewFrameUpdate {
        let mut raw = cnativeapi::native_view_frame_update_t::default();
        raw.view_id = self.view_id;
        let frame_nested = self.frame.to_raw();
        raw.frame = frame_nested.raw;
        RawOfViewFrameUpdate { raw, _owned: (frame_nested, ()) }
    }
}

/// `ViewFrameUpdate` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfViewFrameUpdate {
    pub(crate) raw: cnativeapi::native_view_frame_update_t,
    _owned: (RawOfRectangle, ()),
}

#[derive(Debug, Clone, PartialEq)]
pub struct TextRun {
    pub text: Option<String>,
    pub font_family: Option<String>,
    pub font_size: f64,
    pub font_weight: i32,
    pub italic: bool,
    pub underline: bool,
    pub strikethrough: bool,
    pub has_foreground: bool,
    pub foreground: Color,
    pub tracking: f64,
    pub link_index: i32,
}

impl TextRun {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_text_run_t) -> Self {
        Self {
            text: if raw.text.is_null() { None } else { Some(CStr::from_ptr(raw.text).to_string_lossy().into_owned()) },
            font_family: if raw.font_family.is_null() { None } else { Some(CStr::from_ptr(raw.font_family).to_string_lossy().into_owned()) },
            font_size: raw.font_size,
            font_weight: raw.font_weight,
            italic: raw.italic,
            underline: raw.underline,
            strikethrough: raw.strikethrough,
            has_foreground: raw.has_foreground,
            foreground: Color::from_raw(&raw.foreground),
            tracking: raw.tracking,
            link_index: raw.link_index,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfTextRun {
        let mut raw = cnativeapi::native_text_run_t::default();
        let text_owned = self.text.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.text = text_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let font_family_owned = self.font_family.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.font_family = font_family_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.font_size = self.font_size;
        raw.font_weight = self.font_weight;
        raw.italic = self.italic;
        raw.underline = self.underline;
        raw.strikethrough = self.strikethrough;
        raw.has_foreground = self.has_foreground;
        let foreground_nested = self.foreground.to_raw();
        raw.foreground = foreground_nested.raw;
        raw.tracking = self.tracking;
        raw.link_index = self.link_index;
        RawOfTextRun { raw, _owned: (text_owned, font_family_owned, foreground_nested) }
    }
}

/// `TextRun` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfTextRun {
    pub(crate) raw: cnativeapi::native_text_run_t,
    _owned: (Option<CString>, Option<CString>, RawOfColor),
}

/// One `ViewEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum ViewEvent {
    Focused { view_id: ViewId },
    Blurred { view_id: ViewId },
    ButtonClicked { view_id: ViewId },
    TextFieldChanged { view_id: ViewId, text: Option<String> },
    TextFieldSubmitted { view_id: ViewId },
    Updating { view_id: ViewId },
    Resized { view_id: ViewId, new_size: Size },
    Pointer { view_id: ViewId, kind: ViewPointerEventKind, root_x: f64, root_y: f64, modifiers: i32, click_count: i32 },
    Scroll { view_id: ViewId, root_x: f64, root_y: f64, delta_x: f64, delta_y: f64, modifiers: i32 },
    Key { view_id: ViewId, key_code: i32, key_down: bool, modifiers: i32, characters: Option<String>, request: EventRequestRef },
    TextViewChanged { view_id: ViewId, text: Option<String> },
    TextViewSubmitted { view_id: ViewId },
    TextViewContentHeightChanged { view_id: ViewId, content_height: f64 },
    TextViewPasteRequested { view_id: ViewId, request: EventRequestRef },
}

impl ViewEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_view_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_FOCUSED => Self::Focused { view_id: raw.view_id },
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_BLURRED => Self::Blurred { view_id: raw.view_id },
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_BUTTON_CLICKED => Self::ButtonClicked { view_id: raw.view_id },
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_TEXT_FIELD_CHANGED => Self::TextFieldChanged { view_id: raw.view_id, text: if raw.data.text_field_changed.text.is_null() { None } else { Some(CStr::from_ptr(raw.data.text_field_changed.text).to_string_lossy().into_owned()) } },
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_TEXT_FIELD_SUBMITTED => Self::TextFieldSubmitted { view_id: raw.view_id },
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_UPDATING => Self::Updating { view_id: raw.view_id },
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_RESIZED => Self::Resized { view_id: raw.view_id, new_size: Size::from_raw(&raw.data.resized.new_size) },
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_POINTER => Self::Pointer { view_id: raw.view_id, kind: ViewPointerEventKind::from_raw(raw.data.pointer.kind), root_x: raw.data.pointer.root_x, root_y: raw.data.pointer.root_y, modifiers: raw.data.pointer.modifiers, click_count: raw.data.pointer.click_count },
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_SCROLL => Self::Scroll { view_id: raw.view_id, root_x: raw.data.scroll.root_x, root_y: raw.data.scroll.root_y, delta_x: raw.data.scroll.delta_x, delta_y: raw.data.scroll.delta_y, modifiers: raw.data.scroll.modifiers },
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_KEY => Self::Key { view_id: raw.view_id, key_code: raw.data.key.key_code, key_down: raw.data.key.key_down, modifiers: raw.data.key.modifiers, characters: if raw.data.key.characters.is_null() { None } else { Some(CStr::from_ptr(raw.data.key.characters).to_string_lossy().into_owned()) }, request: EventRequestRef::from_raw(raw.data.key.request) },
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_TEXT_VIEW_CHANGED => Self::TextViewChanged { view_id: raw.view_id, text: if raw.data.text_view_changed.text.is_null() { None } else { Some(CStr::from_ptr(raw.data.text_view_changed.text).to_string_lossy().into_owned()) } },
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_TEXT_VIEW_SUBMITTED => Self::TextViewSubmitted { view_id: raw.view_id },
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_TEXT_VIEW_CONTENT_HEIGHT_CHANGED => Self::TextViewContentHeightChanged { view_id: raw.view_id, content_height: raw.data.text_view_content_height_changed.content_height },
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_TEXT_VIEW_PASTE_REQUESTED => Self::TextViewPasteRequested { view_id: raw.view_id, request: EventRequestRef::from_raw(raw.data.text_view_paste_requested.request) },
            _ => return None,
        })
    }
}

/// Owned handle to a native `View`.
#[derive(Debug)]
#[repr(transparent)]
pub struct View {
    handle: cnativeapi::native_view_t,
}

impl View {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_view_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_view_t {
        self.handle
    }

    /// Creates a new `View`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_view_create())
        }
    }

    /// Creates a new `View`; returns `None` if the native side failed.
    ///
    /// # Safety
    /// Raw pointers must reference valid platform objects of the expected type.
    /// The caller must uphold the native API's thread and lifetime requirements,
    /// including keeping objects alive while the returned wrapper uses them.
    pub unsafe fn with_native_view(native_view: *mut std::ffi::c_void) -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_view_create_with_native_view(native_view))
        }
    }

    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_view_is_supported()
        }
    }

    pub fn is_backend_supported(backend: ViewBackend) -> bool {
        unsafe {
            cnativeapi::native_view_is_backend_supported(backend.to_raw())
        }
    }

    pub fn set_default_backend(backend: ViewBackend) -> bool {
        unsafe {
            cnativeapi::native_view_set_default_backend(backend.to_raw())
        }
    }

    pub fn get_default_backend() -> ViewBackend {
        unsafe {
            ViewBackend::from_raw(cnativeapi::native_view_get_default_backend())
        }
    }

    pub fn begin_updates() {
        unsafe {
            cnativeapi::native_view_begin_updates();
        }
    }

    pub fn end_updates(redraw: bool) {
        unsafe {
            cnativeapi::native_view_end_updates(redraw);
        }
    }

    pub fn is_updating() -> bool {
        unsafe {
            cnativeapi::native_view_is_updating()
        }
    }

    pub fn set_frames(updates: &[ViewFrameUpdate]) {
        let updates_owned: Vec<_> = updates.iter().map(|value| value.to_raw()).collect();
        let updates_raw: Vec<_> = updates_owned.iter().map(|value| value.raw).collect();
        unsafe {
            cnativeapi::native_view_set_frames(if updates_raw.is_empty() { std::ptr::null() } else { updates_raw.as_ptr() }, updates_raw.len());
        }
    }

    pub fn measure_text(text: &str, options: &TextMeasureOptions) -> Size {
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        let options_raw = options.to_raw();
        unsafe {
            let raw = cnativeapi::native_view_measure_text(text_native.as_ptr(), options_raw.raw);
            Size::from_raw(&raw)
        }
    }

    pub fn measure_font_metrics(options: &FontMetricsOptions) -> FontMetrics {
        let options_raw = options.to_raw();
        unsafe {
            let mut raw = cnativeapi::native_view_measure_font_metrics(options_raw.raw);
            let result = FontMetrics::from_raw(&raw);
            cnativeapi::native_font_metrics_free(&mut raw);
            result
        }
    }

    pub fn request_update(&self) -> bool {
        unsafe {
            cnativeapi::native_view_request_update(self.handle)
        }
    }

    pub fn cancel_update(&self) {
        unsafe {
            cnativeapi::native_view_cancel_update(self.handle);
        }
    }

    pub fn is_update_pending(&self) -> bool {
        unsafe {
            cnativeapi::native_view_is_update_pending(self.handle)
        }
    }

    pub fn id(&self) -> ViewId {
        unsafe {
            cnativeapi::native_view_get_id(self.handle)
        }
    }

    pub fn backend(&self) -> ViewBackend {
        unsafe {
            ViewBackend::from_raw(cnativeapi::native_view_get_backend(self.handle))
        }
    }

    pub fn add_subview(&self, subview: Option<&View>) {
        unsafe {
            cnativeapi::native_view_add_subview(self.handle, subview.map_or(0, |value| value.as_raw()));
        }
    }

    pub fn insert_subview(&self, index: std::os::raw::c_ulong, subview: Option<&View>) {
        unsafe {
            cnativeapi::native_view_insert_subview(self.handle, index, subview.map_or(0, |value| value.as_raw()));
        }
    }

    pub fn remove_subview(&self, subview: Option<&View>) -> bool {
        unsafe {
            cnativeapi::native_view_remove_subview(self.handle, subview.map_or(0, |value| value.as_raw()))
        }
    }

    pub fn remove_subview_at(&self, index: std::os::raw::c_ulong) -> bool {
        unsafe {
            cnativeapi::native_view_remove_subview_at(self.handle, index)
        }
    }

    pub fn clear_subviews(&self) {
        unsafe {
            cnativeapi::native_view_clear_subviews(self.handle);
        }
    }

    pub fn subview_count(&self) -> std::os::raw::c_ulong {
        unsafe {
            cnativeapi::native_view_get_subview_count(self.handle)
        }
    }

    pub fn get_subview_at(&self, index: std::os::raw::c_ulong) -> Option<View> {
        unsafe {
            View::from_raw(cnativeapi::native_view_get_subview_at(self.handle, index))
        }
    }

    pub fn subviews(&self) -> Vec<View> {
        unsafe {
            let mut list = cnativeapi::native_view_get_subviews(self.handle);
            let mut items = Vec::new();
            if !list.views.is_null() {
                for index in 0..list.count as isize {
                    if let Some(item) = View::from_raw(*list.views.offset(index)) {
                        items.push(item);
                    }
                }
            }
            // Handles are now owned by `items`; drop just the array.
            cnativeapi::native_view_list_release(&mut list);
            items
        }
    }

    pub fn parent(&self) -> Option<View> {
        unsafe {
            View::from_raw(cnativeapi::native_view_get_parent(self.handle))
        }
    }

    pub fn window(&self) -> Option<Window> {
        unsafe {
            Window::from_raw(cnativeapi::native_view_get_window(self.handle))
        }
    }

    pub fn set_frame(&self, frame: &Rectangle) {
        let frame_raw = frame.to_raw();
        unsafe {
            cnativeapi::native_view_set_frame(self.handle, frame_raw.raw);
        }
    }

    pub fn frame(&self) -> Rectangle {
        unsafe {
            let raw = cnativeapi::native_view_get_frame(self.handle);
            Rectangle::from_raw(&raw)
        }
    }

    pub fn bounds_in_root(&self) -> Rectangle {
        unsafe {
            let raw = cnativeapi::native_view_get_bounds_in_root(self.handle);
            Rectangle::from_raw(&raw)
        }
    }

    pub fn set_preferred_size(&self, size: &Size) {
        let size_raw = size.to_raw();
        unsafe {
            cnativeapi::native_view_set_preferred_size(self.handle, size_raw.raw);
        }
    }

    pub fn preferred_size(&self) -> Size {
        unsafe {
            let raw = cnativeapi::native_view_get_preferred_size(self.handle);
            Size::from_raw(&raw)
        }
    }

    pub fn intrinsic_size(&self) -> Size {
        unsafe {
            let raw = cnativeapi::native_view_get_intrinsic_size(self.handle);
            Size::from_raw(&raw)
        }
    }

    pub fn set_flex(&self, flex: f64) {
        unsafe {
            cnativeapi::native_view_set_flex(self.handle, flex);
        }
    }

    pub fn flex(&self) -> f64 {
        unsafe {
            cnativeapi::native_view_get_flex(self.handle)
        }
    }

    pub fn set_alignment(&self, alignment: ViewAlignment) {
        unsafe {
            cnativeapi::native_view_set_alignment(self.handle, alignment.to_raw());
        }
    }

    pub fn alignment(&self) -> ViewAlignment {
        unsafe {
            ViewAlignment::from_raw(cnativeapi::native_view_get_alignment(self.handle))
        }
    }

    pub fn set_layout(&self, layout: ViewLayout) {
        unsafe {
            cnativeapi::native_view_set_layout(self.handle, layout.to_raw());
        }
    }

    pub fn layout(&self) -> ViewLayout {
        unsafe {
            ViewLayout::from_raw(cnativeapi::native_view_get_layout(self.handle))
        }
    }

    pub fn set_spacing(&self, spacing: f64) {
        unsafe {
            cnativeapi::native_view_set_spacing(self.handle, spacing);
        }
    }

    pub fn spacing(&self) -> f64 {
        unsafe {
            cnativeapi::native_view_get_spacing(self.handle)
        }
    }

    pub fn set_padding(&self, padding: &EdgeInsets) {
        let padding_raw = padding.to_raw();
        unsafe {
            cnativeapi::native_view_set_padding(self.handle, padding_raw.raw);
        }
    }

    pub fn padding(&self) -> EdgeInsets {
        unsafe {
            let raw = cnativeapi::native_view_get_padding(self.handle);
            EdgeInsets::from_raw(&raw)
        }
    }

    pub fn set_visible(&self, is_visible: bool) {
        unsafe {
            cnativeapi::native_view_set_visible(self.handle, is_visible);
        }
    }

    pub fn is_visible(&self) -> bool {
        unsafe {
            cnativeapi::native_view_is_visible(self.handle)
        }
    }

    pub fn set_enabled(&self, is_enabled: bool) {
        unsafe {
            cnativeapi::native_view_set_enabled(self.handle, is_enabled);
        }
    }

    pub fn is_enabled(&self) -> bool {
        unsafe {
            cnativeapi::native_view_is_enabled(self.handle)
        }
    }

    pub fn set_background_color(&self, color: &Color) {
        let color_raw = color.to_raw();
        unsafe {
            cnativeapi::native_view_set_background_color(self.handle, color_raw.raw);
        }
    }

    pub fn background_color(&self) -> Color {
        unsafe {
            let raw = cnativeapi::native_view_get_background_color(self.handle);
            Color::from_raw(&raw)
        }
    }

    pub fn set_border(&self, color: &Color, width: f64) {
        let color_raw = color.to_raw();
        unsafe {
            cnativeapi::native_view_set_border(self.handle, color_raw.raw, width);
        }
    }

    pub fn border_color(&self) -> Color {
        unsafe {
            let raw = cnativeapi::native_view_get_border_color(self.handle);
            Color::from_raw(&raw)
        }
    }

    pub fn border_width(&self) -> f64 {
        unsafe {
            cnativeapi::native_view_get_border_width(self.handle)
        }
    }

    pub fn set_corner_radius(&self, radius: f64) {
        unsafe {
            cnativeapi::native_view_set_corner_radius(self.handle, radius);
        }
    }

    pub fn corner_radius(&self) -> f64 {
        unsafe {
            cnativeapi::native_view_get_corner_radius(self.handle)
        }
    }

    pub fn set_opacity(&self, opacity: f64) {
        unsafe {
            cnativeapi::native_view_set_opacity(self.handle, opacity);
        }
    }

    pub fn opacity(&self) -> f64 {
        unsafe {
            cnativeapi::native_view_get_opacity(self.handle)
        }
    }

    pub fn set_clip_to_bounds(&self, is_clip_to_bounds: bool) {
        unsafe {
            cnativeapi::native_view_set_clip_to_bounds(self.handle, is_clip_to_bounds);
        }
    }

    pub fn is_clip_to_bounds(&self) -> bool {
        unsafe {
            cnativeapi::native_view_is_clip_to_bounds(self.handle)
        }
    }

    pub fn set_hit_test_visible(&self, is_hit_test_visible: bool) {
        unsafe {
            cnativeapi::native_view_set_hit_test_visible(self.handle, is_hit_test_visible);
        }
    }

    pub fn is_hit_test_visible(&self) -> bool {
        unsafe {
            cnativeapi::native_view_is_hit_test_visible(self.handle)
        }
    }

    pub fn set_inactive_hover_enabled(&self, is_inactive_hover_enabled: bool) {
        unsafe {
            cnativeapi::native_view_set_inactive_hover_enabled(self.handle, is_inactive_hover_enabled);
        }
    }

    pub fn is_inactive_hover_enabled(&self) -> bool {
        unsafe {
            cnativeapi::native_view_is_inactive_hover_enabled(self.handle)
        }
    }

    pub fn set_shadow(&self, color: &Color, radius: f64, offset_x: f64, offset_y: f64) {
        let color_raw = color.to_raw();
        unsafe {
            cnativeapi::native_view_set_shadow(self.handle, color_raw.raw, radius, offset_x, offset_y);
        }
    }

    pub fn clear_shadow(&self) {
        unsafe {
            cnativeapi::native_view_clear_shadow(self.handle);
        }
    }

    pub fn has_shadow(&self) -> bool {
        unsafe {
            cnativeapi::native_view_has_shadow(self.handle)
        }
    }

    pub fn set_transform(&self, scale_x: f64, scale_y: f64, rotation_degrees: f64) {
        unsafe {
            cnativeapi::native_view_set_transform(self.handle, scale_x, scale_y, rotation_degrees);
        }
    }

    pub fn reset_transform(&self) {
        unsafe {
            cnativeapi::native_view_reset_transform(self.handle);
        }
    }

    pub fn set_tooltip(&self, tooltip: Option<&str>) {
        let tooltip_native = tooltip.map(|value| CString::new(value).expect("string argument contains interior nul byte"));
        unsafe {
            cnativeapi::native_view_set_tooltip(self.handle, tooltip_native.as_ref().map_or(std::ptr::null(), |value| value.as_ptr()));
        }
    }

    pub fn tooltip(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_view_get_tooltip(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_cursor(&self, cursor: ViewCursor) {
        unsafe {
            cnativeapi::native_view_set_cursor(self.handle, cursor.to_raw());
        }
    }

    pub fn cursor(&self) -> ViewCursor {
        unsafe {
            ViewCursor::from_raw(cnativeapi::native_view_get_cursor(self.handle))
        }
    }

    pub fn set_accessibility_label(&self, label: Option<&str>) {
        let label_native = label.map(|value| CString::new(value).expect("string argument contains interior nul byte"));
        unsafe {
            cnativeapi::native_view_set_accessibility_label(self.handle, label_native.as_ref().map_or(std::ptr::null(), |value| value.as_ptr()));
        }
    }

    pub fn accessibility_label(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_view_get_accessibility_label(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn focus(&self) {
        unsafe {
            cnativeapi::native_view_focus(self.handle);
        }
    }

    pub fn blur(&self) {
        unsafe {
            cnativeapi::native_view_blur(self.handle);
        }
    }

    pub fn is_focused(&self) -> bool {
        unsafe {
            cnativeapi::native_view_is_focused(self.handle)
        }
    }

    /// Platform-specific native object behind this handle.
    pub fn native_object(&self) -> *mut std::ffi::c_void {
        unsafe { cnativeapi::native_view_get_native_object(self.handle) }
    }

    /// Registers `callback` for every `ViewEvent` this `View` emits.
    ///
    /// The closure is dropped on the main thread once the listener is removed
    /// or its emitter destroyed.
    pub fn add_listener(&self, callback: impl Fn(&ViewEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_view_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() {
                return;
            }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let callback = &*(user_data as *const Box<dyn Fn(&ViewEvent) + Send + Sync>);
                if let Some(event) = ViewEvent::from_raw(&*event) {
                    callback(&event);
                }
            }));
        }
        let boxed: Box<Box<dyn Fn(&ViewEvent) + Send + Sync>> = Box::new(Box::new(callback));
        let user_data = Box::into_raw(boxed) as *mut std::ffi::c_void;
        unsafe extern "C" fn release(user_data: *mut std::ffi::c_void) {
            if !user_data.is_null() {
                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                    drop(Box::from_raw(user_data as *mut Box<dyn Fn(&ViewEvent) + Send + Sync>));
                }));
            }
        }
        unsafe { cnativeapi::native_view_add_listener(self.handle, Some(trampoline), user_data, Some(release)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool {
        unsafe { cnativeapi::native_view_remove_listener(self.handle, listener_id) }
    }

}

impl Drop for View {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_view_free(self.handle) };
        }
    }
}

/// A `View` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ViewRef(cnativeapi::native_view_t);

impl ViewRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_view_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_view_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `View` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&View) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(View { handle: self.0 });
        f(&borrowed)
    }
}

/// Owned handle to a native `Label`.
///
/// Derefs to [`View`]: the C ABI resolves this handle as a `View` too, so
/// every `View` method is available and a `&Label` coerces to `&View`.
#[derive(Debug)]
#[repr(transparent)]
pub struct Label {
    handle: cnativeapi::native_label_t,
}

impl std::ops::Deref for Label {
    type Target = View;
    fn deref(&self) -> &View {
        // Both are #[repr(transparent)] over the same handle type.
        unsafe { &*(self as *const Label as *const View) }
    }
}

impl AsRef<View> for Label {
    fn as_ref(&self) -> &View {
        self
    }
}

impl Label {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_label_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_label_t {
        self.handle
    }

    /// Creates a new `Label`; returns `None` if the native side failed.
    pub fn new(text: &str) -> Option<Self> {
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        unsafe {
            Self::from_raw(cnativeapi::native_label_create(text_native.as_ptr()))
        }
    }

    pub fn set_text(&self, text: &str) {
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_label_set_text(self.handle, text_native.as_ptr());
        }
    }

    pub fn text(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_label_get_text(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_text_color(&self, color: &Color) {
        let color_raw = color.to_raw();
        unsafe {
            cnativeapi::native_label_set_text_color(self.handle, color_raw.raw);
        }
    }

    pub fn text_color(&self) -> Color {
        unsafe {
            let raw = cnativeapi::native_label_get_text_color(self.handle);
            Color::from_raw(&raw)
        }
    }

    pub fn set_font_size(&self, size: f64) {
        unsafe {
            cnativeapi::native_label_set_font_size(self.handle, size);
        }
    }

    pub fn font_size(&self) -> f64 {
        unsafe {
            cnativeapi::native_label_get_font_size(self.handle)
        }
    }

    pub fn set_font_family(&self, family: Option<&str>) {
        let family_native = family.map(|value| CString::new(value).expect("string argument contains interior nul byte"));
        unsafe {
            cnativeapi::native_label_set_font_family(self.handle, family_native.as_ref().map_or(std::ptr::null(), |value| value.as_ptr()));
        }
    }

    pub fn font_family(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_label_get_font_family(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_font_weight(&self, weight: i32) {
        unsafe {
            cnativeapi::native_label_set_font_weight(self.handle, weight);
        }
    }

    pub fn font_weight(&self) -> i32 {
        unsafe {
            cnativeapi::native_label_get_font_weight(self.handle)
        }
    }

    pub fn set_text_alignment(&self, alignment: TextAlignment) {
        unsafe {
            cnativeapi::native_label_set_text_alignment(self.handle, alignment.to_raw());
        }
    }

    pub fn text_alignment(&self) -> TextAlignment {
        unsafe {
            TextAlignment::from_raw(cnativeapi::native_label_get_text_alignment(self.handle))
        }
    }

    pub fn set_line_limit(&self, limit: i32) {
        unsafe {
            cnativeapi::native_label_set_line_limit(self.handle, limit);
        }
    }

    pub fn line_limit(&self) -> i32 {
        unsafe {
            cnativeapi::native_label_get_line_limit(self.handle)
        }
    }

    pub fn set_line_height(&self, height: f64) {
        unsafe {
            cnativeapi::native_label_set_line_height(self.handle, height);
        }
    }

    pub fn line_height(&self) -> f64 {
        unsafe {
            cnativeapi::native_label_get_line_height(self.handle)
        }
    }

    pub fn set_line_spacing(&self, spacing: f64) {
        unsafe {
            cnativeapi::native_label_set_line_spacing(self.handle, spacing);
        }
    }

    pub fn line_spacing(&self) -> f64 {
        unsafe {
            cnativeapi::native_label_get_line_spacing(self.handle)
        }
    }

    pub fn set_tracking(&self, tracking: f64) {
        unsafe {
            cnativeapi::native_label_set_tracking(self.handle, tracking);
        }
    }

    pub fn tracking(&self) -> f64 {
        unsafe {
            cnativeapi::native_label_get_tracking(self.handle)
        }
    }

    pub fn set_text_runs(&self, runs: &[TextRun]) {
        let runs_owned: Vec<_> = runs.iter().map(|value| value.to_raw()).collect();
        let runs_raw: Vec<_> = runs_owned.iter().map(|value| value.raw).collect();
        unsafe {
            cnativeapi::native_label_set_text_runs(self.handle, if runs_raw.is_empty() { std::ptr::null() } else { runs_raw.as_ptr() }, runs_raw.len());
        }
    }

    pub fn clear_text_runs(&self) {
        unsafe {
            cnativeapi::native_label_clear_text_runs(self.handle);
        }
    }

}

impl Drop for Label {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_label_free(self.handle) };
        }
    }
}

/// A `Label` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct LabelRef(cnativeapi::native_label_t);

impl LabelRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_label_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_label_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `Label` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&Label) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(Label { handle: self.0 });
        f(&borrowed)
    }
}

/// Owned handle to a native `Button`.
///
/// Derefs to [`View`]: the C ABI resolves this handle as a `View` too, so
/// every `View` method is available and a `&Button` coerces to `&View`.
#[derive(Debug)]
#[repr(transparent)]
pub struct Button {
    handle: cnativeapi::native_button_t,
}

impl std::ops::Deref for Button {
    type Target = View;
    fn deref(&self) -> &View {
        // Both are #[repr(transparent)] over the same handle type.
        unsafe { &*(self as *const Button as *const View) }
    }
}

impl AsRef<View> for Button {
    fn as_ref(&self) -> &View {
        self
    }
}

impl Button {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_button_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_button_t {
        self.handle
    }

    /// Creates a new `Button`; returns `None` if the native side failed.
    pub fn new(text: &str) -> Option<Self> {
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        unsafe {
            Self::from_raw(cnativeapi::native_button_create(text_native.as_ptr()))
        }
    }

    pub fn set_text(&self, text: &str) {
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_button_set_text(self.handle, text_native.as_ptr());
        }
    }

    pub fn text(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_button_get_text(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_font_size(&self, size: f64) {
        unsafe {
            cnativeapi::native_button_set_font_size(self.handle, size);
        }
    }

    pub fn font_size(&self) -> f64 {
        unsafe {
            cnativeapi::native_button_get_font_size(self.handle)
        }
    }

    pub fn set_font_family(&self, family: Option<&str>) {
        let family_native = family.map(|value| CString::new(value).expect("string argument contains interior nul byte"));
        unsafe {
            cnativeapi::native_button_set_font_family(self.handle, family_native.as_ref().map_or(std::ptr::null(), |value| value.as_ptr()));
        }
    }

    pub fn font_family(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_button_get_font_family(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_font_weight(&self, weight: i32) {
        unsafe {
            cnativeapi::native_button_set_font_weight(self.handle, weight);
        }
    }

    pub fn font_weight(&self) -> i32 {
        unsafe {
            cnativeapi::native_button_get_font_weight(self.handle)
        }
    }

}

impl Drop for Button {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_button_free(self.handle) };
        }
    }
}

/// A `Button` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ButtonRef(cnativeapi::native_button_t);

impl ButtonRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_button_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_button_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `Button` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&Button) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(Button { handle: self.0 });
        f(&borrowed)
    }
}

/// Owned handle to a native `TextField`.
///
/// Derefs to [`View`]: the C ABI resolves this handle as a `View` too, so
/// every `View` method is available and a `&TextField` coerces to `&View`.
#[derive(Debug)]
#[repr(transparent)]
pub struct TextField {
    handle: cnativeapi::native_text_field_t,
}

impl std::ops::Deref for TextField {
    type Target = View;
    fn deref(&self) -> &View {
        // Both are #[repr(transparent)] over the same handle type.
        unsafe { &*(self as *const TextField as *const View) }
    }
}

impl AsRef<View> for TextField {
    fn as_ref(&self) -> &View {
        self
    }
}

impl TextField {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_text_field_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_text_field_t {
        self.handle
    }

    /// Creates a new `TextField`; returns `None` if the native side failed.
    pub fn new(text: &str) -> Option<Self> {
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        unsafe {
            Self::from_raw(cnativeapi::native_text_field_create(text_native.as_ptr()))
        }
    }

    pub fn set_text(&self, text: &str) {
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_text_field_set_text(self.handle, text_native.as_ptr());
        }
    }

    pub fn text(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_text_field_get_text(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_text_color(&self, color: &Color) {
        let color_raw = color.to_raw();
        unsafe {
            cnativeapi::native_text_field_set_text_color(self.handle, color_raw.raw);
        }
    }

    pub fn text_color(&self) -> Color {
        unsafe {
            let raw = cnativeapi::native_text_field_get_text_color(self.handle);
            Color::from_raw(&raw)
        }
    }

    pub fn set_font_size(&self, size: f64) {
        unsafe {
            cnativeapi::native_text_field_set_font_size(self.handle, size);
        }
    }

    pub fn font_size(&self) -> f64 {
        unsafe {
            cnativeapi::native_text_field_get_font_size(self.handle)
        }
    }

    pub fn set_font_family(&self, family: Option<&str>) {
        let family_native = family.map(|value| CString::new(value).expect("string argument contains interior nul byte"));
        unsafe {
            cnativeapi::native_text_field_set_font_family(self.handle, family_native.as_ref().map_or(std::ptr::null(), |value| value.as_ptr()));
        }
    }

    pub fn font_family(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_text_field_get_font_family(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_font_weight(&self, weight: i32) {
        unsafe {
            cnativeapi::native_text_field_set_font_weight(self.handle, weight);
        }
    }

    pub fn font_weight(&self) -> i32 {
        unsafe {
            cnativeapi::native_text_field_get_font_weight(self.handle)
        }
    }

    pub fn set_text_alignment(&self, alignment: TextAlignment) {
        unsafe {
            cnativeapi::native_text_field_set_text_alignment(self.handle, alignment.to_raw());
        }
    }

    pub fn text_alignment(&self) -> TextAlignment {
        unsafe {
            TextAlignment::from_raw(cnativeapi::native_text_field_get_text_alignment(self.handle))
        }
    }

    pub fn set_placeholder(&self, placeholder: Option<&str>) {
        let placeholder_native = placeholder.map(|value| CString::new(value).expect("string argument contains interior nul byte"));
        unsafe {
            cnativeapi::native_text_field_set_placeholder(self.handle, placeholder_native.as_ref().map_or(std::ptr::null(), |value| value.as_ptr()));
        }
    }

    pub fn placeholder(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_text_field_get_placeholder(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_editable(&self, is_editable: bool) {
        unsafe {
            cnativeapi::native_text_field_set_editable(self.handle, is_editable);
        }
    }

    pub fn is_editable(&self) -> bool {
        unsafe {
            cnativeapi::native_text_field_is_editable(self.handle)
        }
    }

    pub fn set_secure(&self, is_secure: bool) {
        unsafe {
            cnativeapi::native_text_field_set_secure(self.handle, is_secure);
        }
    }

    pub fn is_secure(&self) -> bool {
        unsafe {
            cnativeapi::native_text_field_is_secure(self.handle)
        }
    }

    pub fn set_multiline(&self, is_multiline: bool) {
        unsafe {
            cnativeapi::native_text_field_set_multiline(self.handle, is_multiline);
        }
    }

    pub fn is_multiline(&self) -> bool {
        unsafe {
            cnativeapi::native_text_field_is_multiline(self.handle)
        }
    }

    pub fn set_bordered(&self, is_bordered: bool) {
        unsafe {
            cnativeapi::native_text_field_set_bordered(self.handle, is_bordered);
        }
    }

    pub fn is_bordered(&self) -> bool {
        unsafe {
            cnativeapi::native_text_field_is_bordered(self.handle)
        }
    }

    pub fn set_selection(&self, range: &TextRange) {
        let range_raw = range.to_raw();
        unsafe {
            cnativeapi::native_text_field_set_selection(self.handle, range_raw.raw);
        }
    }

    pub fn selection(&self) -> TextRange {
        unsafe {
            let raw = cnativeapi::native_text_field_get_selection(self.handle);
            TextRange::from_raw(&raw)
        }
    }

    pub fn is_composing(&self) -> bool {
        unsafe {
            cnativeapi::native_text_field_is_composing(self.handle)
        }
    }

}

impl Drop for TextField {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_text_field_free(self.handle) };
        }
    }
}

/// A `TextField` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct TextFieldRef(cnativeapi::native_text_field_t);

impl TextFieldRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_text_field_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_text_field_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `TextField` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&TextField) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(TextField { handle: self.0 });
        f(&borrowed)
    }
}

/// Owned handle to a native `TextView`.
///
/// Derefs to [`View`]: the C ABI resolves this handle as a `View` too, so
/// every `View` method is available and a `&TextView` coerces to `&View`.
#[derive(Debug)]
#[repr(transparent)]
pub struct TextView {
    handle: cnativeapi::native_text_view_t,
}

impl std::ops::Deref for TextView {
    type Target = View;
    fn deref(&self) -> &View {
        // Both are #[repr(transparent)] over the same handle type.
        unsafe { &*(self as *const TextView as *const View) }
    }
}

impl AsRef<View> for TextView {
    fn as_ref(&self) -> &View {
        self
    }
}

impl TextView {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_text_view_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_text_view_t {
        self.handle
    }

    /// Creates a new `TextView`; returns `None` if the native side failed.
    pub fn new(text: &str) -> Option<Self> {
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        unsafe {
            Self::from_raw(cnativeapi::native_text_view_create(text_native.as_ptr()))
        }
    }

    pub fn set_text(&self, text: &str) {
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        unsafe {
            cnativeapi::native_text_view_set_text(self.handle, text_native.as_ptr());
        }
    }

    pub fn text(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_text_view_get_text(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_editable(&self, is_editable: bool) {
        unsafe {
            cnativeapi::native_text_view_set_editable(self.handle, is_editable);
        }
    }

    pub fn is_editable(&self) -> bool {
        unsafe {
            cnativeapi::native_text_view_is_editable(self.handle)
        }
    }

    pub fn set_selectable(&self, is_selectable: bool) {
        unsafe {
            cnativeapi::native_text_view_set_selectable(self.handle, is_selectable);
        }
    }

    pub fn is_selectable(&self) -> bool {
        unsafe {
            cnativeapi::native_text_view_is_selectable(self.handle)
        }
    }

    pub fn set_font_size(&self, font_size: f64) {
        unsafe {
            cnativeapi::native_text_view_set_font_size(self.handle, font_size);
        }
    }

    pub fn font_size(&self) -> f64 {
        unsafe {
            cnativeapi::native_text_view_get_font_size(self.handle)
        }
    }

    pub fn set_line_height(&self, line_height: f64) {
        unsafe {
            cnativeapi::native_text_view_set_line_height(self.handle, line_height);
        }
    }

    pub fn line_height(&self) -> f64 {
        unsafe {
            cnativeapi::native_text_view_get_line_height(self.handle)
        }
    }

    pub fn set_selection_color(&self, selection_color: &Color) {
        let selection_color_raw = selection_color.to_raw();
        unsafe {
            cnativeapi::native_text_view_set_selection_color(self.handle, selection_color_raw.raw);
        }
    }

    pub fn selection_color(&self) -> Color {
        unsafe {
            let raw = cnativeapi::native_text_view_get_selection_color(self.handle);
            Color::from_raw(&raw)
        }
    }

    pub fn set_placeholder(&self, placeholder: Option<&str>) {
        let placeholder_native = placeholder.map(|value| CString::new(value).expect("string argument contains interior nul byte"));
        unsafe {
            cnativeapi::native_text_view_set_placeholder(self.handle, placeholder_native.as_ref().map_or(std::ptr::null(), |value| value.as_ptr()));
        }
    }

    pub fn placeholder(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_text_view_get_placeholder(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn set_placeholder_color(&self, placeholder_color: &Color) {
        let placeholder_color_raw = placeholder_color.to_raw();
        unsafe {
            cnativeapi::native_text_view_set_placeholder_color(self.handle, placeholder_color_raw.raw);
        }
    }

    pub fn placeholder_color(&self) -> Color {
        unsafe {
            let raw = cnativeapi::native_text_view_get_placeholder_color(self.handle);
            Color::from_raw(&raw)
        }
    }

    pub fn set_placeholder_wrapped(&self, is_placeholder_wrapped: bool) {
        unsafe {
            cnativeapi::native_text_view_set_placeholder_wrapped(self.handle, is_placeholder_wrapped);
        }
    }

    pub fn is_placeholder_wrapped(&self) -> bool {
        unsafe {
            cnativeapi::native_text_view_is_placeholder_wrapped(self.handle)
        }
    }

    pub fn set_submit_mode(&self, submit_mode: TextViewSubmitMode) {
        unsafe {
            cnativeapi::native_text_view_set_submit_mode(self.handle, submit_mode.to_raw());
        }
    }

    pub fn submit_mode(&self) -> TextViewSubmitMode {
        unsafe {
            TextViewSubmitMode::from_raw(cnativeapi::native_text_view_get_submit_mode(self.handle))
        }
    }

    pub fn set_accessibility_identifier(&self, accessibility_identifier: Option<&str>) {
        let accessibility_identifier_native = accessibility_identifier.map(|value| CString::new(value).expect("string argument contains interior nul byte"));
        unsafe {
            cnativeapi::native_text_view_set_accessibility_identifier(self.handle, accessibility_identifier_native.as_ref().map_or(std::ptr::null(), |value| value.as_ptr()));
        }
    }

    pub fn accessibility_identifier(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_text_view_get_accessibility_identifier(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn is_composing(&self) -> bool {
        unsafe {
            cnativeapi::native_text_view_is_composing(self.handle)
        }
    }

    pub fn select_all(&self) {
        unsafe {
            cnativeapi::native_text_view_select_all(self.handle);
        }
    }

    pub fn content_height(&self) -> f64 {
        unsafe {
            cnativeapi::native_text_view_get_content_height(self.handle)
        }
    }

}

impl Drop for TextView {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_text_view_free(self.handle) };
        }
    }
}

/// A `TextView` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct TextViewRef(cnativeapi::native_text_view_t);

impl TextViewRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_text_view_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_text_view_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `TextView` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&TextView) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(TextView { handle: self.0 });
        f(&borrowed)
    }
}

/// Owned handle to a native `ImageView`.
///
/// Derefs to [`View`]: the C ABI resolves this handle as a `View` too, so
/// every `View` method is available and a `&ImageView` coerces to `&View`.
#[derive(Debug)]
#[repr(transparent)]
pub struct ImageView {
    handle: cnativeapi::native_image_view_t,
}

impl std::ops::Deref for ImageView {
    type Target = View;
    fn deref(&self) -> &View {
        // Both are #[repr(transparent)] over the same handle type.
        unsafe { &*(self as *const ImageView as *const View) }
    }
}

impl AsRef<View> for ImageView {
    fn as_ref(&self) -> &View {
        self
    }
}

impl ImageView {
    /// Adopts a handle returned by the C API.
    ///
    /// # Safety
    /// `handle` must be a live handle that is not owned elsewhere.
    pub unsafe fn from_raw(handle: cnativeapi::native_image_view_t) -> Option<Self> {
        if handle == 0 {
            None
        } else {
            Some(Self { handle })
        }
    }

    /// Borrows the underlying C handle.
    pub fn as_raw(&self) -> cnativeapi::native_image_view_t {
        self.handle
    }

    /// Creates a new `ImageView`; returns `None` if the native side failed.
    pub fn new() -> Option<Self> {
        unsafe {
            Self::from_raw(cnativeapi::native_image_view_create())
        }
    }

    pub fn set_image(&self, image: Option<&Image>) {
        unsafe {
            cnativeapi::native_image_view_set_image(self.handle, image.map_or(0, |value| value.as_raw()));
        }
    }

    pub fn image(&self) -> Option<Image> {
        unsafe {
            Image::from_raw(cnativeapi::native_image_view_get_image(self.handle))
        }
    }

}

impl Drop for ImageView {
    fn drop(&mut self) {
        if self.handle != 0 {
            unsafe { cnativeapi::native_image_view_free(self.handle) };
        }
    }
}

/// A `ImageView` owned elsewhere; using it does not release it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ImageViewRef(cnativeapi::native_image_view_t);

impl ImageViewRef {
    pub(crate) fn from_raw(handle: cnativeapi::native_image_view_t) -> Self {
        Self(handle)
    }

    pub fn as_raw(&self) -> cnativeapi::native_image_view_t {
        self.0
    }

    /// Runs `f` against the borrowed handle. The `ImageView` it receives
    /// must not outlive the call.
    pub fn with<R>(&self, f: impl FnOnce(&ImageView) -> R) -> R {
        let borrowed = std::mem::ManuallyDrop::new(ImageView { handle: self.0 });
        f(&borrowed)
    }
}

