# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from view.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt
from . import color as _color
from . import event_request as _event_request
from . import geometry as _geometry
from . import image as _image
from . import window as _window

ViewId = int


class ViewLayout(enum.IntEnum):
    ABSOLUTE = 0
    ROW = 1
    COLUMN = 2


class ViewAlignment(enum.IntEnum):
    STRETCH = 0
    START = 1
    CENTER = 2
    END = 3


class TextAlignment(enum.IntEnum):
    START = 0
    CENTER = 1
    END = 2


class TextVerticalAlignment(enum.IntEnum):
    TOP = 0
    CENTER = 1
    BOTTOM = 2


class TextTruncationMode(enum.IntEnum):
    TAIL = 0
    HEAD = 1
    MIDDLE = 2
    NONE = 3


class ViewCursor(enum.IntEnum):
    INHERIT = 0
    DEFAULT = 1
    POINTER = 2
    TEXT = 3
    CROSSHAIR = 4
    GRAB = 5
    GRABBING = 6
    RESIZE_HORIZONTAL = 7
    RESIZE_VERTICAL = 8
    NOT_ALLOWED = 9


class ViewBackend(enum.IntEnum):
    NATIVE = 0
    WIN_UI3 = 1


class TextInkMetricsSource(enum.IntEnum):
    UNAVAILABLE = 0
    NATIVE_GLYPH_BOUNDS = 1
    NATIVE_OVERHANG = 2


class ViewFeature(enum.IntEnum):
    FIXED_LINE_HEIGHT = 0
    TEXT_TRUNCATION = 1
    FONT_WEIGHT_RESOLUTION = 2
    ROUNDED_CORNER_CLIPPING = 3
    ANTIALIASING = 4
    PARTIAL_CAPTURE = 5
    FRAME_NOTIFICATION = 6


class ViewFeatureSupport(enum.IntEnum):
    UNKNOWN = 0
    NATIVE = 1
    APPROXIMATE = 2
    STORED_ONLY = 3
    UNAVAILABLE = 4


class ControlKind(enum.IntEnum):
    BUTTON = 0
    CHECKBOX = 1
    PICKER = 2


class ViewPointerEventKind(enum.IntEnum):
    DOWN = 0
    MOVE = 1
    UP = 2
    CANCEL = 3
    ENTER = 4
    LEAVE = 5
    SECONDARY_DOWN = 6


class ViewStateValue(enum.IntEnum):
    UNSUPPORTED = 0
    NOT_APPLICABLE = 1
    INACTIVE = 2
    ACTIVE = 3


class TextViewSubmitMode(enum.IntEnum):
    NEWLINE = 0
    RETURN = 1
    COMMAND_RETURN = 2


class ViewFrameStage(enum.IntEnum):
    NONE = 0
    LAYOUT_COMMITTED = 1
    PAINTED = 2
    PRESENTED = 3
    CAPTURABLE = 4


class ViewFrameNotificationStatus(enum.IntEnum):
    NONE = 0
    COMPLETED = 1
    COALESCED = 2
    WINDOW_HIDDEN = 3
    WINDOW_MINIMIZED = 4
    WINDOW_CLOSED = 5
    VIEW_DETACHED = 6
    UNSUPPORTED = 7
    UNAVAILABLE = 8


@dataclass
class TextRange:
    start: int = 0
    length: int = 0

    @classmethod
    def _from_c(cls, raw: _C.native_text_range_t) -> TextRange:
        return cls(raw.start, raw.length)

    def _to_c(self) -> _C.native_text_range_t:
        raw = _C.native_text_range_t()
        raw.start = self.start
        raw.length = self.length
        return raw


@dataclass
class TextMeasureOptions:
    font_family: str = ""
    font_size: float = 0.0
    font_weight: int = 0
    italic: bool = False
    max_width: float = 0.0
    line_limit: int = 0
    line_spacing: float = 0.0
    tracking: float = 0.0
    truncation_mode: TextTruncationMode = (
        field(default_factory=lambda: TextTruncationMode.TAIL)
    )

    @classmethod
    def _from_c(cls, raw: _C.native_text_measure_options_t) -> TextMeasureOptions:
        return cls(
            _rt.decode(raw.font_family),
            raw.font_size,
            raw.font_weight,
            bool(raw.italic),
            raw.max_width,
            raw.line_limit,
            raw.line_spacing,
            raw.tracking,
            _rt.to_enum(TextTruncationMode, raw.truncation_mode),
        )

    def _to_c(self) -> _C.native_text_measure_options_t:
        raw = _C.native_text_measure_options_t()
        raw.font_family = _rt.encode(self.font_family)
        raw.font_size = self.font_size
        raw.font_weight = self.font_weight
        raw.italic = self.italic
        raw.max_width = self.max_width
        raw.line_limit = self.line_limit
        raw.line_spacing = self.line_spacing
        raw.tracking = self.tracking
        raw.truncation_mode = int(self.truncation_mode)
        return raw


@dataclass
class FontMetricsOptions:
    font_family: str = ""
    font_size: float = 0.0
    font_weight: int = 0
    italic: bool = False

    @classmethod
    def _from_c(cls, raw: _C.native_font_metrics_options_t) -> FontMetricsOptions:
        return cls(_rt.decode(raw.font_family), raw.font_size, raw.font_weight, bool(raw.italic))

    def _to_c(self) -> _C.native_font_metrics_options_t:
        raw = _C.native_font_metrics_options_t()
        raw.font_family = _rt.encode(self.font_family)
        raw.font_size = self.font_size
        raw.font_weight = self.font_weight
        raw.italic = self.italic
        return raw


@dataclass
class FontMetrics:
    valid: bool = False
    is_fallback: bool = False
    resolved_family: str = ""
    font_size: float = 0.0
    ascent: float = 0.0
    descent: float = 0.0
    leading: float = 0.0
    line_height: float = 0.0
    cap_height: float = 0.0
    x_height: float = 0.0

    @classmethod
    def _from_c(cls, raw: _C.native_font_metrics_t) -> FontMetrics:
        return cls(
            bool(raw.valid),
            bool(raw.is_fallback),
            _rt.decode(raw.resolved_family),
            raw.font_size,
            raw.ascent,
            raw.descent,
            raw.leading,
            raw.line_height,
            raw.cap_height,
            raw.x_height,
        )

    def _to_c(self) -> _C.native_font_metrics_t:
        raw = _C.native_font_metrics_t()
        raw.valid = self.valid
        raw.is_fallback = self.is_fallback
        raw.resolved_family = _rt.encode(self.resolved_family)
        raw.font_size = self.font_size
        raw.ascent = self.ascent
        raw.descent = self.descent
        raw.leading = self.leading
        raw.line_height = self.line_height
        raw.cap_height = self.cap_height
        raw.x_height = self.x_height
        return raw


@dataclass
class ViewFrameUpdate:
    view_id: ViewId = 0
    frame: _geometry.Rectangle = field(default_factory=lambda: _geometry.Rectangle())

    @classmethod
    def _from_c(cls, raw: _C.native_view_frame_update_t) -> ViewFrameUpdate:
        return cls(raw.view_id, _geometry.Rectangle._from_c(raw.frame))

    def _to_c(self) -> _C.native_view_frame_update_t:
        raw = _C.native_view_frame_update_t()
        kept: list[object] = []
        raw.view_id = self.view_id
        _frame_buf = self.frame._to_c()
        kept.append(_frame_buf)
        raw.frame = _frame_buf
        raw._keep = kept
        return raw


@dataclass
class TextRun:
    text: str = ""
    font_family: str = ""
    font_size: float = 0.0
    font_weight: int = 0
    italic: bool = False
    underline: bool = False
    strikethrough: bool = False
    has_foreground: bool = False
    foreground: _color.Color = field(default_factory=lambda: _color.Color())
    tracking: float = 0.0
    link_index: int = 0

    @classmethod
    def _from_c(cls, raw: _C.native_text_run_t) -> TextRun:
        return cls(
            _rt.decode(raw.text),
            _rt.decode(raw.font_family),
            raw.font_size,
            raw.font_weight,
            bool(raw.italic),
            bool(raw.underline),
            bool(raw.strikethrough),
            bool(raw.has_foreground),
            _color.Color._from_c(raw.foreground),
            raw.tracking,
            raw.link_index,
        )

    def _to_c(self) -> _C.native_text_run_t:
        raw = _C.native_text_run_t()
        kept: list[object] = []
        raw.text = _rt.encode(self.text)
        raw.font_family = _rt.encode(self.font_family)
        raw.font_size = self.font_size
        raw.font_weight = self.font_weight
        raw.italic = self.italic
        raw.underline = self.underline
        raw.strikethrough = self.strikethrough
        raw.has_foreground = self.has_foreground
        _foreground_buf = self.foreground._to_c()
        kept.append(_foreground_buf)
        raw.foreground = _foreground_buf
        raw.tracking = self.tracking
        raw.link_index = self.link_index
        raw._keep = kept
        return raw


