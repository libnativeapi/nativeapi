// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_enum!(NetworkConnectivity, cnativeapi::native_network_connectivity_t, Unknown, Unknown => NATIVE_NETWORK_CONNECTIVITY_UNKNOWN = 0, None => NATIVE_NETWORK_CONNECTIVITY_NONE = 1, Local => NATIVE_NETWORK_CONNECTIVITY_LOCAL = 2, Validated => NATIVE_NETWORK_CONNECTIVITY_VALIDATED = 3);

define_enum!(NetworkTransport, cnativeapi::native_network_transport_t, None, None => NATIVE_NETWORK_TRANSPORT_NONE = 0, Wifi => NATIVE_NETWORK_TRANSPORT_WIFI = 1, Cellular => NATIVE_NETWORK_TRANSPORT_CELLULAR = 2, Ethernet => NATIVE_NETWORK_TRANSPORT_ETHERNET = 3, Vpn => NATIVE_NETWORK_TRANSPORT_VPN = 4, Bluetooth => NATIVE_NETWORK_TRANSPORT_BLUETOOTH = 5, Loopback => NATIVE_NETWORK_TRANSPORT_LOOPBACK = 6, Other => NATIVE_NETWORK_TRANSPORT_OTHER = 7);

define_enum!(CellularGeneration, cnativeapi::native_cellular_generation_t, Unknown, Unknown => NATIVE_CELLULAR_GENERATION_UNKNOWN = 0, Gen2G => NATIVE_CELLULAR_GENERATION_GEN2_G = 1, Gen3G => NATIVE_CELLULAR_GENERATION_GEN3_G = 2, Gen4G => NATIVE_CELLULAR_GENERATION_GEN4_G = 3, Gen5G => NATIVE_CELLULAR_GENERATION_GEN5_G = 4);

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct NetworkState {
    pub connectivity: NetworkConnectivity,
    pub primary_transport: NetworkTransport,
    pub cellular_generation: CellularGeneration,
    pub is_online: bool,
    pub is_metered: bool,
    pub is_constrained: bool,
    pub is_vpn_active: bool,
}

impl NetworkState {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_network_state_t) -> Self {
        Self {
            connectivity: NetworkConnectivity::from_raw(raw.connectivity),
            primary_transport: NetworkTransport::from_raw(raw.primary_transport),
            cellular_generation: CellularGeneration::from_raw(raw.cellular_generation),
            is_online: raw.is_online,
            is_metered: raw.is_metered,
            is_constrained: raw.is_constrained,
            is_vpn_active: raw.is_vpn_active,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfNetworkState {
        let mut raw = cnativeapi::native_network_state_t::default();
        raw.connectivity = self.connectivity.to_raw();
        raw.primary_transport = self.primary_transport.to_raw();
        raw.cellular_generation = self.cellular_generation.to_raw();
        raw.is_online = self.is_online;
        raw.is_metered = self.is_metered;
        raw.is_constrained = self.is_constrained;
        raw.is_vpn_active = self.is_vpn_active;
        RawOfNetworkState { raw, _owned: () }
    }
}

/// `NetworkState` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfNetworkState {
    pub(crate) raw: cnativeapi::native_network_state_t,
    _owned: (),
}

/// One `NetworkEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum NetworkEvent {
    Changed { state: NetworkState },
}

impl NetworkEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_network_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_NETWORK_EVENT_TYPE_CHANGED => Self::Changed { state: NetworkState::from_raw(&raw.data.changed.state) },
            _ => return None,
        })
    }
}

pub struct NetworkMonitor;

impl NetworkMonitor {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_network_monitor_is_supported()
        }
    }

    pub fn get_state() -> NetworkState {
        unsafe {
            let raw = cnativeapi::native_network_monitor_get_state();
            NetworkState::from_raw(&raw)
        }
    }

    pub fn get_active_transports() -> Vec<NetworkTransport> {
        unsafe {
            let mut list = cnativeapi::native_network_monitor_get_active_transports();
            let mut items = Vec::new();
            if !list.values.is_null() {
                for index in 0..list.count as isize {
                    items.push(NetworkTransport::from_raw(*list.values.offset(index)));
                }
            }
            cnativeapi::native_network_transport_list_free(&mut list);
            items
        }
    }

    pub fn is_online() -> bool {
        unsafe {
            cnativeapi::native_network_monitor_is_online()
        }
    }

    pub fn is_metered() -> bool {
        unsafe {
            cnativeapi::native_network_monitor_is_metered()
        }
    }

    pub fn is_constrained() -> bool {
        unsafe {
            cnativeapi::native_network_monitor_is_constrained()
        }
    }

    /// Registers `callback` for every `NetworkEvent` this `NetworkMonitor` emits.
    pub fn add_listener(callback: impl Fn(&NetworkEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_network_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&NetworkEvent) + Send + Sync>); if let Some(ev) = NetworkEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&NetworkEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_network_monitor_add_listener(Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&NetworkEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_network_monitor_remove_listener(listener_id) } }

}

