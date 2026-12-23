# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
"""Generated from notification_manager.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass

from . import _capi as _C
from . import _runtime as _rt


class NotificationShortcutPolicy(enum.IntEnum):
    REQUIRE_CREATE = 0
    REQUIRE_NO_CREATE = 1
    IGNORE = 2


class NotificationCloseReason(enum.IntEnum):
    UNKNOWN = 0
    USER_CANCELED = 1
    TIMED_OUT = 2


@dataclass(frozen=True)
class NotificationEvent:
    """Base of every NotificationEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_notification_event_t) -> NotificationEvent | None:
        if raw.type == 0:
            return NotificationActivatedEvent(_rt.decode(raw.data.activated.argument))
        if raw.type == 1:
            return NotificationShownEvent(_rt.decode(raw.data.shown.tag))
        if raw.type == 2:
            return NotificationClosedEvent(
                _rt.decode(raw.data.closed.tag),
                _rt.to_enum(NotificationCloseReason, raw.data.closed.reason),
            )
        if raw.type == 3:
            return NotificationFailedEvent(
                _rt.decode(raw.data.failed.tag),
                _rt.decode(raw.data.failed.message),
            )
        return None


@dataclass(frozen=True)
class NotificationActivatedEvent(NotificationEvent):
    argument: str


@dataclass(frozen=True)
class NotificationShownEvent(NotificationEvent):
    tag: str


@dataclass(frozen=True)
class NotificationClosedEvent(NotificationEvent):
    tag: str
    reason: NotificationCloseReason


@dataclass(frozen=True)
class NotificationFailedEvent(NotificationEvent):
    tag: str
    message: str


class NotificationManager:
    """The process-wide NotificationManager; every member is static."""

    def __init__(self) -> None:
        raise TypeError("NotificationManager is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_notification_manager_is_supported()
        return raw

    @staticmethod
    def initialize() -> bool:
        raw = _C.native_notification_manager_initialize()
        return raw

    @staticmethod
    def initialize_for_app(
        app_name: str,
        shortcut_policy: NotificationShortcutPolicy,
    ) -> bool:
        raw = _C.native_notification_manager_initialize_for_app(
            _rt.encode(app_name),
            int(shortcut_policy),
        )
        return raw

    @staticmethod
    def shutdown() -> None:
        _C.native_notification_manager_shutdown()

    @staticmethod
    def show(title: str, message: str, tag: str, button_label: str) -> bool:
        raw = _C.native_notification_manager_show(
            _rt.encode(title),
            _rt.encode(message),
            _rt.encode(tag),
            _rt.encode(button_label),
        )
        return raw

    @staticmethod
    def show_local(
        tag: str,
        title: str,
        subtitle: str,
        message: str,
        is_silent: bool,
        actions: list[str],
    ) -> bool:
        raw = _C.native_notification_manager_show_local(
            _rt.encode(tag),
            _rt.encode(title),
            _rt.encode(subtitle),
            _rt.encode(message),
            is_silent,
            _rt.str_list(actions),
        )
        return raw

    @staticmethod
    def remove(tag: str) -> bool:
        raw = _C.native_notification_manager_remove(_rt.encode(tag))
        return raw

    @staticmethod
    def get_last_error() -> str:
        raw = _C.native_notification_manager_get_last_error()
        return _rt.take_str(raw)

    @staticmethod
    def add_listener(callback: Callable[[NotificationEvent], None]) -> int:
        """Calls `callback` with every NotificationEvent this NotificationManager emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = NotificationEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_notification_manager_add_listener,
            _C.native_notification_event_callback_t,
            trampoline,
        )

    @staticmethod
    def remove_listener(listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(
            _C.native_notification_manager_remove_listener,
            listener_id,
        )