@dataclass
class TextLayoutOptions:
    font_family: str = ""
    font_size: float = 0.0
    font_weight: int = 0
    italic: bool = False
    max_width: float = 0.0
    line_limit: int = 0
    line_height: float = 0.0
    line_spacing: float = 0.0
    tracking: float = 0.0
    scale_factor: float = 0.0
    text_alignment: TextAlignment = field(default_factory=lambda: TextAlignment.START)

    @classmethod
    def _from_c(cls, raw: _C.native_text_layout_options_t) -> TextLayoutOptions:
        return cls(
            _rt.decode(raw.font_family),
            raw.font_size,
            raw.font_weight,
            bool(raw.italic),
            raw.max_width,
            raw.line_limit,
            raw.line_height,
            raw.line_spacing,
            raw.tracking,
            raw.scale_factor,
            _rt.to_enum(TextAlignment, raw.text_alignment),
        )

    def _to_c(self) -> _C.native_text_layout_options_t:
        raw = _C.native_text_layout_options_t()
        raw.font_family = _rt.encode(self.font_family)
        raw.font_size = self.font_size
        raw.font_weight = self.font_weight
        raw.italic = self.italic
        raw.max_width = self.max_width
        raw.line_limit = self.line_limit
        raw.line_height = self.line_height
        raw.line_spacing = self.line_spacing
        raw.tracking = self.tracking
        raw.scale_factor = self.scale_factor
        raw.text_alignment = int(self.text_alignment)
        return raw


@dataclass
class TextLayoutMetrics:
    valid: bool = False
    backend: ViewBackend = field(default_factory=lambda: ViewBackend.NATIVE)
    scale_factor: float = 0.0
    size: _geometry.Size = field(default_factory=lambda: _geometry.Size())
    line_count: int = 0
    first_baseline: float = 0.0
    last_baseline: float = 0.0
    logical_bounds: _geometry.Rectangle = (
        field(default_factory=lambda: _geometry.Rectangle())
    )
    ink_bounds: _geometry.Rectangle = (
        field(default_factory=lambda: _geometry.Rectangle())
    )
    content_insets: _geometry.EdgeInsets = (
        field(default_factory=lambda: _geometry.EdgeInsets())
    )
    clip_margins: _geometry.EdgeInsets = (
        field(default_factory=lambda: _geometry.EdgeInsets())
    )

    @classmethod
    def _from_c(cls, raw: _C.native_text_layout_metrics_t) -> TextLayoutMetrics:
        return cls(
            bool(raw.valid),
            _rt.to_enum(ViewBackend, raw.backend),
            raw.scale_factor,
            _geometry.Size._from_c(raw.size),
            raw.line_count,
            raw.first_baseline,
            raw.last_baseline,
            _geometry.Rectangle._from_c(raw.logical_bounds),
            _geometry.Rectangle._from_c(raw.ink_bounds),
            _geometry.EdgeInsets._from_c(raw.content_insets),
            _geometry.EdgeInsets._from_c(raw.clip_margins),
        )

    def _to_c(self) -> _C.native_text_layout_metrics_t:
        raw = _C.native_text_layout_metrics_t()
        kept: list[object] = []
        raw.valid = self.valid
        raw.backend = int(self.backend)
        raw.scale_factor = self.scale_factor
        _size_buf = self.size._to_c()
        kept.append(_size_buf)
        raw.size = _size_buf
        raw.line_count = self.line_count
        raw.first_baseline = self.first_baseline
        raw.last_baseline = self.last_baseline
        _logical_bounds_buf = self.logical_bounds._to_c()
        kept.append(_logical_bounds_buf)
        raw.logical_bounds = _logical_bounds_buf
        _ink_bounds_buf = self.ink_bounds._to_c()
        kept.append(_ink_bounds_buf)
        raw.ink_bounds = _ink_bounds_buf
        _content_insets_buf = self.content_insets._to_c()
        kept.append(_content_insets_buf)
        raw.content_insets = _content_insets_buf
        _clip_margins_buf = self.clip_margins._to_c()
        kept.append(_clip_margins_buf)
        raw.clip_margins = _clip_margins_buf
        raw._keep = kept
        return raw


@dataclass
class TextMetrics:
    valid: bool = False
    backend: ViewBackend = field(default_factory=lambda: ViewBackend.NATIVE)
    ink_source: TextInkMetricsSource = (
        field(default_factory=lambda: TextInkMetricsSource.UNAVAILABLE)
    )
    has_ink: bool = False
    is_truncated: bool = False
    line_count: int = 0
    first_baseline: float = 0.0
    last_baseline: float = 0.0
    layout_bounds: _geometry.Rectangle = (
        field(default_factory=lambda: _geometry.Rectangle())
    )
    ink_bounds: _geometry.Rectangle = (
        field(default_factory=lambda: _geometry.Rectangle())
    )
    clipped_ink_bounds: _geometry.Rectangle = (
        field(default_factory=lambda: _geometry.Rectangle())
    )
    ink_overhang: _geometry.EdgeInsets = (
        field(default_factory=lambda: _geometry.EdgeInsets())
    )
    safety_margin: _geometry.EdgeInsets = (
        field(default_factory=lambda: _geometry.EdgeInsets())
    )
    measured_size: _geometry.Size = field(default_factory=lambda: _geometry.Size())

    @classmethod
    def _from_c(cls, raw: _C.native_text_metrics_t) -> TextMetrics:
        return cls(
            bool(raw.valid),
            _rt.to_enum(ViewBackend, raw.backend),
            _rt.to_enum(TextInkMetricsSource, raw.ink_source),
            bool(raw.has_ink),
            bool(raw.is_truncated),
            raw.line_count,
            raw.first_baseline,
            raw.last_baseline,
            _geometry.Rectangle._from_c(raw.layout_bounds),
            _geometry.Rectangle._from_c(raw.ink_bounds),
            _geometry.Rectangle._from_c(raw.clipped_ink_bounds),
            _geometry.EdgeInsets._from_c(raw.ink_overhang),
            _geometry.EdgeInsets._from_c(raw.safety_margin),
            _geometry.Size._from_c(raw.measured_size),
        )

    def _to_c(self) -> _C.native_text_metrics_t:
        raw = _C.native_text_metrics_t()
        kept: list[object] = []
        raw.valid = self.valid
        raw.backend = int(self.backend)
        raw.ink_source = int(self.ink_source)
        raw.has_ink = self.has_ink
        raw.is_truncated = self.is_truncated
        raw.line_count = self.line_count
        raw.first_baseline = self.first_baseline
        raw.last_baseline = self.last_baseline
        _layout_bounds_buf = self.layout_bounds._to_c()
        kept.append(_layout_bounds_buf)
        raw.layout_bounds = _layout_bounds_buf
        _ink_bounds_buf = self.ink_bounds._to_c()
        kept.append(_ink_bounds_buf)
        raw.ink_bounds = _ink_bounds_buf
        _clipped_ink_bounds_buf = self.clipped_ink_bounds._to_c()
        kept.append(_clipped_ink_bounds_buf)
        raw.clipped_ink_bounds = _clipped_ink_bounds_buf
        _ink_overhang_buf = self.ink_overhang._to_c()
        kept.append(_ink_overhang_buf)
        raw.ink_overhang = _ink_overhang_buf
        _safety_margin_buf = self.safety_margin._to_c()
        kept.append(_safety_margin_buf)
        raw.safety_margin = _safety_margin_buf
        _measured_size_buf = self.measured_size._to_c()
        kept.append(_measured_size_buf)
        raw.measured_size = _measured_size_buf
        raw._keep = kept
        return raw


