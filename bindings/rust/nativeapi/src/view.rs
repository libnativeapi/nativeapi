// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

use crate::color::{Color, RawOfColor};
use crate::event_request::{EventRequest, EventRequestRef};
use crate::geometry::{EdgeInsets, RawOfEdgeInsets, RawOfRectangle, RawOfSize, Rectangle, Size};
use crate::image::Image;
use crate::window::Window;

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

pub type ViewId = u32;

define_enum!(ViewLayout, cnativeapi::native_view_layout_t, Absolute, Absolute => NATIVE_VIEW_LAYOUT_ABSOLUTE = 0, Row => NATIVE_VIEW_LAYOUT_ROW = 1, Column => NATIVE_VIEW_LAYOUT_COLUMN = 2);

define_enum!(ViewAlignment, cnativeapi::native_view_alignment_t, Stretch, Stretch => NATIVE_VIEW_ALIGNMENT_STRETCH = 0, Start => NATIVE_VIEW_ALIGNMENT_START = 1, Center => NATIVE_VIEW_ALIGNMENT_CENTER = 2, End => NATIVE_VIEW_ALIGNMENT_END = 3);

define_enum!(TextAlignment, cnativeapi::native_text_alignment_t, Start, Start => NATIVE_TEXT_ALIGNMENT_START = 0, Center => NATIVE_TEXT_ALIGNMENT_CENTER = 1, End => NATIVE_TEXT_ALIGNMENT_END = 2);

define_enum!(TextVerticalAlignment, cnativeapi::native_text_vertical_alignment_t, Top, Top => NATIVE_TEXT_VERTICAL_ALIGNMENT_TOP = 0, Center => NATIVE_TEXT_VERTICAL_ALIGNMENT_CENTER = 1, Bottom => NATIVE_TEXT_VERTICAL_ALIGNMENT_BOTTOM = 2);

define_enum!(TextTruncationMode, cnativeapi::native_text_truncation_mode_t, Tail, Tail => NATIVE_TEXT_TRUNCATION_MODE_TAIL = 0, Head => NATIVE_TEXT_TRUNCATION_MODE_HEAD = 1, Middle => NATIVE_TEXT_TRUNCATION_MODE_MIDDLE = 2, None => NATIVE_TEXT_TRUNCATION_MODE_NONE = 3);

define_enum!(ViewCursor, cnativeapi::native_view_cursor_t, Inherit, Inherit => NATIVE_VIEW_CURSOR_INHERIT = 0, Default => NATIVE_VIEW_CURSOR_DEFAULT = 1, Pointer => NATIVE_VIEW_CURSOR_POINTER = 2, Text => NATIVE_VIEW_CURSOR_TEXT = 3, Crosshair => NATIVE_VIEW_CURSOR_CROSSHAIR = 4, Grab => NATIVE_VIEW_CURSOR_GRAB = 5, Grabbing => NATIVE_VIEW_CURSOR_GRABBING = 6, ResizeHorizontal => NATIVE_VIEW_CURSOR_RESIZE_HORIZONTAL = 7, ResizeVertical => NATIVE_VIEW_CURSOR_RESIZE_VERTICAL = 8, NotAllowed => NATIVE_VIEW_CURSOR_NOT_ALLOWED = 9);

define_enum!(ViewBackend, cnativeapi::native_view_backend_t, Native, Native => NATIVE_VIEW_BACKEND_NATIVE = 0, WinUi3 => NATIVE_VIEW_BACKEND_WIN_UI3 = 1);

define_enum!(TextInkMetricsSource, cnativeapi::native_text_ink_metrics_source_t, Unavailable, Unavailable => NATIVE_TEXT_INK_METRICS_SOURCE_UNAVAILABLE = 0, NativeGlyphBounds => NATIVE_TEXT_INK_METRICS_SOURCE_NATIVE_GLYPH_BOUNDS = 1, NativeOverhang => NATIVE_TEXT_INK_METRICS_SOURCE_NATIVE_OVERHANG = 2);

define_enum!(ViewFeature, cnativeapi::native_view_feature_t, FixedLineHeight, FixedLineHeight => NATIVE_VIEW_FEATURE_FIXED_LINE_HEIGHT = 0, TextTruncation => NATIVE_VIEW_FEATURE_TEXT_TRUNCATION = 1, FontWeightResolution => NATIVE_VIEW_FEATURE_FONT_WEIGHT_RESOLUTION = 2, RoundedCornerClipping => NATIVE_VIEW_FEATURE_ROUNDED_CORNER_CLIPPING = 3, Antialiasing => NATIVE_VIEW_FEATURE_ANTIALIASING = 4, PartialCapture => NATIVE_VIEW_FEATURE_PARTIAL_CAPTURE = 5, FrameNotification => NATIVE_VIEW_FEATURE_FRAME_NOTIFICATION = 6);

define_enum!(ViewFeatureSupport, cnativeapi::native_view_feature_support_t, Unknown, Unknown => NATIVE_VIEW_FEATURE_SUPPORT_UNKNOWN = 0, Native => NATIVE_VIEW_FEATURE_SUPPORT_NATIVE = 1, Approximate => NATIVE_VIEW_FEATURE_SUPPORT_APPROXIMATE = 2, StoredOnly => NATIVE_VIEW_FEATURE_SUPPORT_STORED_ONLY = 3, Unavailable => NATIVE_VIEW_FEATURE_SUPPORT_UNAVAILABLE = 4);

