// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_enum!(BleAdapterState, cnativeapi::native_ble_adapter_state_t, Unknown, Unknown => NATIVE_BLE_ADAPTER_STATE_UNKNOWN = 0, Unsupported => NATIVE_BLE_ADAPTER_STATE_UNSUPPORTED = 1, Unauthorized => NATIVE_BLE_ADAPTER_STATE_UNAUTHORIZED = 2, PoweredOff => NATIVE_BLE_ADAPTER_STATE_POWERED_OFF = 3, PoweredOn => NATIVE_BLE_ADAPTER_STATE_POWERED_ON = 4);

define_enum!(BleConnectionState, cnativeapi::native_ble_connection_state_t, Disconnected, Disconnected => NATIVE_BLE_CONNECTION_STATE_DISCONNECTED = 0, Connecting => NATIVE_BLE_CONNECTION_STATE_CONNECTING = 1, Connected => NATIVE_BLE_CONNECTION_STATE_CONNECTED = 2, Disconnecting => NATIVE_BLE_CONNECTION_STATE_DISCONNECTING = 3);

/// One `BlePeripheralEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum BlePeripheralEvent {
    BleConnectionStateChanged { state: BleConnectionState },
    BleCharacteristicChanged { service_uuid: Option<String>, characteristic_uuid: Option<String>, value_base64: Option<String> },
}

impl BlePeripheralEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_ble_peripheral_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_BLE_PERIPHERAL_EVENT_TYPE_BLE_CONNECTION_STATE_CHANGED => Self::BleConnectionStateChanged { state: BleConnectionState::from_raw(raw.data.ble_connection_state_changed.state) },
            cnativeapi::NATIVE_BLE_PERIPHERAL_EVENT_TYPE_BLE_CHARACTERISTIC_CHANGED => Self::BleCharacteristicChanged { service_uuid: if raw.data.ble_characteristic_changed.service_uuid.is_null() { None } else { Some(CStr::from_ptr(raw.data.ble_characteristic_changed.service_uuid).to_string_lossy().into_owned()) }, characteristic_uuid: if raw.data.ble_characteristic_changed.characteristic_uuid.is_null() { None } else { Some(CStr::from_ptr(raw.data.ble_characteristic_changed.characteristic_uuid).to_string_lossy().into_owned()) }, value_base64: if raw.data.ble_characteristic_changed.value_base64.is_null() { None } else { Some(CStr::from_ptr(raw.data.ble_characteristic_changed.value_base64).to_string_lossy().into_owned()) } },
            _ => return None,
        })
    }
}

/// One `BleEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum BleEvent {
    StateChanged { state: BleAdapterState },
    PeripheralDiscovered { peripheral: BlePeripheralRef, rssi: i32, service_uuids: Vec<String> },
}

impl BleEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_ble_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_BLE_EVENT_TYPE_STATE_CHANGED => Self::StateChanged { state: BleAdapterState::from_raw(raw.data.state_changed.state) },
            cnativeapi::NATIVE_BLE_EVENT_TYPE_PERIPHERAL_DISCOVERED => Self::PeripheralDiscovered { peripheral: BlePeripheralRef::from_raw(raw.data.peripheral_discovered.peripheral), rssi: raw.data.peripheral_discovered.rssi, service_uuids: if raw.data.peripheral_discovered.service_uuids.items.is_null() { Vec::new() } else { (0..raw.data.peripheral_discovered.service_uuids.count as usize).map(|index| { let ptr = *raw.data.peripheral_discovered.service_uuids.items.add(index); if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() } }).collect() } },
            _ => return None,
        })
    }
}

define_handle!(BlePeripheral, BlePeripheralRef, cnativeapi::native_ble_peripheral_t, native_ble_peripheral_free);

