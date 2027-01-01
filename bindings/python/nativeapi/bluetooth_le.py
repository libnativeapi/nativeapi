# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from bluetooth_le.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass

from . import _capi as _C
from . import _runtime as _rt


class BleAdapterState(enum.IntEnum):
    UNKNOWN = 0
    UNSUPPORTED = 1
    UNAUTHORIZED = 2
    POWERED_OFF = 3
    POWERED_ON = 4


class BleConnectionState(enum.IntEnum):
    DISCONNECTED = 0
    CONNECTING = 1
    CONNECTED = 2
    DISCONNECTING = 3


@dataclass(frozen=True)
class BlePeripheralEvent:
    """Base of every BlePeripheralEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_ble_peripheral_event_t) -> BlePeripheralEvent | None:
        if raw.type == 0:
            data = raw.data.ble_connection_state_changed
            return BleConnectionStateChangedEvent(_rt.to_enum(BleConnectionState, data.state))
        if raw.type == 1:
            return BleCharacteristicChangedEvent(
                _rt.decode(raw.data.ble_characteristic_changed.service_uuid),
                _rt.decode(raw.data.ble_characteristic_changed.characteristic_uuid),
                _rt.decode(raw.data.ble_characteristic_changed.value_base64),
            )
        return None


@dataclass(frozen=True)
class BleConnectionStateChangedEvent(BlePeripheralEvent):
    state: BleConnectionState


@dataclass(frozen=True)
class BleCharacteristicChangedEvent(BlePeripheralEvent):
    service_uuid: str
    characteristic_uuid: str
    value_base64: str


@dataclass(frozen=True)
class BleEvent:
    """Base of every BleEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_ble_event_t) -> BleEvent | None:
        if raw.type == 0:
            return BleStateChangedEvent(_rt.to_enum(BleAdapterState, raw.data.state_changed.state))
        if raw.type == 1:
            return BlePeripheralDiscoveredEvent(
                BlePeripheral._borrowed(raw.data.peripheral_discovered.peripheral),
                raw.data.peripheral_discovered.rssi,
                _rt.read_str_list(raw.data.peripheral_discovered.service_uuids),
            )
        return None


@dataclass(frozen=True)
class BleStateChangedEvent(BleEvent):
    state: BleAdapterState


@dataclass(frozen=True)
class BlePeripheralDiscoveredEvent(BleEvent):
    peripheral: BlePeripheral | None
    rssi: int
    service_uuids: list[str]