define_enum!(ControlKind, cnativeapi::native_control_kind_t, Button, Button => NATIVE_CONTROL_KIND_BUTTON = 0, Checkbox => NATIVE_CONTROL_KIND_CHECKBOX = 1, Picker => NATIVE_CONTROL_KIND_PICKER = 2);

define_enum!(ViewPointerEventKind, cnativeapi::native_view_pointer_event_kind_t, Down, Down => NATIVE_VIEW_POINTER_EVENT_KIND_DOWN = 0, Move => NATIVE_VIEW_POINTER_EVENT_KIND_MOVE = 1, Up => NATIVE_VIEW_POINTER_EVENT_KIND_UP = 2, Cancel => NATIVE_VIEW_POINTER_EVENT_KIND_CANCEL = 3, Enter => NATIVE_VIEW_POINTER_EVENT_KIND_ENTER = 4, Leave => NATIVE_VIEW_POINTER_EVENT_KIND_LEAVE = 5, SecondaryDown => NATIVE_VIEW_POINTER_EVENT_KIND_SECONDARY_DOWN = 6);

define_enum!(ViewStateValue, cnativeapi::native_view_state_value_t, Unsupported, Unsupported => NATIVE_VIEW_STATE_VALUE_UNSUPPORTED = 0, NotApplicable => NATIVE_VIEW_STATE_VALUE_NOT_APPLICABLE = 1, Inactive => NATIVE_VIEW_STATE_VALUE_INACTIVE = 2, Active => NATIVE_VIEW_STATE_VALUE_ACTIVE = 3);

define_enum!(TextViewSubmitMode, cnativeapi::native_text_view_submit_mode_t, Newline, Newline => NATIVE_TEXT_VIEW_SUBMIT_MODE_NEWLINE = 0, Return => NATIVE_TEXT_VIEW_SUBMIT_MODE_RETURN = 1, CommandReturn => NATIVE_TEXT_VIEW_SUBMIT_MODE_COMMAND_RETURN = 2);

define_enum!(ViewFrameStage, cnativeapi::native_view_frame_stage_t, None, None => NATIVE_VIEW_FRAME_STAGE_NONE = 0, LayoutCommitted => NATIVE_VIEW_FRAME_STAGE_LAYOUT_COMMITTED = 1, Painted => NATIVE_VIEW_FRAME_STAGE_PAINTED = 2, Presented => NATIVE_VIEW_FRAME_STAGE_PRESENTED = 3, Capturable => NATIVE_VIEW_FRAME_STAGE_CAPTURABLE = 4);

define_enum!(ViewFrameNotificationStatus, cnativeapi::native_view_frame_notification_status_t, None, None => NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_NONE = 0, Completed => NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_COMPLETED = 1, Coalesced => NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_COALESCED = 2, WindowHidden => NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_WINDOW_HIDDEN = 3, WindowMinimized => NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_WINDOW_MINIMIZED = 4, WindowClosed => NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_WINDOW_CLOSED = 5, ViewDetached => NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_VIEW_DETACHED = 6, Unsupported => NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_UNSUPPORTED = 7, Unavailable => NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_UNAVAILABLE = 8);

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
    pub truncation_mode: TextTruncationMode,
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
            truncation_mode: TextTruncationMode::from_raw(raw.truncation_mode),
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
        raw.truncation_mode = self.truncation_mode.to_raw();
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

#[derive(Debug, Clone, PartialEq)]
pub struct TextLayoutOptions {
    pub font_family: Option<String>,
    pub font_size: f64,
    pub font_weight: i32,
    pub italic: bool,
    pub max_width: f64,
    pub line_limit: i32,
    pub line_height: f64,
    pub line_spacing: f64,
    pub tracking: f64,
    pub scale_factor: f64,
    pub text_alignment: TextAlignment,
}

impl TextLayoutOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_text_layout_options_t) -> Self {
        Self {
            font_family: if raw.font_family.is_null() { None } else { Some(CStr::from_ptr(raw.font_family).to_string_lossy().into_owned()) },
            font_size: raw.font_size,
            font_weight: raw.font_weight,
            italic: raw.italic,
            max_width: raw.max_width,
            line_limit: raw.line_limit,
            line_height: raw.line_height,
            line_spacing: raw.line_spacing,
            tracking: raw.tracking,
            scale_factor: raw.scale_factor,
            text_alignment: TextAlignment::from_raw(raw.text_alignment),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfTextLayoutOptions {
        let mut raw = cnativeapi::native_text_layout_options_t::default();
        let font_family_owned = self.font_family.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.font_family = font_family_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.font_size = self.font_size;
        raw.font_weight = self.font_weight;
        raw.italic = self.italic;
        raw.max_width = self.max_width;
        raw.line_limit = self.line_limit;
        raw.line_height = self.line_height;
        raw.line_spacing = self.line_spacing;
        raw.tracking = self.tracking;
        raw.scale_factor = self.scale_factor;
        raw.text_alignment = self.text_alignment.to_raw();
        RawOfTextLayoutOptions { raw, _owned: (font_family_owned, ()) }
    }
}

/// `TextLayoutOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfTextLayoutOptions {
    pub(crate) raw: cnativeapi::native_text_layout_options_t,
    _owned: (Option<CString>, ()),
}

