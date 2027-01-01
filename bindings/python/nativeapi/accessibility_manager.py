# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from accessibility_manager.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt


class AccessibilityPreferenceState(enum.IntEnum):
    UNAVAILABLE = 0
    DISABLED = 1
    ENABLED = 2


class AccessibilityAnnouncementPriority(enum.IntEnum):
    NORMAL = 0
    HIGH = 1


@dataclass
class AccessibilityDisplayPreferences:
    increase_contrast: AccessibilityPreferenceState = (
        field(default_factory=lambda: AccessibilityPreferenceState.UNAVAILABLE)
    )
    reduce_transparency: AccessibilityPreferenceState = (
        field(default_factory=lambda: AccessibilityPreferenceState.UNAVAILABLE)
    )
    reduce_motion: AccessibilityPreferenceState = (
        field(default_factory=lambda: AccessibilityPreferenceState.UNAVAILABLE)
    )
    has_text_scale: bool = False
    text_scale: float = 0.0

    @classmethod
    def _from_c(
        cls,
        raw: _C.native_accessibility_display_preferences_t,
    ) -> AccessibilityDisplayPreferences:
        return cls(
            _rt.to_enum(AccessibilityPreferenceState, raw.increase_contrast),
            _rt.to_enum(AccessibilityPreferenceState, raw.reduce_transparency),
            _rt.to_enum(AccessibilityPreferenceState, raw.reduce_motion),
            bool(raw.has_text_scale),
            raw.text_scale,
        )

    def _to_c(self) -> _C.native_accessibility_display_preferences_t:
        raw = _C.native_accessibility_display_preferences_t()
        raw.increase_contrast = int(self.increase_contrast)
        raw.reduce_transparency = int(self.reduce_transparency)
        raw.reduce_motion = int(self.reduce_motion)
        raw.has_text_scale = self.has_text_scale
        raw.text_scale = self.text_scale
        return raw


@dataclass(frozen=True)
class AccessibilityEvent:
    """Base of every AccessibilityEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_accessibility_event_t) -> AccessibilityEvent | None:
        if raw.type == 0:
            data = raw.data.display_preferences_changed
            return AccessibilityDisplayPreferencesChangedEvent(
                AccessibilityDisplayPreferences._from_c(data.preferences),
            )
        return None


@dataclass(frozen=True)
class AccessibilityDisplayPreferencesChangedEvent(AccessibilityEvent):
    preferences: AccessibilityDisplayPreferences


class AccessibilityManager:
    """The process-wide AccessibilityManager; every member is static."""

    def __init__(self) -> None:
        raise TypeError("AccessibilityManager is a singleton; call its static methods")

    @staticmethod
    def enable() -> None:
        _C.native_accessibility_manager_enable()

    @staticmethod
    def is_enabled() -> bool:
        raw = _C.native_accessibility_manager_is_enabled()
        return raw

    @staticmethod
    def open_permission_settings() -> bool:
        raw = _C.native_accessibility_manager_open_permission_settings()
        return raw

    @staticmethod
    def is_display_preferences_supported() -> bool:
        raw = _C.native_accessibility_manager_is_display_preferences_supported()
        return raw

    @staticmethod
    def get_display_preferences() -> AccessibilityDisplayPreferences:
        raw = _C.native_accessibility_manager_get_display_preferences()
        return AccessibilityDisplayPreferences._from_c(raw)

    @staticmethod
    def is_announcement_supported() -> bool:
        raw = _C.native_accessibility_manager_is_announcement_supported()
        return raw

    @staticmethod
    def announce(message: str, priority: AccessibilityAnnouncementPriority) -> bool:
        raw = _C.native_accessibility_manager_announce(_rt.encode(message), int(priority))
        return raw

    @staticmethod
    def add_listener(callback: Callable[[AccessibilityEvent], None]) -> int:
        """Calls `callback` with every AccessibilityEvent
        this AccessibilityManager emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = AccessibilityEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_accessibility_manager_add_listener,
            _C.native_accessibility_event_callback_t,
            trampoline,
        )

    @staticmethod
    def remove_listener(listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_accessibility_manager_remove_listener, listener_id)