class BlePeripheral(_rt.NativeObject):
    """Owned reference to a native BlePeripheral.

    `dispose()` (or `with`) releases it; otherwise it is released when the
    wrapper is garbage collected.
    """

    __slots__ = ()
    _free = staticmethod(_C.native_ble_peripheral_free)

    @property
    def identifier(self) -> str:
        raw = _C.native_ble_peripheral_get_identifier(self._handle)
        return _rt.take_str(raw)

    @property
    def name(self) -> str:
        raw = _C.native_ble_peripheral_get_name(self._handle)
        return _rt.take_str(raw)

    @property
    def rssi(self) -> int:
        raw = _C.native_ble_peripheral_get_rssi(self._handle)
        return raw

    @property
    def connection_state(self) -> BleConnectionState:
        raw = _C.native_ble_peripheral_get_connection_state(self._handle)
        return _rt.to_enum(BleConnectionState, raw)

    @property
    def mtu(self) -> int:
        raw = _C.native_ble_peripheral_get_mtu(self._handle)
        return raw

    def connect(self, callback: Callable[[bool], None]) -> None:
        native_callback = _rt.make_callback(_C.native_bool_callback_t, lambda a0, _user_data: callback(bool(a0)))
        _C.native_ble_peripheral_connect(
            self._handle,
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    def disconnect(self) -> None:
        _C.native_ble_peripheral_disconnect(self._handle)

    def discover_services(self, callback: Callable[[bool, list[str]], None]) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_bool_std_vector_std_string_payload_t,
            lambda a0, a1, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    bool(a0),
                    (_rt.read_str_list(a1.contents) if a1 else [])
                ),
            ),
        )
        _C.native_ble_peripheral_discover_services(
            self._handle,
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
    async def discover_services_async(self) -> list[str]:
        return await _rt.read_async(self.discover_services)

    def discover_characteristics(
        self,
        service_uuid: str,
        callback: Callable[[bool, list[str]], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_bool_std_vector_std_string_payload_t,
            lambda a0, a1, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    bool(a0),
                    (_rt.read_str_list(a1.contents) if a1 else [])
                ),
            ),
        )
        _C.native_ble_peripheral_discover_characteristics(
            self._handle,
            _rt.encode(service_uuid),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    def read_characteristic_base64(
        self,
        service_uuid: str,
        characteristic_uuid: str,
        callback: Callable[[bool, str], None],
    ) -> None:
        native_callback = _rt.make_callback(
            _C.native_callback_bool_std_string_payload_t,
            lambda a0, a1, delivery, _user_data: _rt.deliver_callback(
                delivery,
                lambda: callback(
                    bool(a0),
                    _rt.decode(a1)
                ),
            ),
        )
        _C.native_ble_peripheral_read_characteristic_base64(
            self._handle,
            _rt.encode(service_uuid),
            _rt.encode(characteristic_uuid),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    def write_characteristic_base64(
        self,
        service_uuid: str,
        characteristic_uuid: str,
        value_base64: str,
        with_response: bool,
        callback: Callable[[bool], None],
    ) -> None:
        native_callback = _rt.make_callback(_C.native_bool_callback_t, lambda a0, _user_data: callback(bool(a0)))
        _C.native_ble_peripheral_write_characteristic_base64(
            self._handle,
            _rt.encode(service_uuid),
            _rt.encode(characteristic_uuid),
            _rt.encode(value_base64),
            with_response,
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    def set_characteristic_notification(
        self,
        service_uuid: str,
        characteristic_uuid: str,
        enabled: bool,
        callback: Callable[[bool], None],
    ) -> None:
        native_callback = _rt.make_callback(_C.native_bool_callback_t, lambda a0, _user_data: callback(bool(a0)))
        _C.native_ble_peripheral_set_characteristic_notification(
            self._handle,
            _rt.encode(service_uuid),
            _rt.encode(characteristic_uuid),
            enabled,
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )

    def add_listener(self, callback: Callable[[BlePeripheralEvent], None]) -> int:
        """Calls `callback` with every BlePeripheralEvent this BlePeripheral emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = BlePeripheralEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(
            _C.native_ble_peripheral_add_listener,
            _C.native_ble_peripheral_event_callback_t,
            trampoline,
            self._handle,
        )

    def remove_listener(self, listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_ble_peripheral_remove_listener, listener_id, self._handle)


class BleCentralManager:
    """The process-wide BleCentralManager; every member is static."""

    def __init__(self) -> None:
        raise TypeError("BleCentralManager is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_ble_central_manager_is_supported()
        return raw

    @staticmethod
    def get_state() -> BleAdapterState:
        raw = _C.native_ble_central_manager_get_state()
        return _rt.to_enum(BleAdapterState, raw)

    @staticmethod
    def start_scan(service_uuids: list[str]) -> bool:
        raw = _C.native_ble_central_manager_start_scan(_rt.str_list(service_uuids))
        return raw

    @staticmethod
    def stop_scan() -> None:
        _C.native_ble_central_manager_stop_scan()

    @staticmethod
    def is_scanning() -> bool:
        raw = _C.native_ble_central_manager_is_scanning()
        return raw

    @staticmethod
    def get_peripheral(identifier: str) -> BlePeripheral | None:
        raw = _C.native_ble_central_manager_get_peripheral(_rt.encode(identifier))
        return BlePeripheral._owned(raw)

    @staticmethod
    def get_connected_peripherals() -> list[BlePeripheral]:
        raw = _C.native_ble_central_manager_get_connected_peripherals()
        return _rt.take_handles(raw, raw.ble_peripherals, BlePeripheral, _C.native_ble_peripheral_list_release)

    @staticmethod
    def add_listener(callback: Callable[[BleEvent], None]) -> int:
        """Calls `callback` with every BleEvent this BleCentralManager emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = BleEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(_C.native_ble_central_manager_add_listener, _C.native_ble_event_callback_t, trampoline)

    @staticmethod
    def remove_listener(listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_ble_central_manager_remove_listener, listener_id)
