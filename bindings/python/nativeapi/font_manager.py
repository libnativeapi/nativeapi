# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from font_manager.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt


class FontMatchStatus(enum.IntEnum):
    UNAVAILABLE = 0
    RESOLVED = 1


class FontFallbackGranularity(enum.IntEnum):
    UNAVAILABLE = 0
    FAMILY = 1
    FACE = 2
    GLYPH_RUN = 3


class FontWeightMatchingMode(enum.IntEnum):
    UNAVAILABLE = 0
    DISCRETE_FACES = 1
    VARIABLE_AXIS = 2


@dataclass
class FontFamilyInfo:
    name: str = ""
    display_name: str = ""
    is_monospace: bool = False
    is_available: bool = False

    @classmethod
    def _from_c(cls, raw: _C.native_font_family_info_t) -> FontFamilyInfo:
        return cls(_rt.decode(raw.name), _rt.decode(raw.display_name), bool(raw.is_monospace), bool(raw.is_available))

    def _to_c(self) -> _C.native_font_family_info_t:
        raw = _C.native_font_family_info_t()
        raw.name = _rt.encode(self.name)
        raw.display_name = _rt.encode(self.display_name)
        raw.is_monospace = self.is_monospace
        raw.is_available = self.is_available
        return raw


@dataclass
class FontMatchOptions:
    font_family: str = ""
    font_size: float = 0.0
    font_weight: int = 0
    italic: bool = False
    sample_text: str = ""

    @classmethod
    def _from_c(cls, raw: _C.native_font_match_options_t) -> FontMatchOptions:
        return cls(
            _rt.decode(raw.font_family),
            raw.font_size,
            raw.font_weight,
            bool(raw.italic),
            _rt.decode(raw.sample_text),
        )

    def _to_c(self) -> _C.native_font_match_options_t:
        raw = _C.native_font_match_options_t()
        raw.font_family = _rt.encode(self.font_family)
        raw.font_size = self.font_size
        raw.font_weight = self.font_weight
        raw.italic = self.italic
        raw.sample_text = _rt.encode(self.sample_text)
        return raw


@dataclass
class FontMatchResult:
    status: FontMatchStatus = field(default_factory=lambda: FontMatchStatus.UNAVAILABLE)
    is_available: bool = False
    backend: str = ""
    requested_family: str = ""
    resolved_family: str = ""
    resolved_face: str = ""
    postscript_name: str = ""
    font_size: float = 0.0
    requested_weight: int = 0
    resolved_weight: int = 0
    requested_italic: bool = False
    resolved_italic: bool = False
    is_variable_font: bool = False
    is_synthetic_bold: bool = False
    is_synthetic_italic: bool = False
    is_family_fallback: bool = False
    is_weight_approximated: bool = False
    is_glyph_fallback: bool = False
    is_fallback: bool = False
    fallback_granularity: FontFallbackGranularity = (
        field(default_factory=lambda: FontFallbackGranularity.UNAVAILABLE)
    )
    glyph_fallback_families: list[str] = field(default_factory=list)

    @classmethod
    def _from_c(cls, raw: _C.native_font_match_result_t) -> FontMatchResult:
        return cls(
            _rt.to_enum(FontMatchStatus, raw.status),
            bool(raw.is_available),
            _rt.decode(raw.backend),
            _rt.decode(raw.requested_family),
            _rt.decode(raw.resolved_family),
            _rt.decode(raw.resolved_face),
            _rt.decode(raw.postscript_name),
            raw.font_size,
            raw.requested_weight,
            raw.resolved_weight,
            bool(raw.requested_italic),
            bool(raw.resolved_italic),
            bool(raw.is_variable_font),
            bool(raw.is_synthetic_bold),
            bool(raw.is_synthetic_italic),
            bool(raw.is_family_fallback),
            bool(raw.is_weight_approximated),
            bool(raw.is_glyph_fallback),
            bool(raw.is_fallback),
            _rt.to_enum(FontFallbackGranularity, raw.fallback_granularity),
            _rt.read_str_list(raw.glyph_fallback_families),
        )

    def _to_c(self) -> _C.native_font_match_result_t:
        raw = _C.native_font_match_result_t()
        kept: list[object] = []
        raw.status = int(self.status)
        raw.is_available = self.is_available
        raw.backend = _rt.encode(self.backend)
        raw.requested_family = _rt.encode(self.requested_family)
        raw.resolved_family = _rt.encode(self.resolved_family)
        raw.resolved_face = _rt.encode(self.resolved_face)
        raw.postscript_name = _rt.encode(self.postscript_name)
        raw.font_size = self.font_size
        raw.requested_weight = self.requested_weight
        raw.resolved_weight = self.resolved_weight
        raw.requested_italic = self.requested_italic
        raw.resolved_italic = self.resolved_italic
        raw.is_variable_font = self.is_variable_font
        raw.is_synthetic_bold = self.is_synthetic_bold
        raw.is_synthetic_italic = self.is_synthetic_italic
        raw.is_family_fallback = self.is_family_fallback
        raw.is_weight_approximated = self.is_weight_approximated
        raw.is_glyph_fallback = self.is_glyph_fallback
        raw.is_fallback = self.is_fallback
        raw.fallback_granularity = int(self.fallback_granularity)
        _glyph_fallback_families_buf = _rt.str_list(self.glyph_fallback_families)
        kept.append(_glyph_fallback_families_buf)
        raw.glyph_fallback_families = _glyph_fallback_families_buf
        raw._keep = kept
        return raw


