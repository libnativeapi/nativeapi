# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from notification_manager.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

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


class NotificationPermissionStatus(enum.IntEnum):
    NOT_DETERMINED = 0
    GRANTED = 1
    DENIED = 2
    PERMANENTLY_DENIED = 3
    PROVISIONAL = 4
    UNSUPPORTED = 5


class NotificationImportance(enum.IntEnum):
    DEFAULT = 0
    MIN = 1
    LOW = 2
    HIGH = 3


@dataclass
class NotificationPermissionOptions:
    allow_alert: bool = False
    allow_sound: bool = False
    allow_badge: bool = False
    allow_provisional: bool = False

    @classmethod
    def _from_c(
        cls,
        raw: _C.native_notification_permission_options_t,
    ) -> NotificationPermissionOptions:
        return cls(bool(raw.allow_alert), bool(raw.allow_sound), bool(raw.allow_badge), bool(raw.allow_provisional))

    def _to_c(self) -> _C.native_notification_permission_options_t:
        raw = _C.native_notification_permission_options_t()
        raw.allow_alert = self.allow_alert
        raw.allow_sound = self.allow_sound
        raw.allow_badge = self.allow_badge
        raw.allow_provisional = self.allow_provisional
        return raw


@dataclass
class NotificationPermissionResult:
    status: NotificationPermissionStatus = (
        field(default_factory=lambda: NotificationPermissionStatus.NOT_DETERMINED)
    )

    @classmethod
    def _from_c(
        cls,
        raw: _C.native_notification_permission_result_t,
    ) -> NotificationPermissionResult:
        return cls(_rt.to_enum(NotificationPermissionStatus, raw.status))

    def _to_c(self) -> _C.native_notification_permission_result_t:
        raw = _C.native_notification_permission_result_t()
        raw.status = int(self.status)
        return raw


@dataclass
class NotificationChannel:
    id: str = ""
    name: str = ""
    description: str = ""
    importance: NotificationImportance = (
        field(default_factory=lambda: NotificationImportance.DEFAULT)
    )
    enable_sound: bool = False
    enable_vibration: bool = False
    show_badge: bool = False

    @classmethod
    def _from_c(cls, raw: _C.native_notification_channel_t) -> NotificationChannel:
        return cls(
            _rt.decode(raw.id),
            _rt.decode(raw.name),
            _rt.decode(raw.description),
            _rt.to_enum(NotificationImportance, raw.importance),
            bool(raw.enable_sound),
            bool(raw.enable_vibration),
            bool(raw.show_badge),
        )

    def _to_c(self) -> _C.native_notification_channel_t:
        raw = _C.native_notification_channel_t()
        raw.id = _rt.encode(self.id)
        raw.name = _rt.encode(self.name)
        raw.description = _rt.encode(self.description)
        raw.importance = int(self.importance)
        raw.enable_sound = self.enable_sound
        raw.enable_vibration = self.enable_vibration
        raw.show_badge = self.show_badge
        return raw


@dataclass
class NotificationRequest:
    tag: str = ""
    title: str = ""
    subtitle: str = ""
    body: str = ""
    channel_id: str = ""
    payload: str = ""
    actions: list[str] = field(default_factory=list)
    is_silent: bool = False
    badge_number: int = 0
    delay_ms: int = 0

    @classmethod
    def _from_c(cls, raw: _C.native_notification_request_t) -> NotificationRequest:
        return cls(
            _rt.decode(raw.tag),
            _rt.decode(raw.title),
            _rt.decode(raw.subtitle),
            _rt.decode(raw.body),
            _rt.decode(raw.channel_id),
            _rt.decode(raw.payload),
            _rt.read_str_list(raw.actions),
            bool(raw.is_silent),
            raw.badge_number,
            raw.delay_ms,
        )

    def _to_c(self) -> _C.native_notification_request_t:
        raw = _C.native_notification_request_t()
        kept: list[object] = []
        raw.tag = _rt.encode(self.tag)
        raw.title = _rt.encode(self.title)
        raw.subtitle = _rt.encode(self.subtitle)
        raw.body = _rt.encode(self.body)
        raw.channel_id = _rt.encode(self.channel_id)
        raw.payload = _rt.encode(self.payload)
        _actions_buf = _rt.str_list(self.actions)
        kept.append(_actions_buf)
        raw.actions = _actions_buf
        raw.is_silent = self.is_silent
        raw.badge_number = self.badge_number
        raw.delay_ms = self.delay_ms
        raw._keep = kept
        return raw


@dataclass(frozen=True)
class NotificationEvent:
    """Base of every NotificationEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_notification_event_t) -> NotificationEvent | None:
        if raw.type == 0:
            return NotificationActivatedEvent(
                _rt.decode(raw.data.activated.argument),
                _rt.decode(raw.data.activated.tag),
                raw.data.activated.action_index,
                _rt.decode(raw.data.activated.payload),
            )
        if raw.type == 1:
            return NotificationShownEvent(_rt.decode(raw.data.shown.tag))
        if raw.type == 2:
            return NotificationClosedEvent(
                _rt.decode(raw.data.closed.tag),
                _rt.to_enum(NotificationCloseReason, raw.data.closed.reason),
            )
        if raw.type == 3:
            return NotificationFailedEvent(_rt.decode(raw.data.failed.tag), _rt.decode(raw.data.failed.message))
        return None


@dataclass(frozen=True)
class NotificationActivatedEvent(NotificationEvent):
    argument: str
    tag: str
    action_index: int
    payload: str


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
        raw = _C.native_notification_manager_initialize_for_app(_rt.encode(app_name), int(shortcut_policy))
        return raw

    @staticmethod
    def shutdown() -> None:
        _C.native_notification_manager_shutdown()

    @staticmethod
    def get_permission_status_async(
        callback: Callable[[NotificationPermissionResult], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_notification_permission_result_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    NotificationPermissionResult._from_c(a0.contents) if a0 else NotificationPermissionResult()
                ),
            ),
        )
        _C.native_notification_manager_get_permission_status_async(
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def request_permission_async(
        options: NotificationPermissionOptions,
        callback: Callable[[NotificationPermissionResult], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_notification_permission_result_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    NotificationPermissionResult._from_c(a0.contents) if a0 else NotificationPermissionResult()
                ),
            ),
        )
        _C.native_notification_manager_request_permission_async(
            options._to_c(),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def register_channel(channel: NotificationChannel) -> bool:
        raw = _C.native_notification_manager_register_channel(channel._to_c())
        return raw

    @staticmethod
    def post_async(
        request: NotificationRequest,
        callback: Callable[[bool], None],
    ) -> None:
        native_callback = _rt.make_callback(_C.native_bool_callback_t, lambda a0, _user_data: callback(bool(a0)))
        _C.native_notification_manager_post_async(
            request._to_c(),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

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
    def remove_all() -> bool:
        raw = _C.native_notification_manager_remove_all()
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
        return _rt.remove_listener(_C.native_notification_manager_remove_listener, listener_id)