@dataclass
class ViewTextDiagnostics:
    is_text_control: bool = False
    available: bool = False
    is_secure: bool = False
    requested_font_family: str = ""
    has_actual_font_family: bool = False
    actual_font_family: str = ""
    has_font_fallback: bool = False
    is_font_fallback: bool = False
    has_actual_font_weight: bool = False
    actual_font_weight: int = 0
    has_actual_font_size: bool = False
    actual_font_size: float = 0.0
    has_line_count: bool = False
    line_count: int = 0
    has_baselines: bool = False
    first_baseline: float = 0.0
    last_baseline: float = 0.0
    has_ink_bounds: bool = False
    ink_bounds: _geometry.Rectangle = (
        field(default_factory=lambda: _geometry.Rectangle())
    )
    has_layout_bounds: bool = False
    layout_bounds: _geometry.Rectangle = (
        field(default_factory=lambda: _geometry.Rectangle())
    )
    has_truncation: bool = False
    is_truncated: bool = False

    @classmethod
    def _from_c(cls, raw: _C.native_view_text_diagnostics_t) -> ViewTextDiagnostics:
        return cls(
            bool(raw.is_text_control),
            bool(raw.available),
            bool(raw.is_secure),
            _rt.decode(raw.requested_font_family),
            bool(raw.has_actual_font_family),
            _rt.decode(raw.actual_font_family),
            bool(raw.has_font_fallback),
            bool(raw.is_font_fallback),
            bool(raw.has_actual_font_weight),
            raw.actual_font_weight,
            bool(raw.has_actual_font_size),
            raw.actual_font_size,
            bool(raw.has_line_count),
            raw.line_count,
            bool(raw.has_baselines),
            raw.first_baseline,
            raw.last_baseline,
            bool(raw.has_ink_bounds),
            _geometry.Rectangle._from_c(raw.ink_bounds),
            bool(raw.has_layout_bounds),
            _geometry.Rectangle._from_c(raw.layout_bounds),
            bool(raw.has_truncation),
            bool(raw.is_truncated),
        )

    def _to_c(self) -> _C.native_view_text_diagnostics_t:
        raw = _C.native_view_text_diagnostics_t()
        kept: list[object] = []
        raw.is_text_control = self.is_text_control
        raw.available = self.available
        raw.is_secure = self.is_secure
        raw.requested_font_family = _rt.encode(self.requested_font_family)
        raw.has_actual_font_family = self.has_actual_font_family
        raw.actual_font_family = _rt.encode(self.actual_font_family)
        raw.has_font_fallback = self.has_font_fallback
        raw.is_font_fallback = self.is_font_fallback
        raw.has_actual_font_weight = self.has_actual_font_weight
        raw.actual_font_weight = self.actual_font_weight
        raw.has_actual_font_size = self.has_actual_font_size
        raw.actual_font_size = self.actual_font_size
        raw.has_line_count = self.has_line_count
        raw.line_count = self.line_count
        raw.has_baselines = self.has_baselines
        raw.first_baseline = self.first_baseline
        raw.last_baseline = self.last_baseline
        raw.has_ink_bounds = self.has_ink_bounds
        _ink_bounds_buf = self.ink_bounds._to_c()
        kept.append(_ink_bounds_buf)
        raw.ink_bounds = _ink_bounds_buf
        raw.has_layout_bounds = self.has_layout_bounds
        _layout_bounds_buf = self.layout_bounds._to_c()
        kept.append(_layout_bounds_buf)
        raw.layout_bounds = _layout_bounds_buf
        raw.has_truncation = self.has_truncation
        raw.is_truncated = self.is_truncated
        raw._keep = kept
        return raw


@dataclass
class ViewDiagnostics:
    valid: bool = False
    mounted: bool = False
    is_visible: bool = False
    view_id: ViewId = 0
    requested_backend: ViewBackend = field(default_factory=lambda: ViewBackend.NATIVE)
    actual_backend: ViewBackend = field(default_factory=lambda: ViewBackend.NATIVE)
    backend_fell_back: bool = False
    backend_name: str = ""
    has_window_scale_factor: bool = False
    window_scale_factor: float = 0.0
    has_requested_frame: bool = False
    requested_frame: _geometry.Rectangle = (
        field(default_factory=lambda: _geometry.Rectangle())
    )
    has_actual_frame: bool = False
    actual_frame: _geometry.Rectangle = (
        field(default_factory=lambda: _geometry.Rectangle())
    )
    has_bounds_in_root: bool = False
    bounds_in_root: _geometry.Rectangle = (
        field(default_factory=lambda: _geometry.Rectangle())
    )
    has_visible_bounds: bool = False
    visible_bounds_in_root: _geometry.Rectangle = (
        field(default_factory=lambda: _geometry.Rectangle())
    )
    has_screen_bounds: bool = False
    screen_bounds: _geometry.Rectangle = (
        field(default_factory=lambda: _geometry.Rectangle())
    )
    has_visible_screen_bounds: bool = False
    visible_screen_bounds: _geometry.Rectangle = (
        field(default_factory=lambda: _geometry.Rectangle())
    )
    clipped_by_parent: bool = False
    has_parent_clip_bounds: bool = False
    parent_clip_bounds_in_root: _geometry.Rectangle = (
        field(default_factory=lambda: _geometry.Rectangle())
    )
    inside_scroll_viewport: bool = False
    scroll_viewport_depth: int = 0
    clipped_by_scroll_viewport: bool = False
    has_scroll_viewport_bounds: bool = False
    scroll_viewport_bounds_in_root: _geometry.Rectangle = (
        field(default_factory=lambda: _geometry.Rectangle())
    )
    has_content_overflow: bool = False
    clipped_by_self_overflow: bool = False
    overflows_horizontally: bool = False
    overflows_vertically: bool = False
    text: ViewTextDiagnostics = field(default_factory=lambda: ViewTextDiagnostics())

    @classmethod
    def _from_c(cls, raw: _C.native_view_diagnostics_t) -> ViewDiagnostics:
        return cls(
            bool(raw.valid),
            bool(raw.mounted),
            bool(raw.is_visible),
            raw.view_id,
            _rt.to_enum(ViewBackend, raw.requested_backend),
            _rt.to_enum(ViewBackend, raw.actual_backend),
            bool(raw.backend_fell_back),
            _rt.decode(raw.backend_name),
            bool(raw.has_window_scale_factor),
            raw.window_scale_factor,
            bool(raw.has_requested_frame),
            _geometry.Rectangle._from_c(raw.requested_frame),
            bool(raw.has_actual_frame),
            _geometry.Rectangle._from_c(raw.actual_frame),
            bool(raw.has_bounds_in_root),
            _geometry.Rectangle._from_c(raw.bounds_in_root),
            bool(raw.has_visible_bounds),
            _geometry.Rectangle._from_c(raw.visible_bounds_in_root),
            bool(raw.has_screen_bounds),
            _geometry.Rectangle._from_c(raw.screen_bounds),
            bool(raw.has_visible_screen_bounds),
            _geometry.Rectangle._from_c(raw.visible_screen_bounds),
            bool(raw.clipped_by_parent),
            bool(raw.has_parent_clip_bounds),
            _geometry.Rectangle._from_c(raw.parent_clip_bounds_in_root),
            bool(raw.inside_scroll_viewport),
            raw.scroll_viewport_depth,
            bool(raw.clipped_by_scroll_viewport),
            bool(raw.has_scroll_viewport_bounds),
            _geometry.Rectangle._from_c(raw.scroll_viewport_bounds_in_root),
            bool(raw.has_content_overflow),
            bool(raw.clipped_by_self_overflow),
            bool(raw.overflows_horizontally),
            bool(raw.overflows_vertically),
            ViewTextDiagnostics._from_c(raw.text),
        )

    def _to_c(self) -> _C.native_view_diagnostics_t:
        raw = _C.native_view_diagnostics_t()
        kept: list[object] = []
        raw.valid = self.valid
        raw.mounted = self.mounted
        raw.is_visible = self.is_visible
        raw.view_id = self.view_id
        raw.requested_backend = int(self.requested_backend)
        raw.actual_backend = int(self.actual_backend)
        raw.backend_fell_back = self.backend_fell_back
        raw.backend_name = _rt.encode(self.backend_name)
        raw.has_window_scale_factor = self.has_window_scale_factor
        raw.window_scale_factor = self.window_scale_factor
        raw.has_requested_frame = self.has_requested_frame
        _requested_frame_buf = self.requested_frame._to_c()
        kept.append(_requested_frame_buf)
        raw.requested_frame = _requested_frame_buf
        raw.has_actual_frame = self.has_actual_frame
        _actual_frame_buf = self.actual_frame._to_c()
        kept.append(_actual_frame_buf)
        raw.actual_frame = _actual_frame_buf
        raw.has_bounds_in_root = self.has_bounds_in_root
        _bounds_in_root_buf = self.bounds_in_root._to_c()
        kept.append(_bounds_in_root_buf)
        raw.bounds_in_root = _bounds_in_root_buf
        raw.has_visible_bounds = self.has_visible_bounds
        _visible_bounds_in_root_buf = self.visible_bounds_in_root._to_c()
        kept.append(_visible_bounds_in_root_buf)
        raw.visible_bounds_in_root = _visible_bounds_in_root_buf
        raw.has_screen_bounds = self.has_screen_bounds
        _screen_bounds_buf = self.screen_bounds._to_c()
        kept.append(_screen_bounds_buf)
        raw.screen_bounds = _screen_bounds_buf
        raw.has_visible_screen_bounds = self.has_visible_screen_bounds
        _visible_screen_bounds_buf = self.visible_screen_bounds._to_c()
        kept.append(_visible_screen_bounds_buf)
        raw.visible_screen_bounds = _visible_screen_bounds_buf
        raw.clipped_by_parent = self.clipped_by_parent
        raw.has_parent_clip_bounds = self.has_parent_clip_bounds
        _parent_clip_bounds_in_root_buf = self.parent_clip_bounds_in_root._to_c()
        kept.append(_parent_clip_bounds_in_root_buf)
        raw.parent_clip_bounds_in_root = _parent_clip_bounds_in_root_buf
        raw.inside_scroll_viewport = self.inside_scroll_viewport
        raw.scroll_viewport_depth = self.scroll_viewport_depth
        raw.clipped_by_scroll_viewport = self.clipped_by_scroll_viewport
        raw.has_scroll_viewport_bounds = self.has_scroll_viewport_bounds
        _scroll_viewport_bounds_in_root_buf = self.scroll_viewport_bounds_in_root._to_c()
        kept.append(_scroll_viewport_bounds_in_root_buf)
        raw.scroll_viewport_bounds_in_root = _scroll_viewport_bounds_in_root_buf
        raw.has_content_overflow = self.has_content_overflow
        raw.clipped_by_self_overflow = self.clipped_by_self_overflow
        raw.overflows_horizontally = self.overflows_horizontally
        raw.overflows_vertically = self.overflows_vertically
        _text_buf = self.text._to_c()
        kept.append(_text_buf)
        raw.text = _text_buf
        raw._keep = kept
        return raw