impl BlePeripheral {
    pub fn identifier(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_ble_peripheral_get_identifier(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn name(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_ble_peripheral_get_name(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn rssi(&self) -> i32 {
        unsafe {
            cnativeapi::native_ble_peripheral_get_rssi(self.handle)
        }
    }

    pub fn connection_state(&self) -> BleConnectionState {
        unsafe {
            BleConnectionState::from_raw(cnativeapi::native_ble_peripheral_get_connection_state(self.handle))
        }
    }

    pub fn mtu(&self) -> i32 {
        unsafe {
            cnativeapi::native_ble_peripheral_get_mtu(self.handle)
        }
    }

    pub fn connect(&self, callback: impl Fn(bool) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: bool, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_ble_peripheral_connect(self.handle, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>));
        }
    }

    pub fn disconnect(&self) {
        unsafe {
            cnativeapi::native_ble_peripheral_disconnect(self.handle);
        }
    }

    pub fn discover_services(&self, callback: impl Fn(bool, Vec<String>) + Send + Sync + 'static) {
        unsafe extern "C" fn trampoline(arg0: bool, arg1: *const cnativeapi::native_string_list_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg1.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Vec<String>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0, if (*arg1).items.is_null() { Vec::new() } else { (0..(*arg1).count as usize).map(|index| { let ptr = *(*arg1).items.add(index); if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() } }).collect() }))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool, Vec<String>) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_ble_peripheral_discover_services(self.handle, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool, Vec<String>) + Send + Sync>>));
        }
    }

    pub fn discover_characteristics(&self, service_uuid: &str, callback: impl Fn(bool, Vec<String>) + Send + Sync + 'static) {
        let service_uuid_native = CString::new(service_uuid).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(arg0: bool, arg1: *const cnativeapi::native_string_list_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg1.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Vec<String>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0, if (*arg1).items.is_null() { Vec::new() } else { (0..(*arg1).count as usize).map(|index| { let ptr = *(*arg1).items.add(index); if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() } }).collect() }))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool, Vec<String>) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_ble_peripheral_discover_characteristics(self.handle, service_uuid_native.as_ptr(), Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool, Vec<String>) + Send + Sync>>));
        }
    }

    pub fn read_characteristic_base64(&self, service_uuid: &str, characteristic_uuid: &str, callback: impl Fn(bool, Option<String>) + Send + Sync + 'static) {
        let service_uuid_native = CString::new(service_uuid).expect("string argument contains interior nul byte");
        let characteristic_uuid_native = CString::new(characteristic_uuid).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(arg0: bool, arg1: *const std::os::raw::c_char, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0, if arg1.is_null() { None } else { Some(CStr::from_ptr(arg1).to_string_lossy().into_owned()) }))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_ble_peripheral_read_characteristic_base64(self.handle, service_uuid_native.as_ptr(), characteristic_uuid_native.as_ptr(), Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool, Option<String>) + Send + Sync>>));
        }
    }

    pub fn write_characteristic_base64(&self, service_uuid: &str, characteristic_uuid: &str, value_base64: &str, with_response: bool, callback: impl Fn(bool) + Send + Sync + 'static) {
        let service_uuid_native = CString::new(service_uuid).expect("string argument contains interior nul byte");
        let characteristic_uuid_native = CString::new(characteristic_uuid).expect("string argument contains interior nul byte");
        let value_base64_native = CString::new(value_base64).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(arg0: bool, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_ble_peripheral_write_characteristic_base64(self.handle, service_uuid_native.as_ptr(), characteristic_uuid_native.as_ptr(), value_base64_native.as_ptr(), with_response, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>));
        }
    }

    pub fn set_characteristic_notification(&self, service_uuid: &str, characteristic_uuid: &str, enabled: bool, callback: impl Fn(bool) + Send + Sync + 'static) {
        let service_uuid_native = CString::new(service_uuid).expect("string argument contains interior nul byte");
        let characteristic_uuid_native = CString::new(characteristic_uuid).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(arg0: bool, user_data: *mut std::ffi::c_void) {
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(bool) + Send + Sync>);
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(arg0)));
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_ble_peripheral_set_characteristic_notification(self.handle, service_uuid_native.as_ptr(), characteristic_uuid_native.as_ptr(), enabled, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(bool) + Send + Sync>>));
        }
    }

    /// Registers `callback` for every `BlePeripheralEvent` this `BlePeripheral` emits.
    pub fn add_listener(&self, callback: impl Fn(&BlePeripheralEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_ble_peripheral_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&BlePeripheralEvent) + Send + Sync>); if let Some(ev) = BlePeripheralEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&BlePeripheralEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_ble_peripheral_add_listener(self.handle, Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&BlePeripheralEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(&self, listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_ble_peripheral_remove_listener(self.handle, listener_id) } }

}

pub struct BleCentralManager;

impl BleCentralManager {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_ble_central_manager_is_supported()
        }
    }

    pub fn get_state() -> BleAdapterState {
        unsafe {
            BleAdapterState::from_raw(cnativeapi::native_ble_central_manager_get_state())
        }
    }

    pub fn start_scan(service_uuids: &[String]) -> bool {
        let service_uuids_owned: Vec<CString> = service_uuids
            .iter()
            .map(|value| CString::new(value.as_str()).unwrap_or_default())
            .collect();
        let mut service_uuids_ptrs: Vec<*mut std::os::raw::c_char> =
            service_uuids_owned.iter().map(|value| value.as_ptr() as *mut _).collect();
        let service_uuids_native = cnativeapi::native_string_list_t {
            items: service_uuids_ptrs.as_mut_ptr(),
            count: service_uuids_ptrs.len() as std::os::raw::c_long,
        };
        unsafe {
            cnativeapi::native_ble_central_manager_start_scan(service_uuids_native)
        }
    }

    pub fn stop_scan() {
        unsafe {
            cnativeapi::native_ble_central_manager_stop_scan();
        }
    }

    pub fn is_scanning() -> bool {
        unsafe {
            cnativeapi::native_ble_central_manager_is_scanning()
        }
    }

    pub fn get_peripheral(identifier: &str) -> Option<BlePeripheral> {
        let identifier_native = CString::new(identifier).expect("string argument contains interior nul byte");
        unsafe {
            BlePeripheral::from_raw(cnativeapi::native_ble_central_manager_get_peripheral(identifier_native.as_ptr()))
        }
    }

    pub fn get_connected_peripherals() -> Vec<BlePeripheral> {
        unsafe {
            let mut list = cnativeapi::native_ble_central_manager_get_connected_peripherals();
            let mut items = Vec::new();
            if !list.ble_peripherals.is_null() {
                for index in 0..list.count as isize {
                    if let Some(item) = BlePeripheral::from_raw(*list.ble_peripherals.offset(index)) {
                        items.push(item);
                    }
                }
            }
            // Handles are now owned by `items`; drop just the array.
            cnativeapi::native_ble_peripheral_list_release(&mut list);
            items
        }
    }

    /// Registers `callback` for every `BleEvent` this `BleCentralManager` emits.
    pub fn add_listener(callback: impl Fn(&BleEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_ble_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&BleEvent) + Send + Sync>); if let Some(ev) = BleEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&BleEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_ble_central_manager_add_listener(Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&BleEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_ble_central_manager_remove_listener(listener_id) } }

}