#[derive(Debug, Clone, PartialEq)]
pub struct TextLayoutMetrics {
    pub valid: bool,
    pub backend: ViewBackend,
    pub scale_factor: f64,
    pub size: Size,
    pub line_count: i32,
    pub first_baseline: f64,
    pub last_baseline: f64,
    pub logical_bounds: Rectangle,
    pub ink_bounds: Rectangle,
    pub content_insets: EdgeInsets,
    pub clip_margins: EdgeInsets,
}

impl TextLayoutMetrics {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_text_layout_metrics_t) -> Self {
        Self {
            valid: raw.valid,
            backend: ViewBackend::from_raw(raw.backend),
            scale_factor: raw.scale_factor,
            size: Size::from_raw(&raw.size),
            line_count: raw.line_count,
            first_baseline: raw.first_baseline,
            last_baseline: raw.last_baseline,
            logical_bounds: Rectangle::from_raw(&raw.logical_bounds),
            ink_bounds: Rectangle::from_raw(&raw.ink_bounds),
            content_insets: EdgeInsets::from_raw(&raw.content_insets),
            clip_margins: EdgeInsets::from_raw(&raw.clip_margins),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfTextLayoutMetrics {
        let mut raw = cnativeapi::native_text_layout_metrics_t::default();
        raw.valid = self.valid;
        raw.backend = self.backend.to_raw();
        raw.scale_factor = self.scale_factor;
        let size_nested = self.size.to_raw();
        raw.size = size_nested.raw;
        raw.line_count = self.line_count;
        raw.first_baseline = self.first_baseline;
        raw.last_baseline = self.last_baseline;
        let logical_bounds_nested = self.logical_bounds.to_raw();
        raw.logical_bounds = logical_bounds_nested.raw;
        let ink_bounds_nested = self.ink_bounds.to_raw();
        raw.ink_bounds = ink_bounds_nested.raw;
        let content_insets_nested = self.content_insets.to_raw();
        raw.content_insets = content_insets_nested.raw;
        let clip_margins_nested = self.clip_margins.to_raw();
        raw.clip_margins = clip_margins_nested.raw;
        RawOfTextLayoutMetrics { raw, _owned: (size_nested, logical_bounds_nested, ink_bounds_nested, content_insets_nested, clip_margins_nested) }
    }
}

/// `TextLayoutMetrics` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfTextLayoutMetrics {
    pub(crate) raw: cnativeapi::native_text_layout_metrics_t,
    _owned: (RawOfSize, RawOfRectangle, RawOfRectangle, RawOfEdgeInsets, RawOfEdgeInsets),
}

#[derive(Debug, Clone, PartialEq)]
pub struct TextMetrics {
    pub valid: bool,
    pub backend: ViewBackend,
    pub ink_source: TextInkMetricsSource,
    pub has_ink: bool,
    pub is_truncated: bool,
    pub line_count: i32,
    pub first_baseline: f64,
    pub last_baseline: f64,
    pub layout_bounds: Rectangle,
    pub ink_bounds: Rectangle,
    pub clipped_ink_bounds: Rectangle,
    pub ink_overhang: EdgeInsets,
    pub safety_margin: EdgeInsets,
    pub measured_size: Size,
}

impl TextMetrics {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_text_metrics_t) -> Self {
        Self {
            valid: raw.valid,
            backend: ViewBackend::from_raw(raw.backend),
            ink_source: TextInkMetricsSource::from_raw(raw.ink_source),
            has_ink: raw.has_ink,
            is_truncated: raw.is_truncated,
            line_count: raw.line_count,
            first_baseline: raw.first_baseline,
            last_baseline: raw.last_baseline,
            layout_bounds: Rectangle::from_raw(&raw.layout_bounds),
            ink_bounds: Rectangle::from_raw(&raw.ink_bounds),
            clipped_ink_bounds: Rectangle::from_raw(&raw.clipped_ink_bounds),
            ink_overhang: EdgeInsets::from_raw(&raw.ink_overhang),
            safety_margin: EdgeInsets::from_raw(&raw.safety_margin),
            measured_size: Size::from_raw(&raw.measured_size),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfTextMetrics {
        let mut raw = cnativeapi::native_text_metrics_t::default();
        raw.valid = self.valid;
        raw.backend = self.backend.to_raw();
        raw.ink_source = self.ink_source.to_raw();
        raw.has_ink = self.has_ink;
        raw.is_truncated = self.is_truncated;
        raw.line_count = self.line_count;
        raw.first_baseline = self.first_baseline;
        raw.last_baseline = self.last_baseline;
        let layout_bounds_nested = self.layout_bounds.to_raw();
        raw.layout_bounds = layout_bounds_nested.raw;
        let ink_bounds_nested = self.ink_bounds.to_raw();
        raw.ink_bounds = ink_bounds_nested.raw;
        let clipped_ink_bounds_nested = self.clipped_ink_bounds.to_raw();
        raw.clipped_ink_bounds = clipped_ink_bounds_nested.raw;
        let ink_overhang_nested = self.ink_overhang.to_raw();
        raw.ink_overhang = ink_overhang_nested.raw;
        let safety_margin_nested = self.safety_margin.to_raw();
        raw.safety_margin = safety_margin_nested.raw;
        let measured_size_nested = self.measured_size.to_raw();
        raw.measured_size = measured_size_nested.raw;
        RawOfTextMetrics { raw, _owned: (layout_bounds_nested, ink_bounds_nested, clipped_ink_bounds_nested, ink_overhang_nested, safety_margin_nested, measured_size_nested) }
    }
}

/// `TextMetrics` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfTextMetrics {
    pub(crate) raw: cnativeapi::native_text_metrics_t,
    _owned: (RawOfRectangle, RawOfRectangle, RawOfRectangle, RawOfEdgeInsets, RawOfEdgeInsets, RawOfSize),
}