@dataclass
class ControlMeasureOptions:
    kind: ControlKind = field(default_factory=lambda: ControlKind.BUTTON)
    text: str = ""
    font_family: str = ""
    font_size: float = 0.0
    font_weight: int = 0
    italic: bool = False
    checked: bool = False
    selected_index: int = 0

    @classmethod
    def _from_c(cls, raw: _C.native_control_measure_options_t) -> ControlMeasureOptions:
        return cls(
            _rt.to_enum(ControlKind, raw.kind),
            _rt.decode(raw.text),
            _rt.decode(raw.font_family),
            raw.font_size,
            raw.font_weight,
            bool(raw.italic),
            bool(raw.checked),
            raw.selected_index,
        )

    def _to_c(self) -> _C.native_control_measure_options_t:
        raw = _C.native_control_measure_options_t()
        raw.kind = int(self.kind)
        raw.text = _rt.encode(self.text)
        raw.font_family = _rt.encode(self.font_family)
        raw.font_size = self.font_size
        raw.font_weight = self.font_weight
        raw.italic = self.italic
        raw.checked = self.checked
        raw.selected_index = self.selected_index
        return raw


@dataclass
class ControlMeasureResult:
    valid: bool = False
    backend: ViewBackend = field(default_factory=lambda: ViewBackend.NATIVE)
    natural_size: _geometry.Size = field(default_factory=lambda: _geometry.Size())
    has_minimum_size: bool = False
    minimum_size: _geometry.Size = field(default_factory=lambda: _geometry.Size())
    has_content_insets: bool = False
    content_insets: _geometry.EdgeInsets = (
        field(default_factory=lambda: _geometry.EdgeInsets())
    )
    has_baseline: bool = False
    baseline_from_top: float = 0.0
    scale_factor: float = 0.0

    @classmethod
    def _from_c(cls, raw: _C.native_control_measure_result_t) -> ControlMeasureResult:
        return cls(
            bool(raw.valid),
            _rt.to_enum(ViewBackend, raw.backend),
            _geometry.Size._from_c(raw.natural_size),
            bool(raw.has_minimum_size),
            _geometry.Size._from_c(raw.minimum_size),
            bool(raw.has_content_insets),
            _geometry.EdgeInsets._from_c(raw.content_insets),
            bool(raw.has_baseline),
            raw.baseline_from_top,
            raw.scale_factor,
        )

    def _to_c(self) -> _C.native_control_measure_result_t:
        raw = _C.native_control_measure_result_t()
        kept: list[object] = []
        raw.valid = self.valid
        raw.backend = int(self.backend)
        _natural_size_buf = self.natural_size._to_c()
        kept.append(_natural_size_buf)
        raw.natural_size = _natural_size_buf
        raw.has_minimum_size = self.has_minimum_size
        _minimum_size_buf = self.minimum_size._to_c()
        kept.append(_minimum_size_buf)
        raw.minimum_size = _minimum_size_buf
        raw.has_content_insets = self.has_content_insets
        _content_insets_buf = self.content_insets._to_c()
        kept.append(_content_insets_buf)
        raw.content_insets = _content_insets_buf
        raw.has_baseline = self.has_baseline
        raw.baseline_from_top = self.baseline_from_top
        raw.scale_factor = self.scale_factor
        raw._keep = kept
        return raw


@dataclass
class ViewInteractionState:
    hovered: ViewStateValue = field(default_factory=lambda: ViewStateValue.UNSUPPORTED)
    pressed: ViewStateValue = field(default_factory=lambda: ViewStateValue.UNSUPPORTED)
    disabled: ViewStateValue = field(default_factory=lambda: ViewStateValue.UNSUPPORTED)
    focused: ViewStateValue = field(default_factory=lambda: ViewStateValue.UNSUPPORTED)
    window_focused: ViewStateValue = (
        field(default_factory=lambda: ViewStateValue.UNSUPPORTED)
    )
    checked: ViewStateValue = field(default_factory=lambda: ViewStateValue.UNSUPPORTED)
    selected: ViewStateValue = field(default_factory=lambda: ViewStateValue.UNSUPPORTED)

    @classmethod
    def _from_c(cls, raw: _C.native_view_interaction_state_t) -> ViewInteractionState:
        return cls(
            _rt.to_enum(ViewStateValue, raw.hovered),
            _rt.to_enum(ViewStateValue, raw.pressed),
            _rt.to_enum(ViewStateValue, raw.disabled),
            _rt.to_enum(ViewStateValue, raw.focused),
            _rt.to_enum(ViewStateValue, raw.window_focused),
            _rt.to_enum(ViewStateValue, raw.checked),
            _rt.to_enum(ViewStateValue, raw.selected),
        )

    def _to_c(self) -> _C.native_view_interaction_state_t:
        raw = _C.native_view_interaction_state_t()
        raw.hovered = int(self.hovered)
        raw.pressed = int(self.pressed)
        raw.disabled = int(self.disabled)
        raw.focused = int(self.focused)
        raw.window_focused = int(self.window_focused)
        raw.checked = int(self.checked)
        raw.selected = int(self.selected)
        return raw


@dataclass(frozen=True)
class ViewEvent:
    """Base of every ViewEvent; listeners receive one of its subclasses."""

    view_id: ViewId

    @staticmethod
    def _from_c(raw: _C.native_view_event_t) -> ViewEvent | None:
        if raw.type == 0:
            return ViewFocusedEvent(raw.view_id)
        if raw.type == 1:
            return ViewBlurredEvent(raw.view_id)
        if raw.type == 2:
            return ViewInteractionStateChangedEvent(
                raw.view_id,
                ViewInteractionState._from_c(raw.data.interaction_state_changed.state),
            )
        if raw.type == 3:
            return ButtonClickedEvent(raw.view_id)
        if raw.type == 4:
            return TextFieldChangedEvent(raw.view_id, _rt.decode(raw.data.text_field_changed.text))
        if raw.type == 5:
            return TextFieldSubmittedEvent(raw.view_id)
        if raw.type == 6:
            return ViewUpdatingEvent(raw.view_id)
        if raw.type == 7:
            return ViewResizedEvent(raw.view_id, _geometry.Size._from_c(raw.data.resized.new_size))
        if raw.type == 8:
            return ViewPointerEvent(
                raw.view_id,
                _rt.to_enum(ViewPointerEventKind, raw.data.pointer.kind),
                raw.data.pointer.root_x,
                raw.data.pointer.root_y,
                raw.data.pointer.modifiers,
                raw.data.pointer.click_count,
            )
        if raw.type == 9:
            return ViewScrollEvent(
                raw.view_id,
                raw.data.scroll.root_x,
                raw.data.scroll.root_y,
                raw.data.scroll.delta_x,
                raw.data.scroll.delta_y,
                raw.data.scroll.modifiers,
            )
        if raw.type == 10:
            return ViewKeyEvent(
                raw.view_id,
                raw.data.key.key_code,
                bool(raw.data.key.key_down),
                raw.data.key.modifiers,
                _rt.decode(raw.data.key.characters),
                _event_request.EventRequest._borrowed(raw.data.key.request),
            )
        if raw.type == 11:
            return TextViewChangedEvent(raw.view_id, _rt.decode(raw.data.text_view_changed.text))
        if raw.type == 12:
            return TextViewSubmittedEvent(raw.view_id)
        if raw.type == 13:
            return TextViewContentHeightChangedEvent(
                raw.view_id,
                raw.data.text_view_content_height_changed.content_height,
            )
        if raw.type == 14:
            data = raw.data.text_view_paste_requested
            return TextViewPasteRequestedEvent(raw.view_id, _event_request.EventRequest._borrowed(data.request))
        if raw.type == 15:
            data = raw.data.frame_notification
            return ViewFrameNotificationEvent(
                raw.view_id,
                data.update_id,
                data.presented_update_id,
                _rt.to_enum(ViewBackend, data.backend),
                _rt.to_enum(ViewFrameStage, data.requested_stage),
                _rt.to_enum(ViewFrameStage, data.reached_stage),
                _rt.to_enum(ViewFrameNotificationStatus, data.status),
            )
        if raw.type == 16:
            return ViewMouseEnteredEvent(raw.view_id)
        if raw.type == 17:
            return ViewMouseExitedEvent(raw.view_id)
        return None


