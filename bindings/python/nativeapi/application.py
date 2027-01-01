# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from application.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass

from . import _capi as _C
from . import _runtime as _rt
from . import event_request as _event_request
from . import image as _image
from . import menu as _menu
from . import window as _window


class LogLevel(enum.IntEnum):
    OFF = 0
    ERROR = 1
    WARNING = 2
    INFO = 3
    DEBUG = 4
    TRACE = 5


class SystemShutdownReason(enum.IntEnum):
    UNKNOWN = 0
    SHUTDOWN = 1
    LOGOFF = 2


class SystemSessionChangeReason(enum.IntEnum):
    UNKNOWN = 0
    CONSOLE_CONNECT = 1
    CONSOLE_DISCONNECT = 2
    REMOTE_CONNECT = 3
    REMOTE_DISCONNECT = 4
    SESSION_LOGON = 5
    SESSION_LOGOFF = 6
    SESSION_LOCK = 7
    SESSION_UNLOCK = 8
    REMOTE_CONTROL = 9


class ApplicationLifecyclePhase(enum.IntEnum):
    ACTIVE = 0
    INACTIVE = 1
    BACKGROUND = 2


class MemoryPressureLevel(enum.IntEnum):
    MODERATE = 0
    LOW = 1
    CRITICAL = 2


@dataclass
class ApplicationMetadata:
    identifier: str = ""
    name: str = ""
    icon: _image.Image | None = None

    @classmethod
    def _from_c(cls, raw: _C.native_application_metadata_t) -> ApplicationMetadata:
        return cls(_rt.decode(raw.identifier), _rt.decode(raw.name), _image.Image._owned(_rt.retain_handle(raw.icon)))

    def _to_c(self) -> _C.native_application_metadata_t:
        raw = _C.native_application_metadata_t()
        raw.identifier = _rt.encode(self.identifier)
        raw.name = _rt.encode(self.name)
        raw.icon = _rt.handle_of(self.icon)
        return raw


@dataclass
class FrontmostApplication:
    process_id: int = 0
    identifier: str = ""
    name: str = ""

    @classmethod
    def _from_c(cls, raw: _C.native_frontmost_application_t) -> FrontmostApplication:
        return cls(raw.process_id, _rt.decode(raw.identifier), _rt.decode(raw.name))

    def _to_c(self) -> _C.native_frontmost_application_t:
        raw = _C.native_frontmost_application_t()
        raw.process_id = self.process_id
        raw.identifier = _rt.encode(self.identifier)
        raw.name = _rt.encode(self.name)
        return raw


@dataclass(frozen=True)
class ApplicationEvent:
    """Base of every ApplicationEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_application_event_t) -> ApplicationEvent | None:
        if raw.type == 0:
            return ApplicationStartedEvent()
        if raw.type == 1:
            return ApplicationExitingEvent(raw.data.exiting.exit_code)
        if raw.type == 2:
            return ApplicationActivatedEvent()
        if raw.type == 3:
            return ApplicationDeactivatedEvent()
        if raw.type == 4:
            return ApplicationQuitRequestedEvent(_event_request.EventRequest._borrowed(raw.data.quit_requested.request))
        if raw.type == 5:
            data = raw.data.system_brightness_changed
            return ApplicationSystemBrightnessChangedEvent(_rt.to_enum(_window.Brightness, data.brightness))
        if raw.type == 6:
            return ApplicationSecondInstanceEvent(
                _rt.read_str_list(raw.data.second_instance.arguments),
                _rt.decode(raw.data.second_instance.working_directory),
            )
        if raw.type == 7:
            return ApplicationReopenedEvent(bool(raw.data.reopened.has_visible_windows))
        if raw.type == 8:
            data = raw.data.system_shutdown
            return ApplicationSystemShutdownEvent(_rt.to_enum(SystemShutdownReason, data.shutdown_reason))
        if raw.type == 9:
            data = raw.data.system_session_changed
            return ApplicationSystemSessionChangedEvent(
                _rt.to_enum(SystemSessionChangeReason, data.session_change_reason),
                data.session_id,
            )
        if raw.type == 10:
            data = raw.data.running_application_launched
            return RunningApplicationLaunchedEvent(RunningApplication._borrowed(data.application))
        if raw.type == 11:
            data = raw.data.running_application_terminated
            return RunningApplicationTerminatedEvent(RunningApplication._borrowed(data.application))
        if raw.type == 12:
            data = raw.data.lifecycle_phase_changed
            return ApplicationLifecyclePhaseChangedEvent(_rt.to_enum(ApplicationLifecyclePhase, data.phase))
        if raw.type == 13:
            return ApplicationMemoryWarningEvent(_rt.to_enum(MemoryPressureLevel, raw.data.memory_warning.level))
        if raw.type == 14:
            return ApplicationLocaleChangedEvent(_rt.decode(raw.data.locale_changed.locale))
        return None


@dataclass(frozen=True)
class ApplicationStartedEvent(ApplicationEvent):
    pass


@dataclass(frozen=True)
class ApplicationExitingEvent(ApplicationEvent):
    exit_code: int


@dataclass(frozen=True)
class ApplicationActivatedEvent(ApplicationEvent):
    pass


@dataclass(frozen=True)
class ApplicationDeactivatedEvent(ApplicationEvent):
    pass


@dataclass(frozen=True)
class ApplicationQuitRequestedEvent(ApplicationEvent):
    request: _event_request.EventRequest | None


@dataclass(frozen=True)
class ApplicationSystemBrightnessChangedEvent(ApplicationEvent):
    brightness: _window.Brightness


@dataclass(frozen=True)
class ApplicationSecondInstanceEvent(ApplicationEvent):
    arguments: list[str]
    working_directory: str


@dataclass(frozen=True)
class ApplicationReopenedEvent(ApplicationEvent):
    has_visible_windows: bool


@dataclass(frozen=True)
class ApplicationSystemShutdownEvent(ApplicationEvent):
    shutdown_reason: SystemShutdownReason


@dataclass(frozen=True)
class ApplicationSystemSessionChangedEvent(ApplicationEvent):
    session_change_reason: SystemSessionChangeReason
    session_id: int


@dataclass(frozen=True)
class RunningApplicationLaunchedEvent(ApplicationEvent):
    application: RunningApplication | None


@dataclass(frozen=True)
class RunningApplicationTerminatedEvent(ApplicationEvent):
    application: RunningApplication | None


@dataclass(frozen=True)
class ApplicationLifecyclePhaseChangedEvent(ApplicationEvent):
    phase: ApplicationLifecyclePhase


@dataclass(frozen=True)
class ApplicationMemoryWarningEvent(ApplicationEvent):
    level: MemoryPressureLevel


@dataclass(frozen=True)
class ApplicationLocaleChangedEvent(ApplicationEvent):
    locale: str


class RunningApplication(_rt.NativeObject):
    """Owned reference to a native RunningApplication.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_running_application_free)

    @property
    def process_id(self) -> int:
        raw = _C.native_running_application_get_process_id(self._handle)
        return raw

    @property
    def identifier(self) -> str:
        raw = _C.native_running_application_get_identifier(self._handle)
        return _rt.take_str(raw)

    @property
    def name(self) -> str:
        raw = _C.native_running_application_get_name(self._handle)
        return _rt.take_str(raw)

    @property
    def icon(self) -> _image.Image | None:
        raw = _C.native_running_application_get_icon(self._handle)
        return _image.Image._owned(raw)

    @property
    def is_frontmost(self) -> bool:
        raw = _C.native_running_application_is_frontmost(self._handle)
        return raw