#[derive(Debug, Clone, PartialEq)]
pub struct ViewTextDiagnostics {
    pub is_text_control: bool,
    pub available: bool,
    pub is_secure: bool,
    pub requested_font_family: Option<String>,
    pub has_actual_font_family: bool,
    pub actual_font_family: Option<String>,
    pub has_font_fallback: bool,
    pub is_font_fallback: bool,
    pub has_actual_font_weight: bool,
    pub actual_font_weight: i32,
    pub has_actual_font_size: bool,
    pub actual_font_size: f64,
    pub has_line_count: bool,
    pub line_count: i32,
    pub has_baselines: bool,
    pub first_baseline: f64,
    pub last_baseline: f64,
    pub has_ink_bounds: bool,
    pub ink_bounds: Rectangle,
    pub has_layout_bounds: bool,
    pub layout_bounds: Rectangle,
    pub has_truncation: bool,
    pub is_truncated: bool,
}

impl ViewTextDiagnostics {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_view_text_diagnostics_t) -> Self {
        Self {
            is_text_control: raw.is_text_control,
            available: raw.available,
            is_secure: raw.is_secure,
            requested_font_family: if raw.requested_font_family.is_null() { None } else { Some(CStr::from_ptr(raw.requested_font_family).to_string_lossy().into_owned()) },
            has_actual_font_family: raw.has_actual_font_family,
            actual_font_family: if raw.actual_font_family.is_null() { None } else { Some(CStr::from_ptr(raw.actual_font_family).to_string_lossy().into_owned()) },
            has_font_fallback: raw.has_font_fallback,
            is_font_fallback: raw.is_font_fallback,
            has_actual_font_weight: raw.has_actual_font_weight,
            actual_font_weight: raw.actual_font_weight,
            has_actual_font_size: raw.has_actual_font_size,
            actual_font_size: raw.actual_font_size,
            has_line_count: raw.has_line_count,
            line_count: raw.line_count,
            has_baselines: raw.has_baselines,
            first_baseline: raw.first_baseline,
            last_baseline: raw.last_baseline,
            has_ink_bounds: raw.has_ink_bounds,
            ink_bounds: Rectangle::from_raw(&raw.ink_bounds),
            has_layout_bounds: raw.has_layout_bounds,
            layout_bounds: Rectangle::from_raw(&raw.layout_bounds),
            has_truncation: raw.has_truncation,
            is_truncated: raw.is_truncated,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfViewTextDiagnostics {
        let mut raw = cnativeapi::native_view_text_diagnostics_t::default();
        raw.is_text_control = self.is_text_control;
        raw.available = self.available;
        raw.is_secure = self.is_secure;
        let requested_font_family_owned = self.requested_font_family.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.requested_font_family = requested_font_family_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.has_actual_font_family = self.has_actual_font_family;
        let actual_font_family_owned = self.actual_font_family.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.actual_font_family = actual_font_family_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.has_font_fallback = self.has_font_fallback;
        raw.is_font_fallback = self.is_font_fallback;
        raw.has_actual_font_weight = self.has_actual_font_weight;
        raw.actual_font_weight = self.actual_font_weight;
        raw.has_actual_font_size = self.has_actual_font_size;
        raw.actual_font_size = self.actual_font_size;
        raw.has_line_count = self.has_line_count;
        raw.line_count = self.line_count;
        raw.has_baselines = self.has_baselines;
        raw.first_baseline = self.first_baseline;
        raw.last_baseline = self.last_baseline;
        raw.has_ink_bounds = self.has_ink_bounds;
        let ink_bounds_nested = self.ink_bounds.to_raw();
        raw.ink_bounds = ink_bounds_nested.raw;
        raw.has_layout_bounds = self.has_layout_bounds;
        let layout_bounds_nested = self.layout_bounds.to_raw();
        raw.layout_bounds = layout_bounds_nested.raw;
        raw.has_truncation = self.has_truncation;
        raw.is_truncated = self.is_truncated;
        RawOfViewTextDiagnostics { raw, _owned: (requested_font_family_owned, actual_font_family_owned, ink_bounds_nested, layout_bounds_nested) }
    }
}

/// `ViewTextDiagnostics` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfViewTextDiagnostics {
    pub(crate) raw: cnativeapi::native_view_text_diagnostics_t,
    _owned: (Option<CString>, Option<CString>, RawOfRectangle, RawOfRectangle),
}

