# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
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


class ViewPointerEventKind(enum.IntEnum):
    DOWN = 0
    MOVE = 1
    UP = 2
    CANCEL = 3
    ENTER = 4
    LEAVE = 5
    SECONDARY_DOWN = 6


class TextViewSubmitMode(enum.IntEnum):
    NEWLINE = 0
    RETURN = 1
    COMMAND_RETURN = 2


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
        return raw


@dataclass
class FontMetricsOptions:
    font_family: str = ""
    font_size: float = 0.0
    font_weight: int = 0
    italic: bool = False

    @classmethod
    def _from_c(cls, raw: _C.native_font_metrics_options_t) -> FontMetricsOptions:
        return cls(
            _rt.decode(raw.font_family),
            raw.font_size,
            raw.font_weight,
            bool(raw.italic),
        )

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
        raw.view_id = self.view_id
        raw.frame = self.frame._to_c()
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
        raw.text = _rt.encode(self.text)
        raw.font_family = _rt.encode(self.font_family)
        raw.font_size = self.font_size
        raw.font_weight = self.font_weight
        raw.italic = self.italic
        raw.underline = self.underline
        raw.strikethrough = self.strikethrough
        raw.has_foreground = self.has_foreground
        raw.foreground = self.foreground._to_c()
        raw.tracking = self.tracking
        raw.link_index = self.link_index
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
            return ButtonClickedEvent(raw.view_id)
        if raw.type == 3:
            return TextFieldChangedEvent(
                raw.view_id,
                _rt.decode(raw.data.text_field_changed.text),
            )
        if raw.type == 4:
            return TextFieldSubmittedEvent(raw.view_id)
        if raw.type == 5:
            return ViewUpdatingEvent(raw.view_id)
        if raw.type == 6:
            return ViewResizedEvent(
                raw.view_id,
                _geometry.Size._from_c(raw.data.resized.new_size),
            )
        if raw.type == 7:
            return ViewPointerEvent(
                raw.view_id,
                _rt.to_enum(ViewPointerEventKind, raw.data.pointer.kind),
                raw.data.pointer.root_x,
                raw.data.pointer.root_y,
                raw.data.pointer.modifiers,
                raw.data.pointer.click_count,
            )
        if raw.type == 8:
            return ViewScrollEvent(
                raw.view_id,
                raw.data.scroll.root_x,
                raw.data.scroll.root_y,
                raw.data.scroll.delta_x,
                raw.data.scroll.delta_y,
                raw.data.scroll.modifiers,
            )
        if raw.type == 9:
            return ViewKeyEvent(
                raw.view_id,
                raw.data.key.key_code,
                bool(raw.data.key.key_down),
                raw.data.key.modifiers,
                _rt.decode(raw.data.key.characters),
                _event_request.EventRequest._borrowed(raw.data.key.request),
            )
        if raw.type == 10:
            return TextViewChangedEvent(
                raw.view_id,
                _rt.decode(raw.data.text_view_changed.text),
            )
        if raw.type == 11:
            return TextViewSubmittedEvent(raw.view_id)
        if raw.type == 12:
            return TextViewContentHeightChangedEvent(
                raw.view_id,
                raw.data.text_view_content_height_changed.content_height,
            )
        if raw.type == 13:
            data = raw.data.text_view_paste_requested
            return TextViewPasteRequestedEvent(
                raw.view_id,
                _event_request.EventRequest._borrowed(data.request),
            )
        return None


@dataclass(frozen=True)
class ViewFocusedEvent(ViewEvent):
    pass


@dataclass(frozen=True)
class ViewBlurredEvent(ViewEvent):
    pass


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
    def measure_font_metrics(options: FontMetricsOptions) -> FontMetrics:
        raw = _C.native_view_measure_font_metrics(options._to_c())
        value = FontMetrics._from_c(raw)
        _C.native_font_metrics_free(_rt.byref(raw))
        return value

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
    def id(self) -> ViewId:
        raw = _C.native_view_get_id(self._handle)
        return raw

    @property
    def backend(self) -> ViewBackend:
        raw = _C.native_view_get_backend(self._handle)
        return _rt.to_enum(ViewBackend, raw)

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
        _C.native_view_set_inactive_hover_enabled(
            self._handle,
            is_inactive_hover_enabled,
        )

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
        _C.native_view_set_shadow(
            self._handle,
            color._to_c(),
            radius,
            offset_x,
            offset_y,
        )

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

        return _rt.add_listener(
            _C.native_view_add_listener,
            _C.native_view_event_callback_t,
            trampoline,
            self._handle,
        )

    def remove_listener(self, listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(
            _C.native_view_remove_listener,
            listener_id,
            self._handle,
        )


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

    def set_line_limit(self, limit: int) -> None:
        _C.native_label_set_line_limit(self._handle, limit)

    @property
    def line_limit(self) -> int:
        raw = _C.native_label_get_line_limit(self._handle)
        return raw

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

    @line_limit.setter
    def line_limit(self, value: int) -> None:
        self.set_line_limit(value)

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
        _C.native_text_field_set_placeholder(
            self._handle,
            _rt.encode_optional(placeholder),
        )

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
        _C.native_text_view_set_placeholder(
            self._handle,
            _rt.encode_optional(placeholder),
        )

    @property
    def placeholder(self) -> str | None:
        raw = _C.native_text_view_get_placeholder(self._handle)
        return _rt.take_optional_str(raw)

    def set_placeholder_color(self, placeholder_color: _color.Color) -> None:
        _C.native_text_view_set_placeholder_color(
            self._handle,
            placeholder_color._to_c(),
        )

    @property
    def placeholder_color(self) -> _color.Color:
        raw = _C.native_text_view_get_placeholder_color(self._handle)
        return _color.Color._from_c(raw)

    def set_placeholder_wrapped(self, is_placeholder_wrapped: bool) -> None:
        _C.native_text_view_set_placeholder_wrapped(
            self._handle,
            is_placeholder_wrapped,
        )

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
        _C.native_text_view_set_accessibility_identifier(
            self._handle,
            _rt.encode_optional(accessibility_identifier),
        )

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
