// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_enum!(BatteryState, cnativeapi::native_battery_state_t, Unknown, Unknown => NATIVE_BATTERY_STATE_UNKNOWN = 0, Unplugged => NATIVE_BATTERY_STATE_UNPLUGGED = 1, Charging => NATIVE_BATTERY_STATE_CHARGING = 2, Full => NATIVE_BATTERY_STATE_FULL = 3, NoBattery => NATIVE_BATTERY_STATE_NO_BATTERY = 4);

define_enum!(ThermalState, cnativeapi::native_thermal_state_t, Unknown, Unknown => NATIVE_THERMAL_STATE_UNKNOWN = 0, Nominal => NATIVE_THERMAL_STATE_NOMINAL = 1, Fair => NATIVE_THERMAL_STATE_FAIR = 2, Serious => NATIVE_THERMAL_STATE_SERIOUS = 3, Critical => NATIVE_THERMAL_STATE_CRITICAL = 4);

/// One `PowerEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum PowerEvent {
    BatteryChanged { battery_level: i32, battery_state: BatteryState },
    SaveModeChanged { is_power_save_mode: bool },
    ThermalStateChanged { thermal_state: ThermalState },
    SystemSuspended,
    SystemResumed,
}

impl PowerEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_power_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_POWER_EVENT_TYPE_BATTERY_CHANGED => Self::BatteryChanged { battery_level: raw.data.battery_changed.battery_level, battery_state: BatteryState::from_raw(raw.data.battery_changed.battery_state) },
            cnativeapi::NATIVE_POWER_EVENT_TYPE_SAVE_MODE_CHANGED => Self::SaveModeChanged { is_power_save_mode: raw.data.save_mode_changed.is_power_save_mode },
            cnativeapi::NATIVE_POWER_EVENT_TYPE_THERMAL_STATE_CHANGED => Self::ThermalStateChanged { thermal_state: ThermalState::from_raw(raw.data.thermal_state_changed.thermal_state) },
            cnativeapi::NATIVE_POWER_EVENT_TYPE_SYSTEM_SUSPENDED => Self::SystemSuspended,
            cnativeapi::NATIVE_POWER_EVENT_TYPE_SYSTEM_RESUMED => Self::SystemResumed,
            _ => return None,
        })
    }
}

pub struct PowerMonitor;

impl PowerMonitor {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_power_monitor_is_supported()
        }
    }

    pub fn get_battery_level() -> i32 {
        unsafe {
            cnativeapi::native_power_monitor_get_battery_level()
        }
    }

    pub fn get_battery_state() -> BatteryState {
        unsafe {
            BatteryState::from_raw(cnativeapi::native_power_monitor_get_battery_state())
        }
    }

    pub fn is_power_save_mode() -> bool {
        unsafe {
            cnativeapi::native_power_monitor_is_power_save_mode()
        }
    }

    pub fn get_thermal_state() -> ThermalState {
        unsafe {
            ThermalState::from_raw(cnativeapi::native_power_monitor_get_thermal_state())
        }
    }

    /// Registers `callback` for every `PowerEvent` this `PowerMonitor` emits.
    pub fn add_listener(callback: impl Fn(&PowerEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_power_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&PowerEvent) + Send + Sync>); if let Some(ev) = PowerEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&PowerEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_power_monitor_add_listener(Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&PowerEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_power_monitor_remove_listener(listener_id) } }

}