#[derive(Debug, Clone, PartialEq)]
pub struct ViewDiagnostics {
    pub valid: bool,
    pub mounted: bool,
    pub is_visible: bool,
    pub view_id: ViewId,
    pub requested_backend: ViewBackend,
    pub actual_backend: ViewBackend,
    pub backend_fell_back: bool,
    pub backend_name: Option<String>,
    pub has_window_scale_factor: bool,
    pub window_scale_factor: f64,
    pub has_requested_frame: bool,
    pub requested_frame: Rectangle,
    pub has_actual_frame: bool,
    pub actual_frame: Rectangle,
    pub has_bounds_in_root: bool,
    pub bounds_in_root: Rectangle,
    pub has_visible_bounds: bool,
    pub visible_bounds_in_root: Rectangle,
    pub has_screen_bounds: bool,
    pub screen_bounds: Rectangle,
    pub has_visible_screen_bounds: bool,
    pub visible_screen_bounds: Rectangle,
    pub clipped_by_parent: bool,
    pub has_parent_clip_bounds: bool,
    pub parent_clip_bounds_in_root: Rectangle,
    pub inside_scroll_viewport: bool,
    pub scroll_viewport_depth: i32,
    pub clipped_by_scroll_viewport: bool,
    pub has_scroll_viewport_bounds: bool,
    pub scroll_viewport_bounds_in_root: Rectangle,
    pub has_content_overflow: bool,
    pub clipped_by_self_overflow: bool,
    pub overflows_horizontally: bool,
    pub overflows_vertically: bool,
    pub text: ViewTextDiagnostics,
}

impl ViewDiagnostics {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_view_diagnostics_t) -> Self {
        Self {
            valid: raw.valid,
            mounted: raw.mounted,
            is_visible: raw.is_visible,
            view_id: raw.view_id,
            requested_backend: ViewBackend::from_raw(raw.requested_backend),
            actual_backend: ViewBackend::from_raw(raw.actual_backend),
            backend_fell_back: raw.backend_fell_back,
            backend_name: if raw.backend_name.is_null() { None } else { Some(CStr::from_ptr(raw.backend_name).to_string_lossy().into_owned()) },
            has_window_scale_factor: raw.has_window_scale_factor,
            window_scale_factor: raw.window_scale_factor,
            has_requested_frame: raw.has_requested_frame,
            requested_frame: Rectangle::from_raw(&raw.requested_frame),
            has_actual_frame: raw.has_actual_frame,
            actual_frame: Rectangle::from_raw(&raw.actual_frame),
            has_bounds_in_root: raw.has_bounds_in_root,
            bounds_in_root: Rectangle::from_raw(&raw.bounds_in_root),
            has_visible_bounds: raw.has_visible_bounds,
            visible_bounds_in_root: Rectangle::from_raw(&raw.visible_bounds_in_root),
            has_screen_bounds: raw.has_screen_bounds,
            screen_bounds: Rectangle::from_raw(&raw.screen_bounds),
            has_visible_screen_bounds: raw.has_visible_screen_bounds,
            visible_screen_bounds: Rectangle::from_raw(&raw.visible_screen_bounds),
            clipped_by_parent: raw.clipped_by_parent,
            has_parent_clip_bounds: raw.has_parent_clip_bounds,
            parent_clip_bounds_in_root: Rectangle::from_raw(&raw.parent_clip_bounds_in_root),
            inside_scroll_viewport: raw.inside_scroll_viewport,
            scroll_viewport_depth: raw.scroll_viewport_depth,
            clipped_by_scroll_viewport: raw.clipped_by_scroll_viewport,
            has_scroll_viewport_bounds: raw.has_scroll_viewport_bounds,
            scroll_viewport_bounds_in_root: Rectangle::from_raw(&raw.scroll_viewport_bounds_in_root),
            has_content_overflow: raw.has_content_overflow,
            clipped_by_self_overflow: raw.clipped_by_self_overflow,
            overflows_horizontally: raw.overflows_horizontally,
            overflows_vertically: raw.overflows_vertically,
            text: ViewTextDiagnostics::from_raw(&raw.text),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfViewDiagnostics {
        let mut raw = cnativeapi::native_view_diagnostics_t::default();
        raw.valid = self.valid;
        raw.mounted = self.mounted;
        raw.is_visible = self.is_visible;
        raw.view_id = self.view_id;
        raw.requested_backend = self.requested_backend.to_raw();
        raw.actual_backend = self.actual_backend.to_raw();
        raw.backend_fell_back = self.backend_fell_back;
        let backend_name_owned = self.backend_name.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.backend_name = backend_name_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.has_window_scale_factor = self.has_window_scale_factor;
        raw.window_scale_factor = self.window_scale_factor;
        raw.has_requested_frame = self.has_requested_frame;
        let requested_frame_nested = self.requested_frame.to_raw();
        raw.requested_frame = requested_frame_nested.raw;
        raw.has_actual_frame = self.has_actual_frame;
        let actual_frame_nested = self.actual_frame.to_raw();
        raw.actual_frame = actual_frame_nested.raw;
        raw.has_bounds_in_root = self.has_bounds_in_root;
        let bounds_in_root_nested = self.bounds_in_root.to_raw();
        raw.bounds_in_root = bounds_in_root_nested.raw;
        raw.has_visible_bounds = self.has_visible_bounds;
        let visible_bounds_in_root_nested = self.visible_bounds_in_root.to_raw();
        raw.visible_bounds_in_root = visible_bounds_in_root_nested.raw;
        raw.has_screen_bounds = self.has_screen_bounds;
        let screen_bounds_nested = self.screen_bounds.to_raw();
        raw.screen_bounds = screen_bounds_nested.raw;
        raw.has_visible_screen_bounds = self.has_visible_screen_bounds;
        let visible_screen_bounds_nested = self.visible_screen_bounds.to_raw();
        raw.visible_screen_bounds = visible_screen_bounds_nested.raw;
        raw.clipped_by_parent = self.clipped_by_parent;
        raw.has_parent_clip_bounds = self.has_parent_clip_bounds;
        let parent_clip_bounds_in_root_nested = self.parent_clip_bounds_in_root.to_raw();
        raw.parent_clip_bounds_in_root = parent_clip_bounds_in_root_nested.raw;
        raw.inside_scroll_viewport = self.inside_scroll_viewport;
        raw.scroll_viewport_depth = self.scroll_viewport_depth;
        raw.clipped_by_scroll_viewport = self.clipped_by_scroll_viewport;
        raw.has_scroll_viewport_bounds = self.has_scroll_viewport_bounds;
        let scroll_viewport_bounds_in_root_nested = self.scroll_viewport_bounds_in_root.to_raw();
        raw.scroll_viewport_bounds_in_root = scroll_viewport_bounds_in_root_nested.raw;
        raw.has_content_overflow = self.has_content_overflow;
        raw.clipped_by_self_overflow = self.clipped_by_self_overflow;
        raw.overflows_horizontally = self.overflows_horizontally;
        raw.overflows_vertically = self.overflows_vertically;
        let text_nested = self.text.to_raw();
        raw.text = text_nested.raw;
        RawOfViewDiagnostics { raw, _owned: (backend_name_owned, requested_frame_nested, actual_frame_nested, bounds_in_root_nested, visible_bounds_in_root_nested, screen_bounds_nested, visible_screen_bounds_nested, parent_clip_bounds_in_root_nested, scroll_viewport_bounds_in_root_nested, text_nested) }
    }
}

/// `ViewDiagnostics` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfViewDiagnostics {
    pub(crate) raw: cnativeapi::native_view_diagnostics_t,
    _owned: (Option<CString>, RawOfRectangle, RawOfRectangle, RawOfRectangle, RawOfRectangle, RawOfRectangle, RawOfRectangle, RawOfRectangle, RawOfRectangle, RawOfViewTextDiagnostics),
}

