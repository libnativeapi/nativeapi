# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from location_manager.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt

LocationRequestId = int


class LocationAccuracy(enum.IntEnum):
    REDUCED = 0
    HUNDRED_METERS = 1
    TEN_METERS = 2
    BEST = 3
    BEST_FOR_NAVIGATION = 4


class LocationStatus(enum.IntEnum):
    OK = 0
    CANCELLED = 1
    PERMISSION_DENIED = 2
    SERVICE_DISABLED = 3
    TIMEOUT = 4
    NETWORK_ERROR = 5
    FAILED = 6
    UNSUPPORTED = 7


@dataclass
class LocationOptions:
    accuracy: LocationAccuracy = field(default_factory=lambda: LocationAccuracy.REDUCED)
    distance_filter_meters: float = 0.0
    interval_ms: int = 0
    timeout_ms: int = 0
    allow_background: bool = False

    @classmethod
    def _from_c(cls, raw: _C.native_location_options_t) -> LocationOptions:
        return cls(
            _rt.to_enum(LocationAccuracy, raw.accuracy),
            raw.distance_filter_meters,
            raw.interval_ms,
            raw.timeout_ms,
            bool(raw.allow_background),
        )

    def _to_c(self) -> _C.native_location_options_t:
        raw = _C.native_location_options_t()
        raw.accuracy = int(self.accuracy)
        raw.distance_filter_meters = self.distance_filter_meters
        raw.interval_ms = self.interval_ms
        raw.timeout_ms = self.timeout_ms
        raw.allow_background = self.allow_background
        return raw


@dataclass
class Location:
    latitude: float = 0.0
    longitude: float = 0.0
    altitude: float = 0.0
    horizontal_accuracy: float = 0.0
    vertical_accuracy: float = 0.0
    speed_mps: float = 0.0
    course_degrees: float = 0.0
    timestamp_ms: int = 0
    is_mock: bool = False

    @classmethod
    def _from_c(cls, raw: _C.native_location_t) -> Location:
        return cls(
            raw.latitude,
            raw.longitude,
            raw.altitude,
            raw.horizontal_accuracy,
            raw.vertical_accuracy,
            raw.speed_mps,
            raw.course_degrees,
            raw.timestamp_ms,
            bool(raw.is_mock),
        )

    def _to_c(self) -> _C.native_location_t:
        raw = _C.native_location_t()
        raw.latitude = self.latitude
        raw.longitude = self.longitude
        raw.altitude = self.altitude
        raw.horizontal_accuracy = self.horizontal_accuracy
        raw.vertical_accuracy = self.vertical_accuracy
        raw.speed_mps = self.speed_mps
        raw.course_degrees = self.course_degrees
        raw.timestamp_ms = self.timestamp_ms
        raw.is_mock = self.is_mock
        return raw


@dataclass
class LocationQueryResult:
    status: LocationStatus = field(default_factory=lambda: LocationStatus.OK)
    location: Location = field(default_factory=lambda: Location())
    error_message: str = ""

    @classmethod
    def _from_c(cls, raw: _C.native_location_query_result_t) -> LocationQueryResult:
        return cls(
            _rt.to_enum(LocationStatus, raw.status),
            Location._from_c(raw.location),
            _rt.decode(raw.error_message),
        )

    def _to_c(self) -> _C.native_location_query_result_t:
        raw = _C.native_location_query_result_t()
        kept: list[object] = []
        raw.status = int(self.status)
        _location_buf = self.location._to_c()
        kept.append(_location_buf)
        raw.location = _location_buf
        raw.error_message = _rt.encode(self.error_message)
        raw._keep = kept
        return raw