@dataclass(frozen=True)
class ViewFocusedEvent(ViewEvent):
    pass


@dataclass(frozen=True)
class ViewBlurredEvent(ViewEvent):
    pass


@dataclass(frozen=True)
class ViewInteractionStateChangedEvent(ViewEvent):
    state: ViewInteractionState


@dataclass(frozen=True)
class ButtonClickedEvent(ViewEvent):
    pass


@dataclass(frozen=True)
class TextFieldChangedEvent(ViewEvent):
    text: str


@dataclass(frozen=True)
class TextFieldSubmittedEvent(ViewEvent):
    pass


@dataclass(frozen=True)
class ViewUpdatingEvent(ViewEvent):
    pass


@dataclass(frozen=True)
class ViewResizedEvent(ViewEvent):
    new_size: _geometry.Size


@dataclass(frozen=True)
class ViewPointerEvent(ViewEvent):
    kind: ViewPointerEventKind
    root_x: float
    root_y: float
    modifiers: int
    click_count: int


@dataclass(frozen=True)
class ViewScrollEvent(ViewEvent):
    root_x: float
    root_y: float
    delta_x: float
    delta_y: float
    modifiers: int


@dataclass(frozen=True)
class ViewKeyEvent(ViewEvent):
    key_code: int
    key_down: bool
    modifiers: int
    characters: str
    request: _event_request.EventRequest | None


@dataclass(frozen=True)
class TextViewChangedEvent(ViewEvent):
    text: str


@dataclass(frozen=True)
class TextViewSubmittedEvent(ViewEvent):
    pass


@dataclass(frozen=True)
class TextViewContentHeightChangedEvent(ViewEvent):
    content_height: float


@dataclass(frozen=True)
class TextViewPasteRequestedEvent(ViewEvent):
    request: _event_request.EventRequest | None


@dataclass(frozen=True)
class ViewFrameNotificationEvent(ViewEvent):
    update_id: int
    presented_update_id: int
    backend: ViewBackend
    requested_stage: ViewFrameStage
    reached_stage: ViewFrameStage
    status: ViewFrameNotificationStatus


@dataclass(frozen=True)
class ViewMouseEnteredEvent(ViewEvent):
    pass


@dataclass(frozen=True)
class ViewMouseExitedEvent(ViewEvent):
    pass