@dataclass
class FontFaceInfo:
    is_available: bool = False
    family_name: str = ""
    face_name: str = ""
    postscript_name: str = ""
    weight: int = 0
    italic: bool = False
    is_variable: bool = False
    min_weight: int = 0
    max_weight: int = 0

    @classmethod
    def _from_c(cls, raw: _C.native_font_face_info_t) -> FontFaceInfo:
        return cls(
            bool(raw.is_available),
            _rt.decode(raw.family_name),
            _rt.decode(raw.face_name),
            _rt.decode(raw.postscript_name),
            raw.weight,
            bool(raw.italic),
            bool(raw.is_variable),
            raw.min_weight,
            raw.max_weight,
        )

    def _to_c(self) -> _C.native_font_face_info_t:
        raw = _C.native_font_face_info_t()
        raw.is_available = self.is_available
        raw.family_name = _rt.encode(self.family_name)
        raw.face_name = _rt.encode(self.face_name)
        raw.postscript_name = _rt.encode(self.postscript_name)
        raw.weight = self.weight
        raw.italic = self.italic
        raw.is_variable = self.is_variable
        raw.min_weight = self.min_weight
        raw.max_weight = self.max_weight
        return raw


@dataclass
class FontFamilyCapabilities:
    is_available: bool = False
    backend: str = ""
    requested_family: str = ""
    resolved_family: str = ""
    weight_matching_mode: FontWeightMatchingMode = (
        field(default_factory=lambda: FontWeightMatchingMode.UNAVAILABLE)
    )
    is_variable_weight: bool = False
    min_weight: int = 0
    max_weight: int = 0
    supports_italic: bool = False
    fallback_granularity: FontFallbackGranularity = (
        field(default_factory=lambda: FontFallbackGranularity.UNAVAILABLE)
    )
    face_count: int = 0
    face_names: list[str] = field(default_factory=list)

    @classmethod
    def _from_c(
        cls,
        raw: _C.native_font_family_capabilities_t,
    ) -> FontFamilyCapabilities:
        return cls(
            bool(raw.is_available),
            _rt.decode(raw.backend),
            _rt.decode(raw.requested_family),
            _rt.decode(raw.resolved_family),
            _rt.to_enum(FontWeightMatchingMode, raw.weight_matching_mode),
            bool(raw.is_variable_weight),
            raw.min_weight,
            raw.max_weight,
            bool(raw.supports_italic),
            _rt.to_enum(FontFallbackGranularity, raw.fallback_granularity),
            raw.face_count,
            _rt.read_str_list(raw.face_names),
        )

    def _to_c(self) -> _C.native_font_family_capabilities_t:
        raw = _C.native_font_family_capabilities_t()
        kept: list[object] = []
        raw.is_available = self.is_available
        raw.backend = _rt.encode(self.backend)
        raw.requested_family = _rt.encode(self.requested_family)
        raw.resolved_family = _rt.encode(self.resolved_family)
        raw.weight_matching_mode = int(self.weight_matching_mode)
        raw.is_variable_weight = self.is_variable_weight
        raw.min_weight = self.min_weight
        raw.max_weight = self.max_weight
        raw.supports_italic = self.supports_italic
        raw.fallback_granularity = int(self.fallback_granularity)
        raw.face_count = self.face_count
        _face_names_buf = _rt.str_list(self.face_names)
        kept.append(_face_names_buf)
        raw.face_names = _face_names_buf
        raw._keep = kept
        return raw