#[derive(Debug, Clone, PartialEq)]
pub struct ControlMeasureOptions {
    pub kind: ControlKind,
    pub text: Option<String>,
    pub font_family: Option<String>,
    pub font_size: f64,
    pub font_weight: i32,
    pub italic: bool,
    pub checked: bool,
    pub selected_index: i32,
}

impl ControlMeasureOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_control_measure_options_t) -> Self {
        Self {
            kind: ControlKind::from_raw(raw.kind),
            text: if raw.text.is_null() { None } else { Some(CStr::from_ptr(raw.text).to_string_lossy().into_owned()) },
            font_family: if raw.font_family.is_null() { None } else { Some(CStr::from_ptr(raw.font_family).to_string_lossy().into_owned()) },
            font_size: raw.font_size,
            font_weight: raw.font_weight,
            italic: raw.italic,
            checked: raw.checked,
            selected_index: raw.selected_index,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfControlMeasureOptions {
        let mut raw = cnativeapi::native_control_measure_options_t::default();
        raw.kind = self.kind.to_raw();
        let text_owned = self.text.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.text = text_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        let font_family_owned = self.font_family.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.font_family = font_family_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        raw.font_size = self.font_size;
        raw.font_weight = self.font_weight;
        raw.italic = self.italic;
        raw.checked = self.checked;
        raw.selected_index = self.selected_index;
        RawOfControlMeasureOptions { raw, _owned: (text_owned, font_family_owned) }
    }
}

/// `ControlMeasureOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfControlMeasureOptions {
    pub(crate) raw: cnativeapi::native_control_measure_options_t,
    _owned: (Option<CString>, Option<CString>),
}

#[derive(Debug, Clone, PartialEq)]
pub struct ControlMeasureResult {
    pub valid: bool,
    pub backend: ViewBackend,
    pub natural_size: Size,
    pub has_minimum_size: bool,
    pub minimum_size: Size,
    pub has_content_insets: bool,
    pub content_insets: EdgeInsets,
    pub has_baseline: bool,
    pub baseline_from_top: f64,
    pub scale_factor: f64,
}