class View(_rt.NativeObject):
    """Owned reference to a native View.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_view_free)

    def __init__(self) -> None:
        handle = _C.native_view_create()
        if not handle:
            raise _rt.NativeApiError("failed to create a View")
        self._adopt(handle)

    @classmethod
    def with_native_view(cls, native_view: int | None) -> View:
        handle = _C.native_view_create_with_native_view(native_view)
        if not handle:
            raise _rt.NativeApiError("failed to create a View")
        return cls._owned(handle)

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_view_is_supported()
        return raw

    @staticmethod
    def is_backend_supported(backend: ViewBackend) -> bool:
        raw = _C.native_view_is_backend_supported(int(backend))
        return raw

    @staticmethod
    def set_default_backend(backend: ViewBackend) -> bool:
        raw = _C.native_view_set_default_backend(int(backend))
        return raw

    @staticmethod
    def get_default_backend() -> ViewBackend:
        raw = _C.native_view_get_default_backend()
        return _rt.to_enum(ViewBackend, raw)

    @staticmethod
    def get_backend_feature_support(
        backend: ViewBackend,
        feature: ViewFeature,
    ) -> ViewFeatureSupport:
        raw = _C.native_view_get_backend_feature_support(int(backend), int(feature))
        return _rt.to_enum(ViewFeatureSupport, raw)

    @staticmethod
    def begin_updates() -> None:
        _C.native_view_begin_updates()

    @staticmethod
    def end_updates(redraw: bool) -> None:
        _C.native_view_end_updates(redraw)

    @staticmethod
    def is_updating() -> bool:
        raw = _C.native_view_is_updating()
        return raw

    @staticmethod
    def set_frames(updates: list[ViewFrameUpdate]) -> None:
        native_updates = (
            (_C.native_view_frame_update_t * len(updates))(
                *(item._to_c() for item in updates)
            )
            if updates
            else None
        )
        _C.native_view_set_frames(native_updates, len(updates))

    @staticmethod
    def measure_text(text: str, options: TextMeasureOptions) -> _geometry.Size:
        raw = _C.native_view_measure_text(_rt.encode(text), options._to_c())
        return _geometry.Size._from_c(raw)

    @staticmethod
    def measure_text_metrics(text: str, options: TextMeasureOptions) -> TextMetrics:
        raw = _C.native_view_measure_text_metrics(_rt.encode(text), options._to_c())
        value = TextMetrics._from_c(raw)
        _C.native_text_metrics_free(_rt.byref(raw))
        return value

    @staticmethod
    def measure_font_metrics(options: FontMetricsOptions) -> FontMetrics:
        raw = _C.native_view_measure_font_metrics(options._to_c())
        value = FontMetrics._from_c(raw)
        _C.native_font_metrics_free(_rt.byref(raw))
        return value

    @staticmethod
    def measure_text_layout(text: str, options: TextLayoutOptions) -> TextLayoutMetrics:
        raw = _C.native_view_measure_text_layout(_rt.encode(text), options._to_c())
        value = TextLayoutMetrics._from_c(raw)
        _C.native_text_layout_metrics_free(_rt.byref(raw))
        return value

    @staticmethod
    def measure_text_runs_layout(
        runs: list[TextRun],
        options: TextLayoutOptions,
    ) -> TextLayoutMetrics:
        native_runs = (
            (_C.native_text_run_t * len(runs))(
                *(item._to_c() for item in runs)
            )
            if runs
            else None
        )
        raw = _C.native_view_measure_text_runs_layout(native_runs, len(runs), options._to_c())
        value = TextLayoutMetrics._from_c(raw)
        _C.native_text_layout_metrics_free(_rt.byref(raw))
        return value

    @staticmethod
    def measure_control(
        options: ControlMeasureOptions,
        items: list[str],
        window: _window.Window | None,
    ) -> ControlMeasureResult:
        raw = _C.native_view_measure_control(options._to_c(), _rt.str_list(items), _rt.handle_of(window))
        value = ControlMeasureResult._from_c(raw)
        _C.native_control_measure_result_free(_rt.byref(raw))
        return value

    @staticmethod
    def release_control_measure_resources() -> None:
        _C.native_view_release_control_measure_resources()

    def request_update(self) -> bool:
        raw = _C.native_view_request_update(self._handle)
        return raw

    def cancel_update(self) -> None:
        _C.native_view_cancel_update(self._handle)

    @property
    def is_update_pending(self) -> bool:
        raw = _C.native_view_is_update_pending(self._handle)
        return raw

    @property
    def guaranteed_frame_stage(self) -> ViewFrameStage:
        raw = _C.native_view_get_guaranteed_frame_stage(self._handle)
        return _rt.to_enum(ViewFrameStage, raw)

    def request_frame_notification(self, required_stage: ViewFrameStage) -> int:
        raw = _C.native_view_request_frame_notification(self._handle, int(required_stage))
        return raw

    def cancel_frame_notification(self, update_id: int) -> bool:
        raw = _C.native_view_cancel_frame_notification(self._handle, update_id)
        return raw

    def cancel_all_frame_notifications(self) -> None:
        _C.native_view_cancel_all_frame_notifications(self._handle)

    @property
    def has_pending_frame_notifications(self) -> bool:
        raw = _C.native_view_has_pending_frame_notifications(self._handle)
        return raw

    @property
    def id(self) -> ViewId:
        raw = _C.native_view_get_id(self._handle)
        return raw

    @property
    def backend(self) -> ViewBackend:
        raw = _C.native_view_get_backend(self._handle)
        return _rt.to_enum(ViewBackend, raw)

    def get_feature_support(self, feature: ViewFeature) -> ViewFeatureSupport:
        raw = _C.native_view_get_feature_support(self._handle, int(feature))
        return _rt.to_enum(ViewFeatureSupport, raw)

    def add_subview(self, subview: View | None) -> None:
        _C.native_view_add_subview(self._handle, _rt.handle_of(subview))

    def insert_subview(self, index: int, subview: View | None) -> None:
        _C.native_view_insert_subview(self._handle, index, _rt.handle_of(subview))

    def remove_subview(self, subview: View | None) -> bool:
        raw = _C.native_view_remove_subview(self._handle, _rt.handle_of(subview))
        return raw

    def remove_subview_at(self, index: int) -> bool:
        raw = _C.native_view_remove_subview_at(self._handle, index)
        return raw

    def clear_subviews(self) -> None:
        _C.native_view_clear_subviews(self._handle)

    @property
    def subview_count(self) -> int:
        raw = _C.native_view_get_subview_count(self._handle)
        return raw

    def get_subview_at(self, index: int) -> View | None:
        raw = _C.native_view_get_subview_at(self._handle, index)
        return View._owned(raw)

    @property
    def subviews(self) -> list[View]:
        raw = _C.native_view_get_subviews(self._handle)
        return _rt.take_handles(raw, raw.views, View, _C.native_view_list_release)

    @property
    def parent(self) -> View | None:
        raw = _C.native_view_get_parent(self._handle)
        return View._owned(raw)

    @property
    def window(self) -> _window.Window | None:
        raw = _C.native_view_get_window(self._handle)
        return _window.Window._owned(raw)

    def set_frame(self, frame: _geometry.Rectangle) -> None:
        _C.native_view_set_frame(self._handle, frame._to_c())

    @property
    def frame(self) -> _geometry.Rectangle:
        raw = _C.native_view_get_frame(self._handle)
        return _geometry.Rectangle._from_c(raw)

    @property
    def bounds_in_root(self) -> _geometry.Rectangle:
        raw = _C.native_view_get_bounds_in_root(self._handle)
        return _geometry.Rectangle._from_c(raw)

    @property
    def diagnostics(self) -> ViewDiagnostics:
        raw = _C.native_view_get_diagnostics(self._handle)
        value = ViewDiagnostics._from_c(raw)
        _C.native_view_diagnostics_free(_rt.byref(raw))
        return value

    def set_preferred_size(self, size: _geometry.Size) -> None:
        _C.native_view_set_preferred_size(self._handle, size._to_c())

    @property
    def preferred_size(self) -> _geometry.Size:
        raw = _C.native_view_get_preferred_size(self._handle)
        return _geometry.Size._from_c(raw)

    @property
    def intrinsic_size(self) -> _geometry.Size:
        raw = _C.native_view_get_intrinsic_size(self._handle)
        return _geometry.Size._from_c(raw)

    def set_flex(self, flex: float) -> None:
        _C.native_view_set_flex(self._handle, flex)

    @property
    def flex(self) -> float:
        raw = _C.native_view_get_flex(self._handle)
        return raw

    def set_alignment(self, alignment: ViewAlignment) -> None:
        _C.native_view_set_alignment(self._handle, int(alignment))

    @property
    def alignment(self) -> ViewAlignment:
        raw = _C.native_view_get_alignment(self._handle)
        return _rt.to_enum(ViewAlignment, raw)

    def set_layout(self, layout: ViewLayout) -> None:
        _C.native_view_set_layout(self._handle, int(layout))

    @property
    def layout(self) -> ViewLayout:
        raw = _C.native_view_get_layout(self._handle)
        return _rt.to_enum(ViewLayout, raw)

    def set_spacing(self, spacing: float) -> None:
        _C.native_view_set_spacing(self._handle, spacing)

    @property
    def spacing(self) -> float:
        raw = _C.native_view_get_spacing(self._handle)
        return raw

    def set_padding(self, padding: _geometry.EdgeInsets) -> None:
        _C.native_view_set_padding(self._handle, padding._to_c())

    @property
    def padding(self) -> _geometry.EdgeInsets:
        raw = _C.native_view_get_padding(self._handle)
        return _geometry.EdgeInsets._from_c(raw)

    def set_visible(self, is_visible: bool) -> None:
        _C.native_view_set_visible(self._handle, is_visible)

    @property
    def is_visible(self) -> bool:
        raw = _C.native_view_is_visible(self._handle)
        return raw

    def set_enabled(self, is_enabled: bool) -> None:
        _C.native_view_set_enabled(self._handle, is_enabled)

    @property
    def is_enabled(self) -> bool:
        raw = _C.native_view_is_enabled(self._handle)
        return raw

    def set_background_color(self, color: _color.Color) -> None:
        _C.native_view_set_background_color(self._handle, color._to_c())

    @property
    def background_color(self) -> _color.Color:
        raw = _C.native_view_get_background_color(self._handle)
        return _color.Color._from_c(raw)

    def set_border(self, color: _color.Color, width: float) -> None:
        _C.native_view_set_border(self._handle, color._to_c(), width)

    @property
    def border_color(self) -> _color.Color:
        raw = _C.native_view_get_border_color(self._handle)
        return _color.Color._from_c(raw)

    @property
    def border_width(self) -> float:
        raw = _C.native_view_get_border_width(self._handle)
        return raw

    def set_corner_radius(self, radius: float) -> None:
        _C.native_view_set_corner_radius(self._handle, radius)

    @property
    def corner_radius(self) -> float:
        raw = _C.native_view_get_corner_radius(self._handle)
        return raw

    def set_opacity(self, opacity: float) -> None:
        _C.native_view_set_opacity(self._handle, opacity)

    @property
    def opacity(self) -> float:
        raw = _C.native_view_get_opacity(self._handle)
        return raw

    def set_clip_to_bounds(self, is_clip_to_bounds: bool) -> None:
        _C.native_view_set_clip_to_bounds(self._handle, is_clip_to_bounds)

    @property
    def is_clip_to_bounds(self) -> bool:
        raw = _C.native_view_is_clip_to_bounds(self._handle)
        return raw

    def set_hit_test_visible(self, is_hit_test_visible: bool) -> None:
        _C.native_view_set_hit_test_visible(self._handle, is_hit_test_visible)

    @property
    def is_hit_test_visible(self) -> bool:
        raw = _C.native_view_is_hit_test_visible(self._handle)
        return raw

    def set_inactive_hover_enabled(self, is_inactive_hover_enabled: bool) -> None:
        _C.native_view_set_inactive_hover_enabled(self._handle, is_inactive_hover_enabled)

    @property
    def is_inactive_hover_enabled(self) -> bool:
        raw = _C.native_view_is_inactive_hover_enabled(self._handle)
        return raw

    def set_shadow(
        self,
        color: _color.Color,
        radius: float,
        offset_x: float,
        offset_y: float,
    ) -> None:
        _C.native_view_set_shadow(self._handle, color._to_c(), radius, offset_x, offset_y)

    def clear_shadow(self) -> None:
        _C.native_view_clear_shadow(self._handle)

    @property
    def has_shadow(self) -> bool:
        raw = _C.native_view_has_shadow(self._handle)
        return raw

    def set_transform(
        self,
        scale_x: float,
        scale_y: float,
        rotation_degrees: float,
    ) -> None:
        _C.native_view_set_transform(self._handle, scale_x, scale_y, rotation_degrees)

    def reset_transform(self) -> None:
        _C.native_view_reset_transform(self._handle)

    def set_tooltip(self, tooltip: str | None) -> None:
        _C.native_view_set_tooltip(self._handle, _rt.encode_optional(tooltip))

    @property
    def tooltip(self) -> str | None:
        raw = _C.native_view_get_tooltip(self._handle)
        return _rt.take_optional_str(raw)

    def set_cursor(self, cursor: ViewCursor) -> None:
        _C.native_view_set_cursor(self._handle, int(cursor))

    @property
    def cursor(self) -> ViewCursor:
        raw = _C.native_view_get_cursor(self._handle)
        return _rt.to_enum(ViewCursor, raw)

    def set_accessibility_label(self, label: str | None) -> None:
        _C.native_view_set_accessibility_label(self._handle, _rt.encode_optional(label))

    @property
    def accessibility_label(self) -> str | None:
        raw = _C.native_view_get_accessibility_label(self._handle)
        return _rt.take_optional_str(raw)

    def focus(self) -> None:
        _C.native_view_focus(self._handle)

    def blur(self) -> None:
        _C.native_view_blur(self._handle)

    @property
    def is_focused(self) -> bool:
        raw = _C.native_view_is_focused(self._handle)
        return raw

    @property
    def interaction_state(self) -> ViewInteractionState:
        raw = _C.native_view_get_interaction_state(self._handle)
        return ViewInteractionState._from_c(raw)

    @property
    def native_object(self) -> int | None:
        """The platform object behind this handle (NSWindow*, HWND, ...)."""
        return _C.native_view_get_native_object(self._handle)

    @frame.setter
    def frame(self, value: _geometry.Rectangle) -> None:
        self.set_frame(value)

    @preferred_size.setter
    def preferred_size(self, value: _geometry.Size) -> None:
        self.set_preferred_size(value)

    @flex.setter
    def flex(self, value: float) -> None:
        self.set_flex(value)

    @alignment.setter
    def alignment(self, value: ViewAlignment) -> None:
        self.set_alignment(value)

    @layout.setter
    def layout(self, value: ViewLayout) -> None:
        self.set_layout(value)

    @spacing.setter
    def spacing(self, value: float) -> None:
        self.set_spacing(value)

    @padding.setter
    def padding(self, value: _geometry.EdgeInsets) -> None:
        self.set_padding(value)

    @background_color.setter
    def background_color(self, value: _color.Color) -> None:
        self.set_background_color(value)

    @corner_radius.setter
    def corner_radius(self, value: float) -> None:
        self.set_corner_radius(value)

    @opacity.setter
    def opacity(self, value: float) -> None:
        self.set_opacity(value)

    @tooltip.setter
    def tooltip(self, value: str | None) -> None:
        self.set_tooltip(value)

    @cursor.setter
    def cursor(self, value: ViewCursor) -> None:
        self.set_cursor(value)

    @accessibility_label.setter
    def accessibility_label(self, value: str | None) -> None:
        self.set_accessibility_label(value)

    def add_listener(self, callback: Callable[[ViewEvent], None]) -> int:
        """Calls `callback` with every ViewEvent this View emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = ViewEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(_C.native_view_add_listener, _C.native_view_event_callback_t, trampoline, self._handle)

    def remove_listener(self, listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_view_remove_listener, listener_id, self._handle)