@dataclass(frozen=True)
class LocationEvent:
    """Base of every LocationEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_location_event_t) -> LocationEvent | None:
        if raw.type == 0:
            return LocationUpdatedEvent(Location._from_c(raw.data.updated.location))
        if raw.type == 1:
            return LocationFailedEvent(
                _rt.to_enum(LocationStatus, raw.data.failed.status),
                _rt.decode(raw.data.failed.message),
            )
        return None


@dataclass(frozen=True)
class LocationUpdatedEvent(LocationEvent):
    location: Location


@dataclass(frozen=True)
class LocationFailedEvent(LocationEvent):
    status: LocationStatus
    message: str


class GeoPlace(_rt.NativeObject):
    """Owned reference to a native GeoPlace.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_geo_place_free)

    @property
    def name(self) -> str:
        raw = _C.native_geo_place_get_name(self._handle)
        return _rt.take_str(raw)

    @property
    def formatted_address(self) -> str:
        raw = _C.native_geo_place_get_formatted_address(self._handle)
        return _rt.take_str(raw)

    @property
    def country(self) -> str:
        raw = _C.native_geo_place_get_country(self._handle)
        return _rt.take_str(raw)

    @property
    def country_code(self) -> str:
        raw = _C.native_geo_place_get_country_code(self._handle)
        return _rt.take_str(raw)

    @property
    def administrative_area(self) -> str:
        raw = _C.native_geo_place_get_administrative_area(self._handle)
        return _rt.take_str(raw)

    @property
    def locality(self) -> str:
        raw = _C.native_geo_place_get_locality(self._handle)
        return _rt.take_str(raw)

    @property
    def sub_locality(self) -> str:
        raw = _C.native_geo_place_get_sub_locality(self._handle)
        return _rt.take_str(raw)

    @property
    def thoroughfare(self) -> str:
        raw = _C.native_geo_place_get_thoroughfare(self._handle)
        return _rt.take_str(raw)

    @property
    def postal_code(self) -> str:
        raw = _C.native_geo_place_get_postal_code(self._handle)
        return _rt.take_str(raw)

    @property
    def latitude(self) -> float:
        raw = _C.native_geo_place_get_latitude(self._handle)
        return raw

    @property
    def longitude(self) -> float:
        raw = _C.native_geo_place_get_longitude(self._handle)
        return raw


class GeocodeSession(_rt.NativeObject):
    """Owned reference to a native GeocodeSession.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_geocode_session_free)

    @property
    def status(self) -> LocationStatus:
        raw = _C.native_geocode_session_get_status(self._handle)
        return _rt.to_enum(LocationStatus, raw)

    @property
    def error_message(self) -> str:
        raw = _C.native_geocode_session_get_error_message(self._handle)
        return _rt.take_str(raw)

    @property
    def places(self) -> list[GeoPlace]:
        raw = _C.native_geocode_session_get_places(self._handle)
        return _rt.take_handles(raw, raw.geo_places, GeoPlace, _C.native_geo_place_list_release)


class LocationManager:
    """The process-wide LocationManager; every member is static."""

    def __init__(self) -> None:
        raise TypeError("LocationManager is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_location_manager_is_supported()
        return raw

    @staticmethod
    def is_geocoding_supported() -> bool:
        raw = _C.native_location_manager_is_geocoding_supported()
        return raw

    @staticmethod
    def is_location_service_enabled() -> bool:
        raw = _C.native_location_manager_is_location_service_enabled()
        return raw

    @staticmethod
    def request_single_location(
        options: LocationOptions,
        callback: Callable[[LocationQueryResult], None],
    ) -> LocationRequestId:
        native_callback = _rt.make_callback(
            _C.native_callback_location_query_result_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    LocationQueryResult._from_c(a0.contents) if a0 else LocationQueryResult()
                ),
            ),
        )
        raw = _C.native_location_manager_request_single_location(
            options._to_c(),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
        return raw

    @staticmethod
    def cancel_single_location(request_id: LocationRequestId) -> bool:
        raw = _C.native_location_manager_cancel_single_location(request_id)
        return raw

    @staticmethod
    def is_single_location_pending(request_id: LocationRequestId) -> bool:
        raw = _C.native_location_manager_is_single_location_pending(request_id)
        return raw

    @staticmethod
    def start_updating(options: LocationOptions) -> bool:
        raw = _C.native_location_manager_start_updating(options._to_c())
        return raw

    @staticmethod
    def stop_updating() -> None:
        _C.native_location_manager_stop_updating()

    @staticmethod
    def is_updating() -> bool:
        raw = _C.native_location_manager_is_updating()
        return raw

    @staticmethod
    def reverse_geocode(
        latitude: float,
        longitude: float,
        locale: str,
        callback: Callable[[GeocodeSession | None], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_geocode_session_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    GeocodeSession._owned(_rt.retain_handle(a0))
                ),
            ),
        )
        _C.native_location_manager_reverse_geocode(
            latitude,
            longitude,
            _rt.encode(locale),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def geocode_address(
        address: str,
        locale: str,
        callback: Callable[[GeocodeSession | None], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_geocode_session_payload_t,
            lambda a0, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    GeocodeSession._owned(_rt.retain_handle(a0))
                ),
            ),
        )
        _C.native_location_manager_geocode_address(
            _rt.encode(address),
            _rt.encode(locale),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    @staticmethod
    def add_listener(callback: Callable[[LocationEvent], None]) -> int:
        """Calls `callback` with every LocationEvent this LocationManager emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = LocationEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_location_manager_add_listener,
            _C.native_location_event_callback_t,
            trampoline,
        )

    @staticmethod
    def remove_listener(listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_location_manager_remove_listener, listener_id)
