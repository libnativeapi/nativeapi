# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
"""Generated from font_manager.h."""

from __future__ import annotations

from collections.abc import Callable
from dataclasses import dataclass

from . import _capi as _C
from . import _runtime as _rt


@dataclass
class FontFamilyInfo:
    name: str = ""
    display_name: str = ""
    is_monospace: bool = False
    is_available: bool = False

    @classmethod
    def _from_c(cls, raw: _C.native_font_family_info_t) -> FontFamilyInfo:
        return cls(
            _rt.decode(raw.name),
            _rt.decode(raw.display_name),
            bool(raw.is_monospace),
            bool(raw.is_available),
        )

    def _to_c(self) -> _C.native_font_family_info_t:
        raw = _C.native_font_family_info_t()
        raw.name = _rt.encode(self.name)
        raw.display_name = _rt.encode(self.display_name)
        raw.is_monospace = self.is_monospace
        raw.is_available = self.is_available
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
