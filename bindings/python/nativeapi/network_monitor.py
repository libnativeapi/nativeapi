# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from network_monitor.h."""

from __future__ import annotations

import enum
from collections.abc import Callable
from dataclasses import dataclass, field

from . import _capi as _C
from . import _runtime as _rt


class NetworkConnectivity(enum.IntEnum):
    UNKNOWN = 0
    NONE = 1
    LOCAL = 2
    VALIDATED = 3


class NetworkTransport(enum.IntEnum):
    NONE = 0
    WIFI = 1
    CELLULAR = 2
    ETHERNET = 3
    VPN = 4
    BLUETOOTH = 5
    LOOPBACK = 6
    OTHER = 7


class CellularGeneration(enum.IntEnum):
    UNKNOWN = 0
    GEN2_G = 1
    GEN3_G = 2
    GEN4_G = 3
    GEN5_G = 4


@dataclass
class NetworkState:
    connectivity: NetworkConnectivity = (
        field(default_factory=lambda: NetworkConnectivity.UNKNOWN)
    )
    primary_transport: NetworkTransport = (
        field(default_factory=lambda: NetworkTransport.NONE)
    )
    cellular_generation: CellularGeneration = (
        field(default_factory=lambda: CellularGeneration.UNKNOWN)
    )
    is_online: bool = False
    is_metered: bool = False
    is_constrained: bool = False
    is_vpn_active: bool = False

    @classmethod
    def _from_c(cls, raw: _C.native_network_state_t) -> NetworkState:
        return cls(
            _rt.to_enum(NetworkConnectivity, raw.connectivity),
            _rt.to_enum(NetworkTransport, raw.primary_transport),
            _rt.to_enum(CellularGeneration, raw.cellular_generation),
            bool(raw.is_online),
            bool(raw.is_metered),
            bool(raw.is_constrained),
            bool(raw.is_vpn_active),
        )

    def _to_c(self) -> _C.native_network_state_t:
        raw = _C.native_network_state_t()
        raw.connectivity = int(self.connectivity)
        raw.primary_transport = int(self.primary_transport)
        raw.cellular_generation = int(self.cellular_generation)
        raw.is_online = self.is_online
        raw.is_metered = self.is_metered
        raw.is_constrained = self.is_constrained
        raw.is_vpn_active = self.is_vpn_active
        return raw


@dataclass(frozen=True)
class NetworkEvent:
    """Base of every NetworkEvent; listeners receive one of its subclasses."""

    @staticmethod
    def _from_c(raw: _C.native_network_event_t) -> NetworkEvent | None:
        if raw.type == 0:
            return NetworkChangedEvent(NetworkState._from_c(raw.data.changed.state))
        return None


@dataclass(frozen=True)
class NetworkChangedEvent(NetworkEvent):
    state: NetworkState


class NetworkMonitor:
    """The process-wide NetworkMonitor; every member is static."""

    def __init__(self) -> None:
        raise TypeError("NetworkMonitor is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_network_monitor_is_supported()
        return raw

    @staticmethod
    def get_state() -> NetworkState:
        raw = _C.native_network_monitor_get_state()
        return NetworkState._from_c(raw)

    @staticmethod
    def get_active_transports() -> list[NetworkTransport]:
        raw = _C.native_network_monitor_get_active_transports()
        return _rt.take_enum_list(raw, NetworkTransport, _C.native_network_transport_list_free)

    @staticmethod
    def is_online() -> bool:
        raw = _C.native_network_monitor_is_online()
        return raw

    @staticmethod
    def is_metered() -> bool:
        raw = _C.native_network_monitor_is_metered()
        return raw

    @staticmethod
    def is_constrained() -> bool:
        raw = _C.native_network_monitor_is_constrained()
        return raw

    @staticmethod
    def add_listener(callback: Callable[[NetworkEvent], None]) -> int:
        """Calls `callback` with every NetworkEvent this NetworkMonitor emits.

        Callbacks run synchronously; coroutine callbacks are not accepted.
        Use an owned EventDecision for asynchronous request confirmation.
        Returns the listener id for `remove_listener()`.
        """

        def trampoline(raw, _user_data):
            if not raw:
                return
            event = NetworkEvent._from_c(raw.contents)
            if event is not None:
                _rt.deliver_event(callback, event)

        return _rt.add_listener(_C.native_network_monitor_add_listener, _C.native_network_event_callback_t, trampoline)

    @staticmethod
    def remove_listener(listener_id: int) -> bool:
        """Unregisters a listener. Returns False if unknown."""
        return _rt.remove_listener(_C.native_network_monitor_remove_listener, listener_id)