class Label(View):
    """Owned reference to a native Label.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()

    def __init__(self, text: str) -> None:
        handle = _C.native_label_create(_rt.encode(text))
        if not handle:
            raise _rt.NativeApiError("failed to create a Label")
        self._adopt(handle)

    def set_text(self, text: str) -> None:
        _C.native_label_set_text(self._handle, _rt.encode(text))

    @property
    def text(self) -> str:
        raw = _C.native_label_get_text(self._handle)
        return _rt.take_str(raw)

    def set_text_color(self, color: _color.Color) -> None:
        _C.native_label_set_text_color(self._handle, color._to_c())

    @property
    def text_color(self) -> _color.Color:
        raw = _C.native_label_get_text_color(self._handle)
        return _color.Color._from_c(raw)

    def set_font_size(self, size: float) -> None:
        _C.native_label_set_font_size(self._handle, size)

    @property
    def font_size(self) -> float:
        raw = _C.native_label_get_font_size(self._handle)
        return raw

    def set_font_family(self, family: str | None) -> None:
        _C.native_label_set_font_family(self._handle, _rt.encode_optional(family))

    @property
    def font_family(self) -> str | None:
        raw = _C.native_label_get_font_family(self._handle)
        return _rt.take_optional_str(raw)

    def set_font_weight(self, weight: int) -> None:
        _C.native_label_set_font_weight(self._handle, weight)

    @property
    def font_weight(self) -> int:
        raw = _C.native_label_get_font_weight(self._handle)
        return raw

    def set_text_alignment(self, alignment: TextAlignment) -> None:
        _C.native_label_set_text_alignment(self._handle, int(alignment))

    @property
    def text_alignment(self) -> TextAlignment:
        raw = _C.native_label_get_text_alignment(self._handle)
        return _rt.to_enum(TextAlignment, raw)

    def set_text_vertical_alignment(self, alignment: TextVerticalAlignment) -> None:
        _C.native_label_set_text_vertical_alignment(self._handle, int(alignment))

    @property
    def text_vertical_alignment(self) -> TextVerticalAlignment:
        raw = _C.native_label_get_text_vertical_alignment(self._handle)
        return _rt.to_enum(TextVerticalAlignment, raw)

    @property
    def text_layout_metrics(self) -> TextLayoutMetrics:
        raw = _C.native_label_get_text_layout_metrics(self._handle)
        value = TextLayoutMetrics._from_c(raw)
        _C.native_text_layout_metrics_free(_rt.byref(raw))
        return value

    def set_line_limit(self, limit: int) -> None:
        _C.native_label_set_line_limit(self._handle, limit)

    @property
    def line_limit(self) -> int:
        raw = _C.native_label_get_line_limit(self._handle)
        return raw

    def set_truncation_mode(self, mode: TextTruncationMode) -> None:
        _C.native_label_set_truncation_mode(self._handle, int(mode))

    @property
    def truncation_mode(self) -> TextTruncationMode:
        raw = _C.native_label_get_truncation_mode(self._handle)
        return _rt.to_enum(TextTruncationMode, raw)

    def set_line_height(self, height: float) -> None:
        _C.native_label_set_line_height(self._handle, height)

    @property
    def line_height(self) -> float:
        raw = _C.native_label_get_line_height(self._handle)
        return raw

    def set_line_spacing(self, spacing: float) -> None:
        _C.native_label_set_line_spacing(self._handle, spacing)

    @property
    def line_spacing(self) -> float:
        raw = _C.native_label_get_line_spacing(self._handle)
        return raw

    def set_tracking(self, tracking: float) -> None:
        _C.native_label_set_tracking(self._handle, tracking)

    @property
    def tracking(self) -> float:
        raw = _C.native_label_get_tracking(self._handle)
        return raw

    def set_text_runs(self, runs: list[TextRun]) -> None:
        native_runs = (
            (_C.native_text_run_t * len(runs))(
                *(item._to_c() for item in runs)
            )
            if runs
            else None
        )
        _C.native_label_set_text_runs(self._handle, native_runs, len(runs))

    def clear_text_runs(self) -> None:
        _C.native_label_clear_text_runs(self._handle)

    @text.setter
    def text(self, value: str) -> None:
        self.set_text(value)

    @text_color.setter
    def text_color(self, value: _color.Color) -> None:
        self.set_text_color(value)

    @font_size.setter
    def font_size(self, value: float) -> None:
        self.set_font_size(value)

    @font_family.setter
    def font_family(self, value: str | None) -> None:
        self.set_font_family(value)

    @font_weight.setter
    def font_weight(self, value: int) -> None:
        self.set_font_weight(value)

    @text_alignment.setter
    def text_alignment(self, value: TextAlignment) -> None:
        self.set_text_alignment(value)

    @text_vertical_alignment.setter
    def text_vertical_alignment(self, value: TextVerticalAlignment) -> None:
        self.set_text_vertical_alignment(value)

    @line_limit.setter
    def line_limit(self, value: int) -> None:
        self.set_line_limit(value)

    @truncation_mode.setter
    def truncation_mode(self, value: TextTruncationMode) -> None:
        self.set_truncation_mode(value)

    @line_height.setter
    def line_height(self, value: float) -> None:
        self.set_line_height(value)

    @line_spacing.setter
    def line_spacing(self, value: float) -> None:
        self.set_line_spacing(value)

    @tracking.setter
    def tracking(self, value: float) -> None:
        self.set_tracking(value)


class Button(View):
    """Owned reference to a native Button.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()

    def __init__(self, text: str) -> None:
        handle = _C.native_button_create(_rt.encode(text))
        if not handle:
            raise _rt.NativeApiError("failed to create a Button")
        self._adopt(handle)

    def set_text(self, text: str) -> None:
        _C.native_button_set_text(self._handle, _rt.encode(text))

    @property
    def text(self) -> str:
        raw = _C.native_button_get_text(self._handle)
        return _rt.take_str(raw)

    def set_font_size(self, size: float) -> None:
        _C.native_button_set_font_size(self._handle, size)

    @property
    def font_size(self) -> float:
        raw = _C.native_button_get_font_size(self._handle)
        return raw

    def set_font_family(self, family: str | None) -> None:
        _C.native_button_set_font_family(self._handle, _rt.encode_optional(family))

    @property
    def font_family(self) -> str | None:
        raw = _C.native_button_get_font_family(self._handle)
        return _rt.take_optional_str(raw)

    def set_font_weight(self, weight: int) -> None:
        _C.native_button_set_font_weight(self._handle, weight)

    @property
    def font_weight(self) -> int:
        raw = _C.native_button_get_font_weight(self._handle)
        return raw

    @text.setter
    def text(self, value: str) -> None:
        self.set_text(value)

    @font_size.setter
    def font_size(self, value: float) -> None:
        self.set_font_size(value)

    @font_family.setter
    def font_family(self, value: str | None) -> None:
        self.set_font_family(value)

    @font_weight.setter
    def font_weight(self, value: int) -> None:
        self.set_font_weight(value)