impl ControlMeasureResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_control_measure_result_t) -> Self {
        Self {
            valid: raw.valid,
            backend: ViewBackend::from_raw(raw.backend),
            natural_size: Size::from_raw(&raw.natural_size),
            has_minimum_size: raw.has_minimum_size,
            minimum_size: Size::from_raw(&raw.minimum_size),
            has_content_insets: raw.has_content_insets,
            content_insets: EdgeInsets::from_raw(&raw.content_insets),
            has_baseline: raw.has_baseline,
            baseline_from_top: raw.baseline_from_top,
            scale_factor: raw.scale_factor,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfControlMeasureResult {
        let mut raw = cnativeapi::native_control_measure_result_t::default();
        raw.valid = self.valid;
        raw.backend = self.backend.to_raw();
        let natural_size_nested = self.natural_size.to_raw();
        raw.natural_size = natural_size_nested.raw;
        raw.has_minimum_size = self.has_minimum_size;
        let minimum_size_nested = self.minimum_size.to_raw();
        raw.minimum_size = minimum_size_nested.raw;
        raw.has_content_insets = self.has_content_insets;
        let content_insets_nested = self.content_insets.to_raw();
        raw.content_insets = content_insets_nested.raw;
        raw.has_baseline = self.has_baseline;
        raw.baseline_from_top = self.baseline_from_top;
        raw.scale_factor = self.scale_factor;
        RawOfControlMeasureResult { raw, _owned: (natural_size_nested, minimum_size_nested, content_insets_nested) }
    }
}

/// `ControlMeasureResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfControlMeasureResult {
    pub(crate) raw: cnativeapi::native_control_measure_result_t,
    _owned: (RawOfSize, RawOfSize, RawOfEdgeInsets),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ViewInteractionState {
    pub hovered: ViewStateValue,
    pub pressed: ViewStateValue,
    pub disabled: ViewStateValue,
    pub focused: ViewStateValue,
    pub window_focused: ViewStateValue,
    pub checked: ViewStateValue,
    pub selected: ViewStateValue,
}

impl ViewInteractionState {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_view_interaction_state_t) -> Self {
        Self {
            hovered: ViewStateValue::from_raw(raw.hovered),
            pressed: ViewStateValue::from_raw(raw.pressed),
            disabled: ViewStateValue::from_raw(raw.disabled),
            focused: ViewStateValue::from_raw(raw.focused),
            window_focused: ViewStateValue::from_raw(raw.window_focused),
            checked: ViewStateValue::from_raw(raw.checked),
            selected: ViewStateValue::from_raw(raw.selected),
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfViewInteractionState {
        let mut raw = cnativeapi::native_view_interaction_state_t::default();
        raw.hovered = self.hovered.to_raw();
        raw.pressed = self.pressed.to_raw();
        raw.disabled = self.disabled.to_raw();
        raw.focused = self.focused.to_raw();
        raw.window_focused = self.window_focused.to_raw();
        raw.checked = self.checked.to_raw();
        raw.selected = self.selected.to_raw();
        RawOfViewInteractionState { raw, _owned: () }
    }
}

/// `ViewInteractionState` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfViewInteractionState {
    pub(crate) raw: cnativeapi::native_view_interaction_state_t,
    _owned: (),
}

/// One `ViewEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum ViewEvent {
    Focused { view_id: ViewId },
    Blurred { view_id: ViewId },
    InteractionStateChanged { view_id: ViewId, state: ViewInteractionState },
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
    FrameNotification { view_id: ViewId, update_id: u64, presented_update_id: u64, backend: ViewBackend, requested_stage: ViewFrameStage, reached_stage: ViewFrameStage, status: ViewFrameNotificationStatus },
    MouseEntered { view_id: ViewId },
    MouseExited { view_id: ViewId },
}

impl ViewEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_view_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_FOCUSED => Self::Focused { view_id: raw.view_id },
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_BLURRED => Self::Blurred { view_id: raw.view_id },
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_INTERACTION_STATE_CHANGED => Self::InteractionStateChanged { view_id: raw.view_id, state: ViewInteractionState::from_raw(&raw.data.interaction_state_changed.state) },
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
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_FRAME_NOTIFICATION => Self::FrameNotification { view_id: raw.view_id, update_id: raw.data.frame_notification.update_id, presented_update_id: raw.data.frame_notification.presented_update_id, backend: ViewBackend::from_raw(raw.data.frame_notification.backend), requested_stage: ViewFrameStage::from_raw(raw.data.frame_notification.requested_stage), reached_stage: ViewFrameStage::from_raw(raw.data.frame_notification.reached_stage), status: ViewFrameNotificationStatus::from_raw(raw.data.frame_notification.status) },
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_MOUSE_ENTERED => Self::MouseEntered { view_id: raw.view_id },
            cnativeapi::NATIVE_VIEW_EVENT_TYPE_MOUSE_EXITED => Self::MouseExited { view_id: raw.view_id },
            _ => return None,
        })
    }
}

define_handle!(View, ViewRef, cnativeapi::native_view_t, native_view_free, native_object = native_view_get_native_object);

impl View {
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

