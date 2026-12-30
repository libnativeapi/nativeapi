# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from contact_picker.h."""

from __future__ import annotations

import enum
from collections.abc import Callable

from . import _capi as _C
from . import _runtime as _rt


class ContactPickStatus(enum.IntEnum):
    OK = 0
    CANCELLED = 1
    FAILED = 2
    UNSUPPORTED = 3


class PickedContact(_rt.NativeObject):
    """Owned reference to a native PickedContact.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_picked_contact_free)

    @property
    def identifier(self) -> str:
        raw = _C.native_picked_contact_get_identifier(self._handle)
        return _rt.take_str(raw)

    @property
    def display_name(self) -> str:
        raw = _C.native_picked_contact_get_display_name(self._handle)
        return _rt.take_str(raw)

    @property
    def phone_numbers(self) -> list[str]:
        raw = _C.native_picked_contact_get_phone_numbers(self._handle)
        return _rt.take_str_list(raw)

    @property
    def emails(self) -> list[str]:
        raw = _C.native_picked_contact_get_emails(self._handle)
        return _rt.take_str_list(raw)


class ContactPickSession(_rt.NativeObject):
    """Owned reference to a native ContactPickSession.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_contact_pick_session_free)

    @property
    def status(self) -> ContactPickStatus:
        raw = _C.native_contact_pick_session_get_status(self._handle)
        return _rt.to_enum(ContactPickStatus, raw)

    @property
    def error_message(self) -> str:
        raw = _C.native_contact_pick_session_get_error_message(self._handle)
        return _rt.take_str(raw)

    @property
    def contacts(self) -> list[PickedContact]:
        raw = _C.native_contact_pick_session_get_contacts(self._handle)
        return _rt.take_handles(raw, raw.picked_contacts, PickedContact, _C.native_picked_contact_list_release)


class ContactPicker:
    """The process-wide ContactPicker; every member is static."""

    def __init__(self) -> None:
        raise TypeError("ContactPicker is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_contact_picker_is_supported()
        return raw

    @staticmethod
    def pick_contacts(
        allow_multiple: bool,
        callback: Callable[[ContactPickSession | None], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_contact_pick_session_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    ContactPickSession._owned(_rt.retain_handle(a0))
                ),
            ),
        )
        _C.native_contact_picker_pick_contacts(
            allow_multiple,
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