class TextField(View):
    """Owned reference to a native TextField.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()

    def __init__(self, text: str) -> None:
        handle = _C.native_text_field_create(_rt.encode(text))
        if not handle:
            raise _rt.NativeApiError("failed to create a TextField")
        self._adopt(handle)

    def set_text(self, text: str) -> None:
        _C.native_text_field_set_text(self._handle, _rt.encode(text))

    @property
    def text(self) -> str:
        raw = _C.native_text_field_get_text(self._handle)
        return _rt.take_str(raw)

    def set_text_color(self, color: _color.Color) -> None:
        _C.native_text_field_set_text_color(self._handle, color._to_c())

    @property
    def text_color(self) -> _color.Color:
        raw = _C.native_text_field_get_text_color(self._handle)
        return _color.Color._from_c(raw)

    def set_font_size(self, size: float) -> None:
        _C.native_text_field_set_font_size(self._handle, size)

    @property
    def font_size(self) -> float:
        raw = _C.native_text_field_get_font_size(self._handle)
        return raw

    def set_font_family(self, family: str | None) -> None:
        _C.native_text_field_set_font_family(self._handle, _rt.encode_optional(family))

    @property
    def font_family(self) -> str | None:
        raw = _C.native_text_field_get_font_family(self._handle)
        return _rt.take_optional_str(raw)

    def set_font_weight(self, weight: int) -> None:
        _C.native_text_field_set_font_weight(self._handle, weight)

    @property
    def font_weight(self) -> int:
        raw = _C.native_text_field_get_font_weight(self._handle)
        return raw

    def set_text_alignment(self, alignment: TextAlignment) -> None:
        _C.native_text_field_set_text_alignment(self._handle, int(alignment))

    @property
    def text_alignment(self) -> TextAlignment:
        raw = _C.native_text_field_get_text_alignment(self._handle)
        return _rt.to_enum(TextAlignment, raw)

    def set_placeholder(self, placeholder: str | None) -> None:
        _C.native_text_field_set_placeholder(self._handle, _rt.encode_optional(placeholder))

    @property
    def placeholder(self) -> str | None:
        raw = _C.native_text_field_get_placeholder(self._handle)
        return _rt.take_optional_str(raw)

    def set_editable(self, is_editable: bool) -> None:
        _C.native_text_field_set_editable(self._handle, is_editable)

    @property
    def is_editable(self) -> bool:
        raw = _C.native_text_field_is_editable(self._handle)
        return raw

    def set_secure(self, is_secure: bool) -> None:
        _C.native_text_field_set_secure(self._handle, is_secure)

    @property
    def is_secure(self) -> bool:
        raw = _C.native_text_field_is_secure(self._handle)
        return raw

    def set_multiline(self, is_multiline: bool) -> None:
        _C.native_text_field_set_multiline(self._handle, is_multiline)

    @property
    def is_multiline(self) -> bool:
        raw = _C.native_text_field_is_multiline(self._handle)
        return raw

    def set_bordered(self, is_bordered: bool) -> None:
        _C.native_text_field_set_bordered(self._handle, is_bordered)

    @property
    def is_bordered(self) -> bool:
        raw = _C.native_text_field_is_bordered(self._handle)
        return raw

    def set_selection(self, range: TextRange) -> None:
        _C.native_text_field_set_selection(self._handle, range._to_c())

    @property
    def selection(self) -> TextRange:
        raw = _C.native_text_field_get_selection(self._handle)
        return TextRange._from_c(raw)

    @property
    def is_composing(self) -> bool:
        raw = _C.native_text_field_is_composing(self._handle)
        return raw

    @text.setter
    def text(self, value: str) -> None:
        self.set_text(value)

    @text_color.setter
    def text_color(self, value: _color.Color) -> None:
        self.set_text_color(value)

    @font_size.setter
    def font_size(self, value: float) -> None:
        self.set_font_size(value)

    @font_family.setter
    def font_family(self, value: str | None) -> None:
        self.set_font_family(value)

    @font_weight.setter
    def font_weight(self, value: int) -> None:
        self.set_font_weight(value)

    @text_alignment.setter
    def text_alignment(self, value: TextAlignment) -> None:
        self.set_text_alignment(value)

    @placeholder.setter
    def placeholder(self, value: str | None) -> None:
        self.set_placeholder(value)

    @selection.setter
    def selection(self, value: TextRange) -> None:
        self.set_selection(value)


class TextView(View):
    """Owned reference to a native TextView.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()

    def __init__(self, text: str) -> None:
        handle = _C.native_text_view_create(_rt.encode(text))
        if not handle:
            raise _rt.NativeApiError("failed to create a TextView")
        self._adopt(handle)

    def set_text(self, text: str) -> None:
        _C.native_text_view_set_text(self._handle, _rt.encode(text))

    @property
    def text(self) -> str:
        raw = _C.native_text_view_get_text(self._handle)
        return _rt.take_str(raw)

    def set_editable(self, is_editable: bool) -> None:
        _C.native_text_view_set_editable(self._handle, is_editable)

    @property
    def is_editable(self) -> bool:
        raw = _C.native_text_view_is_editable(self._handle)
        return raw

    def set_selectable(self, is_selectable: bool) -> None:
        _C.native_text_view_set_selectable(self._handle, is_selectable)

    @property
    def is_selectable(self) -> bool:
        raw = _C.native_text_view_is_selectable(self._handle)
        return raw

    def set_font_size(self, font_size: float) -> None:
        _C.native_text_view_set_font_size(self._handle, font_size)

    @property
    def font_size(self) -> float:
        raw = _C.native_text_view_get_font_size(self._handle)
        return raw

    def set_line_height(self, line_height: float) -> None:
        _C.native_text_view_set_line_height(self._handle, line_height)

    @property
    def line_height(self) -> float:
        raw = _C.native_text_view_get_line_height(self._handle)
        return raw

    def set_selection_color(self, selection_color: _color.Color) -> None:
        _C.native_text_view_set_selection_color(self._handle, selection_color._to_c())

    @property
    def selection_color(self) -> _color.Color:
        raw = _C.native_text_view_get_selection_color(self._handle)
        return _color.Color._from_c(raw)

    def set_placeholder(self, placeholder: str | None) -> None:
        _C.native_text_view_set_placeholder(self._handle, _rt.encode_optional(placeholder))

    @property
    def placeholder(self) -> str | None:
        raw = _C.native_text_view_get_placeholder(self._handle)
        return _rt.take_optional_str(raw)

    def set_placeholder_color(self, placeholder_color: _color.Color) -> None:
        _C.native_text_view_set_placeholder_color(self._handle, placeholder_color._to_c())

    @property
    def placeholder_color(self) -> _color.Color:
        raw = _C.native_text_view_get_placeholder_color(self._handle)
        return _color.Color._from_c(raw)

    def set_placeholder_wrapped(self, is_placeholder_wrapped: bool) -> None:
        _C.native_text_view_set_placeholder_wrapped(self._handle, is_placeholder_wrapped)

    @property
    def is_placeholder_wrapped(self) -> bool:
        raw = _C.native_text_view_is_placeholder_wrapped(self._handle)
        return raw

    def set_submit_mode(self, submit_mode: TextViewSubmitMode) -> None:
        _C.native_text_view_set_submit_mode(self._handle, int(submit_mode))

    @property
    def submit_mode(self) -> TextViewSubmitMode:
        raw = _C.native_text_view_get_submit_mode(self._handle)
        return _rt.to_enum(TextViewSubmitMode, raw)

    def set_accessibility_identifier(
        self,
        accessibility_identifier: str | None,
    ) -> None:
        _C.native_text_view_set_accessibility_identifier(self._handle, _rt.encode_optional(accessibility_identifier))

    @property
    def accessibility_identifier(self) -> str | None:
        raw = _C.native_text_view_get_accessibility_identifier(self._handle)
        return _rt.take_optional_str(raw)

    @property
    def is_composing(self) -> bool:
        raw = _C.native_text_view_is_composing(self._handle)
        return raw

    def select_all(self) -> None:
        _C.native_text_view_select_all(self._handle)

    @property
    def content_height(self) -> float:
        raw = _C.native_text_view_get_content_height(self._handle)
        return raw

    @text.setter
    def text(self, value: str) -> None:
        self.set_text(value)

    @font_size.setter
    def font_size(self, value: float) -> None:
        self.set_font_size(value)

    @line_height.setter
    def line_height(self, value: float) -> None:
        self.set_line_height(value)

    @selection_color.setter
    def selection_color(self, value: _color.Color) -> None:
        self.set_selection_color(value)

    @placeholder.setter
    def placeholder(self, value: str | None) -> None:
        self.set_placeholder(value)

    @placeholder_color.setter
    def placeholder_color(self, value: _color.Color) -> None:
        self.set_placeholder_color(value)

    @submit_mode.setter
    def submit_mode(self, value: TextViewSubmitMode) -> None:
        self.set_submit_mode(value)

    @accessibility_identifier.setter
    def accessibility_identifier(self, value: str | None) -> None:
        self.set_accessibility_identifier(value)


class ImageView(View):
    """Owned reference to a native ImageView.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()

    def __init__(self) -> None:
        handle = _C.native_image_view_create()
        if not handle:
            raise _rt.NativeApiError("failed to create a ImageView")
        self._adopt(handle)

    def set_image(self, image: _image.Image | None) -> None:
        _C.native_image_view_set_image(self._handle, _rt.handle_of(image))

    @property
    def image(self) -> _image.Image | None:
        raw = _C.native_image_view_get_image(self._handle)
        return _image.Image._owned(raw)

    @image.setter
    def image(self, value: _image.Image | None) -> None:
        self.set_image(value)
