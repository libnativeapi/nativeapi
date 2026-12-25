# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from biometric_auth.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt

BiometricAuthRequestId = int


class BiometricType(enum.IntEnum):
    NONE = 0
    FINGERPRINT = 1
    FACE = 2
    IRIS = 3
    OPTIC = 4


class BiometricAvailability(enum.IntEnum):
    UNKNOWN = 0
    AVAILABLE = 1
    NO_HARDWARE = 2
    HARDWARE_UNAVAILABLE = 3
    NOT_ENROLLED = 4
    PASSCODE_NOT_SET = 5
    SECURITY_UPDATE_REQUIRED = 6


class BiometricAuthStatus(enum.IntEnum):
    AUTHENTICATED = 0
    USER_CANCELED = 1
    SYSTEM_CANCELED = 2
    FALLBACK_REQUESTED = 3
    NOT_AVAILABLE = 4
    NOT_ENROLLED = 5
    PASSCODE_NOT_SET = 6
    LOCKOUT = 7
    LOCKOUT_PERMANENT = 8
    FAILED = 9


@dataclass
class BiometricAuthOptions:
    title: str | None = None
    subtitle: str | None = None
    fallback_button_title: str | None = None
    allow_device_credential: bool = False
    is_confirmation_required: bool = False

    @classmethod
    def _from_c(cls, raw: _C.native_biometric_auth_options_t) -> BiometricAuthOptions:
        return cls(
            None if raw.title is None else _rt.decode(raw.title),
            None if raw.subtitle is None else _rt.decode(raw.subtitle),
            None if raw.fallback_button_title is None else _rt.decode(raw.fallback_button_title),
            bool(raw.allow_device_credential),
            bool(raw.is_confirmation_required),
        )

    def _to_c(self) -> _C.native_biometric_auth_options_t:
        raw = _C.native_biometric_auth_options_t()
        raw.title = _rt.encode_optional(self.title)
        raw.subtitle = _rt.encode_optional(self.subtitle)
        raw.fallback_button_title = _rt.encode_optional(self.fallback_button_title)
        raw.allow_device_credential = self.allow_device_credential
        raw.is_confirmation_required = self.is_confirmation_required
        return raw


@dataclass
class BiometricAuthResult:
    status: BiometricAuthStatus = (
        field(default_factory=lambda: BiometricAuthStatus.AUTHENTICATED)
    )
    is_authenticated: bool = False
    error_message: str = ""

    @classmethod
    def _from_c(cls, raw: _C.native_biometric_auth_result_t) -> BiometricAuthResult:
        return cls(
            _rt.to_enum(BiometricAuthStatus, raw.status),
            bool(raw.is_authenticated),
            _rt.decode(raw.error_message),
        )

    def _to_c(self) -> _C.native_biometric_auth_result_t:
        raw = _C.native_biometric_auth_result_t()
        raw.status = int(self.status)
        raw.is_authenticated = self.is_authenticated
        raw.error_message = _rt.encode(self.error_message)
        return raw


class BiometricAuth:
    """The process-wide BiometricAuth; every member is static."""

    def __init__(self) -> None:
        raise TypeError("BiometricAuth is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_biometric_auth_is_supported()
        return raw

    @staticmethod
    def get_availability() -> BiometricAvailability:
        raw = _C.native_biometric_auth_get_availability()
        return _rt.to_enum(BiometricAvailability, raw)

    @staticmethod
    def is_device_credential_available() -> bool:
        raw = _C.native_biometric_auth_is_device_credential_available()
        return raw

    @staticmethod
    def get_available_types() -> list[BiometricType]:
        raw = _C.native_biometric_auth_get_available_types()
        return _rt.take_enum_list(raw, BiometricType, _C.native_biometric_type_list_free)

    @staticmethod
    def authenticate(
        reason: str,
        options: BiometricAuthOptions,
        callback: Callable[[BiometricAuthResult], None],
    ) -> BiometricAuthRequestId:
        native_callback = _rt.make_callback(
            _C.native_callback_biometric_auth_result_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    (BiometricAuthResult._from_c(a0.contents) if a0 else BiometricAuthResult())
                ),
            ),
        )
        raw = _C.native_biometric_auth_authenticate(
            _rt.encode(reason),
            options._to_c(),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
        return raw

    @staticmethod
    def cancel_authentication(request_id: BiometricAuthRequestId) -> bool:
        raw = _C.native_biometric_auth_cancel_authentication(request_id)
        return raw

    @staticmethod
    def is_authentication_pending(request_id: BiometricAuthRequestId) -> bool:
        raw = _C.native_biometric_auth_is_authentication_pending(request_id)
        return raw