    pub fn get_backend_feature_support(backend: ViewBackend, feature: ViewFeature) -> ViewFeatureSupport {
        unsafe {
            ViewFeatureSupport::from_raw(cnativeapi::native_view_get_backend_feature_support(backend.to_raw(), feature.to_raw()))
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

    pub fn measure_text_metrics(text: &str, options: &TextMeasureOptions) -> TextMetrics {
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        let options_raw = options.to_raw();
        unsafe {
            let mut raw = cnativeapi::native_view_measure_text_metrics(text_native.as_ptr(), options_raw.raw);
            let result = TextMetrics::from_raw(&raw);
            cnativeapi::native_text_metrics_free(&mut raw);
            result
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

    pub fn measure_text_layout(text: &str, options: &TextLayoutOptions) -> TextLayoutMetrics {
        let text_native = CString::new(text).expect("string argument contains interior nul byte");
        let options_raw = options.to_raw();
        unsafe {
            let mut raw = cnativeapi::native_view_measure_text_layout(text_native.as_ptr(), options_raw.raw);
            let result = TextLayoutMetrics::from_raw(&raw);
            cnativeapi::native_text_layout_metrics_free(&mut raw);
            result
        }
    }

    pub fn measure_text_runs_layout(runs: &[TextRun], options: &TextLayoutOptions) -> TextLayoutMetrics {
        let runs_owned: Vec<_> = runs.iter().map(|value| value.to_raw()).collect();
        let runs_raw: Vec<_> = runs_owned.iter().map(|value| value.raw).collect();
        let options_raw = options.to_raw();
        unsafe {
            let mut raw = cnativeapi::native_view_measure_text_runs_layout(if runs_raw.is_empty() { std::ptr::null() } else { runs_raw.as_ptr() }, runs_raw.len(), options_raw.raw);
            let result = TextLayoutMetrics::from_raw(&raw);
            cnativeapi::native_text_layout_metrics_free(&mut raw);
            result
        }
    }

    pub fn measure_control(options: &ControlMeasureOptions, items: &[String], window: Option<&Window>) -> ControlMeasureResult {
        let options_raw = options.to_raw();
        let items_owned: Vec<CString> = items
            .iter()
            .map(|value| CString::new(value.as_str()).unwrap_or_default())
            .collect();
        let mut items_ptrs: Vec<*mut std::os::raw::c_char> =
            items_owned.iter().map(|value| value.as_ptr() as *mut _).collect();
        let items_native = cnativeapi::native_string_list_t {
            items: items_ptrs.as_mut_ptr(),
            count: items_ptrs.len() as std::os::raw::c_long,
        };
        unsafe {
            let mut raw = cnativeapi::native_view_measure_control(options_raw.raw, items_native, window.map_or(0, |value| value.as_raw()));
            let result = ControlMeasureResult::from_raw(&raw);
            cnativeapi::native_control_measure_result_free(&mut raw);
            result
        }
    }

    pub fn release_control_measure_resources() {
        unsafe {
            cnativeapi::native_view_release_control_measure_resources();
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

    pub fn guaranteed_frame_stage(&self) -> ViewFrameStage {
        unsafe {
            ViewFrameStage::from_raw(cnativeapi::native_view_get_guaranteed_frame_stage(self.handle))
        }
    }

    pub fn request_frame_notification(&self, required_stage: ViewFrameStage) -> u64 {
        unsafe {
            cnativeapi::native_view_request_frame_notification(self.handle, required_stage.to_raw())
        }
    }

    pub fn cancel_frame_notification(&self, update_id: u64) -> bool {
        unsafe {
            cnativeapi::native_view_cancel_frame_notification(self.handle, update_id)
        }
    }

    pub fn cancel_all_frame_notifications(&self) {
        unsafe {
            cnativeapi::native_view_cancel_all_frame_notifications(self.handle);
        }
    }

    pub fn has_pending_frame_notifications(&self) -> bool {
        unsafe {
            cnativeapi::native_view_has_pending_frame_notifications(self.handle)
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

    pub fn get_feature_support(&self, feature: ViewFeature) -> ViewFeatureSupport {
        unsafe {
            ViewFeatureSupport::from_raw(cnativeapi::native_view_get_feature_support(self.handle, feature.to_raw()))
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

    pub fn diagnostics(&self) -> ViewDiagnostics {
        unsafe {
            let mut raw = cnativeapi::native_view_get_diagnostics(self.handle);
            let result = ViewDiagnostics::from_raw(&raw);
            cnativeapi::native_view_diagnostics_free(&mut raw);
            result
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

    pub fn interaction_state(&self) -> ViewInteractionState {
        unsafe {
            let raw = cnativeapi::native_view_get_interaction_state(self.handle);
            ViewInteractionState::from_raw(&raw)
        }
    }

    /// Registers `callback` for every `ViewEvent` this `View` emits.
    pub fn add_listener(&self, callback: impl Fn(&ViewEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_view_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&ViewEvent) + Send + Sync>); if let Some(ev) = ViewEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&ViewEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_view_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&ViewEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_view_remove_listener(self.handle, listener_id) } }

}

define_handle!(Label, LabelRef, cnativeapi::native_label_t, native_label_free, base = View);

impl Label {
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

    pub fn set_text_vertical_alignment(&self, alignment: TextVerticalAlignment) {
        unsafe {
            cnativeapi::native_label_set_text_vertical_alignment(self.handle, alignment.to_raw());
        }
    }

    pub fn text_vertical_alignment(&self) -> TextVerticalAlignment {
        unsafe {
            TextVerticalAlignment::from_raw(cnativeapi::native_label_get_text_vertical_alignment(self.handle))
        }
    }

    pub fn text_layout_metrics(&self) -> TextLayoutMetrics {
        unsafe {
            let mut raw = cnativeapi::native_label_get_text_layout_metrics(self.handle);
            let result = TextLayoutMetrics::from_raw(&raw);
            cnativeapi::native_text_layout_metrics_free(&mut raw);
            result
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

    pub fn set_truncation_mode(&self, mode: TextTruncationMode) {
        unsafe {
            cnativeapi::native_label_set_truncation_mode(self.handle, mode.to_raw());
        }
    }

    pub fn truncation_mode(&self) -> TextTruncationMode {
        unsafe {
            TextTruncationMode::from_raw(cnativeapi::native_label_get_truncation_mode(self.handle))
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

define_handle!(Button, ButtonRef, cnativeapi::native_button_t, native_button_free, base = View);

impl Button {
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

define_handle!(TextField, TextFieldRef, cnativeapi::native_text_field_t, native_text_field_free, base = View);

impl TextField {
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

define_handle!(TextView, TextViewRef, cnativeapi::native_text_view_t, native_text_view_free, base = View);

impl TextView {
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

define_handle!(ImageView, ImageViewRef, cnativeapi::native_image_view_t, native_image_view_free, base = View);

impl ImageView {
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