class Application:
    """The process-wide Application; every member is static."""

    def __init__(self) -> None:
        raise TypeError("Application is a singleton; call its static methods")

    @staticmethod
    def get_environment_value(name: str) -> str | None:
        raw = _C.native_application_get_environment_value(_rt.encode(name))
        return _rt.take_optional_str(raw)

    @staticmethod
    def set_identifier(identifier: str) -> bool:
        if "\x00" in identifier or any(0xD800 <= ord(ch) <= 0xDFFF for ch in identifier):
            return False
        raw = _C.native_application_set_identifier(_rt.encode(identifier))
        return raw

    @staticmethod
    def get_identifier() -> str:
        raw = _C.native_application_get_identifier()
        return _rt.take_str(raw)

    @staticmethod
    def run(window: _window.Window | None = None) -> int:
        """Runs the platform event loop until `quit()`; returns the exit code.

        Blocks the calling thread, which must be the main thread. With `window`,
        it is shown and made the primary window. See `run_async()` to keep an
        asyncio loop running alongside.
        """
        return _rt.run_event_loop(window)

    @staticmethod
    async def run_async(window: _window.Window | None = None) -> int:
        """Pumps the platform event loop from the running asyncio loop until
        `quit()`; resolves with the exit code.

        Tasks, timers and I/O keep running while windows are up. Must be awaited
        on the main thread.
        """
        return await _rt.run_event_loop_async(window)

    @staticmethod
    def quit(exit_code: int = 0) -> None:
        """Requests exit of the loop started by `run()` or `run_async()`.

        Returns after requesting confirmation. A quit-request listener may
        cancel, or defer with an owned EventDecision while awaiting asyncio
        work. Once all decisions accept, the loop returns `exit_code`.
        """
        _rt.quit_event_loop(exit_code)

    @staticmethod
    def is_running() -> bool:
        raw = _C.native_application_is_running()
        return raw

    @staticmethod
    def is_single_instance() -> bool:
        raw = _C.native_application_is_single_instance()
        return raw

    @staticmethod
    def request_single_instance_lock(identifier: str, arguments: list[str]) -> bool:
        raw = _C.native_application_request_single_instance_lock(_rt.encode(identifier), _rt.str_list(arguments))
        return raw

    @staticmethod
    def has_single_instance_lock() -> bool:
        raw = _C.native_application_has_single_instance_lock()
        return raw

    @staticmethod
    def release_single_instance_lock() -> None:
        _C.native_application_release_single_instance_lock()

    @staticmethod
    def show() -> bool:
        raw = _C.native_application_show()
        return raw

    @staticmethod
    def hide() -> bool:
        raw = _C.native_application_hide()
        return raw

    @staticmethod
    def is_visible() -> bool:
        raw = _C.native_application_is_visible()
        return raw

    @staticmethod
    def set_icon(icon_path: str) -> bool:
        raw = _C.native_application_set_icon(_rt.encode(icon_path))
        return raw

    @staticmethod
    def set_icon_image(image: _image.Image | None) -> bool:
        raw = _C.native_application_set_icon_image(_rt.handle_of(image))
        return raw

    @staticmethod
    def reset_icon() -> bool:
        raw = _C.native_application_reset_icon()
        return raw

    @staticmethod
    def set_terminate_after_last_window_closed(is_enabled: bool) -> bool:
        raw = _C.native_application_set_terminate_after_last_window_closed(is_enabled)
        return raw

    @staticmethod
    def should_terminate_after_last_window_closed() -> bool:
        raw = _C.native_application_should_terminate_after_last_window_closed()
        return raw

    @staticmethod
    def is_active() -> bool:
        raw = _C.native_application_is_active()
        return raw

    @staticmethod
    def get_lifecycle_phase() -> ApplicationLifecyclePhase:
        raw = _C.native_application_get_lifecycle_phase()
        return _rt.to_enum(ApplicationLifecyclePhase, raw)

    @staticmethod
    def deactivate() -> bool:
        raw = _C.native_application_deactivate()
        return raw

    @staticmethod
    def set_dock_icon_visible(visible: bool) -> bool:
        raw = _C.native_application_set_dock_icon_visible(visible)
        return raw

    @staticmethod
    def set_progress_bar(progress: float) -> bool:
        raw = _C.native_application_set_progress_bar(progress)
        return raw

    @staticmethod
    def set_badge_label(label: str) -> bool:
        raw = _C.native_application_set_badge_label(_rt.encode(label))
        return raw

    @staticmethod
    def get_badge_label() -> str:
        raw = _C.native_application_get_badge_label()
        return _rt.take_str(raw)

    @staticmethod
    def set_brightness(brightness: _window.Brightness) -> bool:
        raw = _C.native_application_set_brightness(int(brightness))
        return raw

    @staticmethod
    def get_system_brightness() -> _window.Brightness:
        raw = _C.native_application_get_system_brightness()
        return _rt.to_enum(_window.Brightness, raw)

    @staticmethod
    def get_system_locale() -> str:
        raw = _C.native_application_get_system_locale()
        return _rt.take_str(raw)

    @staticmethod
    def get_preferred_languages() -> list[str]:
        raw = _C.native_application_get_preferred_languages()
        return _rt.take_str_list(raw)

    @staticmethod
    def set_menu_bar(menu: _menu.Menu | None) -> bool:
        raw = _C.native_application_set_menu_bar(_rt.handle_of(menu))
        return raw

    @staticmethod
    def get_primary_window() -> _window.Window | None:
        raw = _C.native_application_get_primary_window()
        return _window.Window._owned(raw)

    @staticmethod
    def set_primary_window(window: _window.Window | None) -> None:
        _C.native_application_set_primary_window(_rt.handle_of(window))

    @staticmethod
    def get_all_windows() -> list[_window.Window]:
        raw = _C.native_application_get_all_windows()
        return _rt.take_handles(raw, raw.windows, _window.Window, _C.native_window_list_release)

    @staticmethod
    def get_frontmost_application() -> FrontmostApplication:
        raw = _C.native_application_get_frontmost_application()
        value = FrontmostApplication._from_c(raw)
        _C.native_frontmost_application_free(_rt.byref(raw))
        return value

    @staticmethod
    def get_running_applications() -> list[RunningApplication]:
        raw = _C.native_application_get_running_applications()
        return _rt.take_handles(
            raw,
            raw.running_applications,
            RunningApplication,
            _C.native_running_application_list_release,
        )

    @staticmethod
    def resolve_app_metadata(identifier_or_path: str) -> ApplicationMetadata:
        raw = _C.native_application_resolve_app_metadata(_rt.encode(identifier_or_path))
        value = ApplicationMetadata._from_c(raw)
        _C.native_application_metadata_free(_rt.byref(raw))
        return value

    @staticmethod
    def set_log_level(level: LogLevel) -> None:
        _C.native_application_set_log_level(int(level))

    @staticmethod
    def get_log_level() -> LogLevel:
        raw = _C.native_application_get_log_level()
        return _rt.to_enum(LogLevel, raw)

    @staticmethod
    def set_log_file(path: str) -> bool:
        raw = _C.native_application_set_log_file(_rt.encode(path))
        return raw

    @staticmethod
    def get_log_file() -> str:
        raw = _C.native_application_get_log_file()
        return _rt.take_str(raw)

    @staticmethod
    def add_listener(callback: Callable[[ApplicationEvent], None]) -> int:
        """Calls `callback` with every ApplicationEvent this Application emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = ApplicationEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(_C.native_application_add_listener, _C.native_application_event_callback_t, trampoline)

    @staticmethod
    def remove_listener(listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_application_remove_listener, listener_id)