@dataclass(frozen=True)
class FontManagerEvent:
    """Base of every FontManagerEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_font_manager_event_t) -> FontManagerEvent | None:
        if raw.type == 0:
            return FontListChangedEvent(
                _rt.read_str_list(raw.data.font_list_changed.added_families),
                _rt.read_str_list(raw.data.font_list_changed.removed_families),
            )
        return None


@dataclass(frozen=True)
class FontListChangedEvent(FontManagerEvent):
    added_families: list[str]
    removed_families: list[str]


class FontManager:
    """The process-wide FontManager; every member is static."""

    def __init__(self) -> None:
        raise TypeError("FontManager is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_font_manager_is_supported()
        return raw

    @staticmethod
    def is_font_matching_supported() -> bool:
        raw = _C.native_font_manager_is_font_matching_supported()
        return raw

    @staticmethod
    def get_families() -> list[str]:
        raw = _C.native_font_manager_get_families()
        return _rt.take_str_list(raw)

    @staticmethod
    def get_family_display_names() -> dict[str, str]:
        raw = _C.native_font_manager_get_family_display_names()
        return _rt.take_str_map(raw)

    @staticmethod
    def get_family_info(family_name: str) -> FontFamilyInfo:
        raw = _C.native_font_manager_get_family_info(_rt.encode(family_name))
        value = FontFamilyInfo._from_c(raw)
        _C.native_font_family_info_free(_rt.byref(raw))
        return value

    @staticmethod
    def has_family(family_name: str) -> bool:
        raw = _C.native_font_manager_has_family(_rt.encode(family_name))
        return raw

    @staticmethod
    def resolve_font(options: FontMatchOptions) -> FontMatchResult:
        raw = _C.native_font_manager_resolve_font(options._to_c())
        value = FontMatchResult._from_c(raw)
        _C.native_font_match_result_free(_rt.byref(raw))
        return value

    @staticmethod
    def get_family_capabilities(family_name: str) -> FontFamilyCapabilities:
        raw = _C.native_font_manager_get_family_capabilities(_rt.encode(family_name))
        value = FontFamilyCapabilities._from_c(raw)
        _C.native_font_family_capabilities_free(_rt.byref(raw))
        return value

    @staticmethod
    def get_family_face_at(family_name: str, index: int) -> FontFaceInfo:
        raw = _C.native_font_manager_get_family_face_at(_rt.encode(family_name), index)
        value = FontFaceInfo._from_c(raw)
        _C.native_font_face_info_free(_rt.byref(raw))
        return value

    @staticmethod
    def refresh() -> bool:
        raw = _C.native_font_manager_refresh()
        return raw

    @staticmethod
    def add_listener(callback: Callable[[FontManagerEvent], None]) -> int:
        """Calls `callback` with every FontManagerEvent this FontManager emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = FontManagerEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_font_manager_add_listener,
            _C.native_font_manager_event_callback_t,
            trampoline,
        )

    @staticmethod
    def remove_listener(listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_font_manager_remove_listener, listener_id)
