# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from nfc.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt


class NfcTnfType(enum.IntEnum):
    EMPTY = 0
    WELL_KNOWN = 1
    MIME_MEDIA = 2
    ABSOLUTE_URI = 3
    EXTERNAL = 4
    UNKNOWN = 5
    UNCHANGED = 6


class NfcSessionStopReason(enum.IntEnum):
    USER_CANCELLED = 0
    COMPLETED = 1
    TIMEOUT = 2
    SYSTEM_ERROR = 3
    UNSUPPORTED = 4


@dataclass
class NfcNdefRecord:
    tnf: NfcTnfType = field(default_factory=lambda: NfcTnfType.EMPTY)
    type_base64: str = ""
    id_base64: str = ""
    payload_base64: str = ""
    decoded_text_or_uri: str = ""

    @classmethod
    def _from_c(cls, raw: _C.native_nfc_ndef_record_t) -> NfcNdefRecord:
        return cls(
            _rt.to_enum(NfcTnfType, raw.tnf),
            _rt.decode(raw.type_base64),
            _rt.decode(raw.id_base64),
            _rt.decode(raw.payload_base64),
            _rt.decode(raw.decoded_text_or_uri),
        )

    def _to_c(self) -> _C.native_nfc_ndef_record_t:
        raw = _C.native_nfc_ndef_record_t()
        raw.tnf = int(self.tnf)
        raw.type_base64 = _rt.encode(self.type_base64)
        raw.id_base64 = _rt.encode(self.id_base64)
        raw.payload_base64 = _rt.encode(self.payload_base64)
        raw.decoded_text_or_uri = _rt.encode(self.decoded_text_or_uri)
        return raw


@dataclass(frozen=True)
class NfcEvent:
    """Base of every NfcEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_nfc_event_t) -> NfcEvent | None:
        if raw.type == 0:
            return NfcTagDiscoveredEvent(NfcTag._borrowed(raw.data.tag_discovered.tag))
        if raw.type == 1:
            return NfcSessionStoppedEvent(
                _rt.to_enum(NfcSessionStopReason, raw.data.session_stopped.reason),
                _rt.decode(raw.data.session_stopped.message),
            )
        return None


@dataclass(frozen=True)
class NfcTagDiscoveredEvent(NfcEvent):
    tag: NfcTag | None


@dataclass(frozen=True)
class NfcSessionStoppedEvent(NfcEvent):
    reason: NfcSessionStopReason
    message: str


class NfcTag(_rt.NativeObject):
    """Owned reference to a native NfcTag.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_nfc_tag_free)

    @property
    def identifier_hex(self) -> str:
        raw = _C.native_nfc_tag_get_identifier_hex(self._handle)
        return _rt.take_str(raw)

    @property
    def is_writable(self) -> bool:
        raw = _C.native_nfc_tag_is_writable(self._handle)
        return raw

    @property
    def max_capacity_bytes(self) -> int:
        raw = _C.native_nfc_tag_get_max_capacity_bytes(self._handle)
        return raw

    @property
    def record_count(self) -> int:
        raw = _C.native_nfc_tag_get_record_count(self._handle)
        return raw

    def get_record_at(self, index: int) -> NfcNdefRecord:
        raw = _C.native_nfc_tag_get_record_at(self._handle, index)
        value = NfcNdefRecord._from_c(raw)
        _C.native_nfc_ndef_record_free(_rt.byref(raw))
        return value

    def write_ndef(
        self,
        records: list[NfcNdefRecord],
        callback: Callable[[bool], None],
    ) -> None:
        native_records = (
            (_C.native_nfc_ndef_record_t * len(records))(
                *(item._to_c() for item in records)
            )
            if records
            else None
        )
        native_callback = _rt.make_callback(_C.native_bool_callback_t, lambda a0, _user_data: callback(bool(a0)))
        _C.native_nfc_tag_write_ndef(
            self._handle,
            native_records,
            len(records),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )


class NfcManager:
    """The process-wide NfcManager; every member is static."""

    def __init__(self) -> None:
        raise TypeError("NfcManager is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_nfc_manager_is_supported()
        return raw

    @staticmethod
    def is_ndef_write_supported() -> bool:
        raw = _C.native_nfc_manager_is_ndef_write_supported()
        return raw

    @staticmethod
    def is_enabled() -> bool:
        raw = _C.native_nfc_manager_is_enabled()
        return raw

    @staticmethod
    def start_tag_session(
        alert_message: str,
        invalidate_after_first_read: bool,
    ) -> bool:
        raw = _C.native_nfc_manager_start_tag_session(_rt.encode(alert_message), invalidate_after_first_read)
        return raw

    @staticmethod
    def set_session_alert_message(alert_message: str) -> None:
        _C.native_nfc_manager_set_session_alert_message(_rt.encode(alert_message))

    @staticmethod
    def stop_tag_session() -> None:
        _C.native_nfc_manager_stop_tag_session()

    @staticmethod
    def is_session_active() -> bool:
        raw = _C.native_nfc_manager_is_session_active()
        return raw

    @staticmethod
    def add_listener(callback: Callable[[NfcEvent], None]) -> int:
        """Calls `callback` with every NfcEvent this NfcManager emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = NfcEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(_C.native_nfc_manager_add_listener, _C.native_nfc_event_callback_t, trampoline)

    @staticmethod
    def remove_listener(listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_nfc_manager_remove_listener, listener_id)
