// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

define_enum!(SensorType, cnativeapi::native_sensor_type_t, Unknown, Unknown => NATIVE_SENSOR_TYPE_UNKNOWN = 0, Accelerometer => NATIVE_SENSOR_TYPE_ACCELEROMETER = 1, UserAccelerometer => NATIVE_SENSOR_TYPE_USER_ACCELEROMETER = 2, Gyroscope => NATIVE_SENSOR_TYPE_GYROSCOPE = 3, Magnetometer => NATIVE_SENSOR_TYPE_MAGNETOMETER = 4, Proximity => NATIVE_SENSOR_TYPE_PROXIMITY = 5, AmbientLight => NATIVE_SENSOR_TYPE_AMBIENT_LIGHT = 6, Barometer => NATIVE_SENSOR_TYPE_BAROMETER = 7, StepCounter => NATIVE_SENSOR_TYPE_STEP_COUNTER = 8);

define_enum!(SensorSamplingRate, cnativeapi::native_sensor_sampling_rate_t, Normal, Normal => NATIVE_SENSOR_SAMPLING_RATE_NORMAL = 0, Ui => NATIVE_SENSOR_SAMPLING_RATE_UI = 1, Game => NATIVE_SENSOR_SAMPLING_RATE_GAME = 2, Fastest => NATIVE_SENSOR_SAMPLING_RATE_FASTEST = 3);

/// One `SensorEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum SensorEvent {
    Vector { sensor_type: SensorType, sensor_timestamp_ns: i64, x: f64, y: f64, z: f64 },
    Proximity { sensor_type: SensorType, sensor_timestamp_ns: i64, is_near: bool, distance_cm: f64 },
    Scalar { sensor_type: SensorType, sensor_timestamp_ns: i64, value: f64 },
}

impl SensorEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_sensor_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_SENSOR_EVENT_TYPE_VECTOR => Self::Vector { sensor_type: SensorType::from_raw(raw.sensor_type), sensor_timestamp_ns: raw.sensor_timestamp_ns, x: raw.data.vector.x, y: raw.data.vector.y, z: raw.data.vector.z },
            cnativeapi::NATIVE_SENSOR_EVENT_TYPE_PROXIMITY => Self::Proximity { sensor_type: SensorType::from_raw(raw.sensor_type), sensor_timestamp_ns: raw.sensor_timestamp_ns, is_near: raw.data.proximity.is_near, distance_cm: raw.data.proximity.distance_cm },
            cnativeapi::NATIVE_SENSOR_EVENT_TYPE_SCALAR => Self::Scalar { sensor_type: SensorType::from_raw(raw.sensor_type), sensor_timestamp_ns: raw.sensor_timestamp_ns, value: raw.data.scalar.value },
            _ => return None,
        })
    }
}

pub struct SensorManager;

impl SensorManager {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_sensor_manager_is_supported()
        }
    }

    pub fn is_sensor_available(r#type: SensorType) -> bool {
        unsafe {
            cnativeapi::native_sensor_manager_is_sensor_available(r#type.to_raw())
        }
    }

    pub fn start_sensor(r#type: SensorType, rate: SensorSamplingRate) -> bool {
        unsafe {
            cnativeapi::native_sensor_manager_start_sensor(r#type.to_raw(), rate.to_raw())
        }
    }

    pub fn stop_sensor(r#type: SensorType) -> bool {
        unsafe {
            cnativeapi::native_sensor_manager_stop_sensor(r#type.to_raw())
        }
    }

    pub fn stop_all_sensors() {
        unsafe {
            cnativeapi::native_sensor_manager_stop_all_sensors();
        }
    }

    pub fn is_sensor_active(r#type: SensorType) -> bool {
        unsafe {
            cnativeapi::native_sensor_manager_is_sensor_active(r#type.to_raw())
        }
    }

    pub fn set_proximity_screen_off_enabled(is_enabled: bool) -> bool {
        unsafe {
            cnativeapi::native_sensor_manager_set_proximity_screen_off_enabled(is_enabled)
        }
    }

    pub fn is_proximity_screen_off_enabled() -> bool {
        unsafe {
            cnativeapi::native_sensor_manager_is_proximity_screen_off_enabled()
        }
    }

    /// Registers `callback` for every `SensorEvent` this `SensorManager` emits.
    pub fn add_listener(callback: impl Fn(&SensorEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_sensor_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&SensorEvent) + Send + Sync>); if let Some(ev) = SensorEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&SensorEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_sensor_manager_add_listener(Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&SensorEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_sensor_manager_remove_listener(listener_id) } }

}

