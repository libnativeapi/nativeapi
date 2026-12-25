// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

/// Identifies one registered event listener.
pub type ListenerId = cnativeapi::native_listener_id_t;

pub type LocationRequestId = u64;

define_enum!(LocationAccuracy, cnativeapi::native_location_accuracy_t, Reduced, Reduced => NATIVE_LOCATION_ACCURACY_REDUCED = 0, HundredMeters => NATIVE_LOCATION_ACCURACY_HUNDRED_METERS = 1, TenMeters => NATIVE_LOCATION_ACCURACY_TEN_METERS = 2, Best => NATIVE_LOCATION_ACCURACY_BEST = 3, BestForNavigation => NATIVE_LOCATION_ACCURACY_BEST_FOR_NAVIGATION = 4);

define_enum!(LocationStatus, cnativeapi::native_location_status_t, Ok, Ok => NATIVE_LOCATION_STATUS_OK = 0, Cancelled => NATIVE_LOCATION_STATUS_CANCELLED = 1, PermissionDenied => NATIVE_LOCATION_STATUS_PERMISSION_DENIED = 2, ServiceDisabled => NATIVE_LOCATION_STATUS_SERVICE_DISABLED = 3, Timeout => NATIVE_LOCATION_STATUS_TIMEOUT = 4, NetworkError => NATIVE_LOCATION_STATUS_NETWORK_ERROR = 5, Failed => NATIVE_LOCATION_STATUS_FAILED = 6, Unsupported => NATIVE_LOCATION_STATUS_UNSUPPORTED = 7);

#[derive(Debug, Clone, PartialEq)]
pub struct LocationOptions {
    pub accuracy: LocationAccuracy,
    pub distance_filter_meters: f64,
    pub interval_ms: i64,
    pub timeout_ms: i64,
    pub allow_background: bool,
}

impl LocationOptions {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_location_options_t) -> Self {
        Self {
            accuracy: LocationAccuracy::from_raw(raw.accuracy),
            distance_filter_meters: raw.distance_filter_meters,
            interval_ms: raw.interval_ms,
            timeout_ms: raw.timeout_ms,
            allow_background: raw.allow_background,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfLocationOptions {
        let mut raw = cnativeapi::native_location_options_t::default();
        raw.accuracy = self.accuracy.to_raw();
        raw.distance_filter_meters = self.distance_filter_meters;
        raw.interval_ms = self.interval_ms;
        raw.timeout_ms = self.timeout_ms;
        raw.allow_background = self.allow_background;
        RawOfLocationOptions { raw, _owned: () }
    }
}

/// `LocationOptions` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfLocationOptions {
    pub(crate) raw: cnativeapi::native_location_options_t,
    _owned: (),
}

#[derive(Debug, Clone, PartialEq)]
pub struct Location {
    pub latitude: f64,
    pub longitude: f64,
    pub altitude: f64,
    pub horizontal_accuracy: f64,
    pub vertical_accuracy: f64,
    pub speed_mps: f64,
    pub course_degrees: f64,
    pub timestamp_ms: i64,
    pub is_mock: bool,
}

impl Location {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_location_t) -> Self {
        Self {
            latitude: raw.latitude,
            longitude: raw.longitude,
            altitude: raw.altitude,
            horizontal_accuracy: raw.horizontal_accuracy,
            vertical_accuracy: raw.vertical_accuracy,
            speed_mps: raw.speed_mps,
            course_degrees: raw.course_degrees,
            timestamp_ms: raw.timestamp_ms,
            is_mock: raw.is_mock,
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfLocation {
        let mut raw = cnativeapi::native_location_t::default();
        raw.latitude = self.latitude;
        raw.longitude = self.longitude;
        raw.altitude = self.altitude;
        raw.horizontal_accuracy = self.horizontal_accuracy;
        raw.vertical_accuracy = self.vertical_accuracy;
        raw.speed_mps = self.speed_mps;
        raw.course_degrees = self.course_degrees;
        raw.timestamp_ms = self.timestamp_ms;
        raw.is_mock = self.is_mock;
        RawOfLocation { raw, _owned: () }
    }
}

/// `Location` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfLocation {
    pub(crate) raw: cnativeapi::native_location_t,
    _owned: (),
}

#[derive(Debug, Clone, PartialEq)]
pub struct LocationQueryResult {
    pub status: LocationStatus,
    pub location: Location,
    pub error_message: Option<String>,
}

impl LocationQueryResult {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_location_query_result_t) -> Self {
        Self {
            status: LocationStatus::from_raw(raw.status),
            location: Location::from_raw(&raw.location),
            error_message: if raw.error_message.is_null() { None } else { Some(CStr::from_ptr(raw.error_message).to_string_lossy().into_owned()) },
        }
    }

    pub(crate) fn to_raw(&self) -> RawOfLocationQueryResult {
        let mut raw = cnativeapi::native_location_query_result_t::default();
        raw.status = self.status.to_raw();
        let location_nested = self.location.to_raw();
        raw.location = location_nested.raw;
        let error_message_owned = self.error_message.as_deref().map(|value| CString::new(value).unwrap_or_default());
        raw.error_message = error_message_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);
        RawOfLocationQueryResult { raw, _owned: (location_nested, error_message_owned) }
    }
}

/// `LocationQueryResult` in its C form, keeping any borrowed buffers alive.
pub(crate) struct RawOfLocationQueryResult {
    pub(crate) raw: cnativeapi::native_location_query_result_t,
    _owned: (RawOfLocation, Option<CString>),
}

/// One `LocationEvent`, in its concrete form.
#[derive(Debug, Clone, PartialEq)]
pub enum LocationEvent {
    Updated { location: Location },
    Failed { status: LocationStatus, message: Option<String> },
}

impl LocationEvent {
    pub(crate) unsafe fn from_raw(raw: &cnativeapi::native_location_event_t) -> Option<Self> {
        Some(match raw.type_ {
            cnativeapi::NATIVE_LOCATION_EVENT_TYPE_UPDATED => Self::Updated { location: Location::from_raw(&raw.data.updated.location) },
            cnativeapi::NATIVE_LOCATION_EVENT_TYPE_FAILED => Self::Failed { status: LocationStatus::from_raw(raw.data.failed.status), message: if raw.data.failed.message.is_null() { None } else { Some(CStr::from_ptr(raw.data.failed.message).to_string_lossy().into_owned()) } },
            _ => return None,
        })
    }
}

define_handle!(GeoPlace, GeoPlaceRef, cnativeapi::native_geo_place_t, native_geo_place_free);

impl GeoPlace {
    pub fn name(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_geo_place_get_name(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn formatted_address(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_geo_place_get_formatted_address(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn country(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_geo_place_get_country(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn country_code(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_geo_place_get_country_code(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn administrative_area(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_geo_place_get_administrative_area(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn locality(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_geo_place_get_locality(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn sub_locality(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_geo_place_get_sub_locality(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn thoroughfare(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_geo_place_get_thoroughfare(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn postal_code(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_geo_place_get_postal_code(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn latitude(&self) -> f64 {
        unsafe {
            cnativeapi::native_geo_place_get_latitude(self.handle)
        }
    }

    pub fn longitude(&self) -> f64 {
        unsafe {
            cnativeapi::native_geo_place_get_longitude(self.handle)
        }
    }

}

define_handle!(GeocodeSession, GeocodeSessionRef, cnativeapi::native_geocode_session_t, native_geocode_session_free);

impl GeocodeSession {
    pub fn status(&self) -> LocationStatus {
        unsafe {
            LocationStatus::from_raw(cnativeapi::native_geocode_session_get_status(self.handle))
        }
    }

    pub fn error_message(&self) -> Option<String> {
        unsafe {
            let ptr = cnativeapi::native_geocode_session_get_error_message(self.handle);
            if ptr.is_null() {
                return None;
            }
            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();
            cnativeapi::free_c_str(ptr);
            Some(value)
        }
    }

    pub fn places(&self) -> Vec<GeoPlace> {
        unsafe {
            let mut list = cnativeapi::native_geocode_session_get_places(self.handle);
            let mut items = Vec::new();
            if !list.geo_places.is_null() {
                for index in 0..list.count as isize {
                    if let Some(item) = GeoPlace::from_raw(*list.geo_places.offset(index)) {
                        items.push(item);
                    }
                }
            }
            // Handles are now owned by `items`; drop just the array.
            cnativeapi::native_geo_place_list_release(&mut list);
            items
        }
    }

}

pub struct LocationManager;

impl LocationManager {
    pub fn is_supported() -> bool {
        unsafe {
            cnativeapi::native_location_manager_is_supported()
        }
    }

    pub fn is_geocoding_supported() -> bool {
        unsafe {
            cnativeapi::native_location_manager_is_geocoding_supported()
        }
    }

    pub fn is_location_service_enabled() -> bool {
        unsafe {
            cnativeapi::native_location_manager_is_location_service_enabled()
        }
    }

    pub fn request_single_location(options: &LocationOptions, callback: impl Fn(LocationQueryResult) + Send + Sync + 'static) -> LocationRequestId {
        let options_raw = options.to_raw();
        unsafe extern "C" fn trampoline(arg0: *const cnativeapi::native_location_query_result_t, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            if arg0.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(LocationQueryResult) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(LocationQueryResult::from_raw(&(*arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(LocationQueryResult) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_location_manager_request_single_location(options_raw.raw, Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(LocationQueryResult) + Send + Sync>>))
        }
    }

    pub fn cancel_single_location(request_id: LocationRequestId) -> bool {
        unsafe {
            cnativeapi::native_location_manager_cancel_single_location(request_id)
        }
    }

    pub fn is_single_location_pending(request_id: LocationRequestId) -> bool {
        unsafe {
            cnativeapi::native_location_manager_is_single_location_pending(request_id)
        }
    }

    pub fn start_updating(options: &LocationOptions) -> bool {
        let options_raw = options.to_raw();
        unsafe {
            cnativeapi::native_location_manager_start_updating(options_raw.raw)
        }
    }

    pub fn stop_updating() {
        unsafe {
            cnativeapi::native_location_manager_stop_updating();
        }
    }

    pub fn is_updating() -> bool {
        unsafe {
            cnativeapi::native_location_manager_is_updating()
        }
    }

    pub fn reverse_geocode(latitude: f64, longitude: f64, locale: &str, callback: impl Fn(Option<GeocodeSession>) + Send + Sync + 'static) {
        let locale_native = CString::new(locale).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(arg0: u64, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(Option<GeocodeSession>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(GeocodeSession::from_raw(cnativeapi::native_handle_retain(arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(Option<GeocodeSession>) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_location_manager_reverse_geocode(latitude, longitude, locale_native.as_ptr(), Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(Option<GeocodeSession>) + Send + Sync>>));
        }
    }

    pub fn geocode_address(address: &str, locale: &str, callback: impl Fn(Option<GeocodeSession>) + Send + Sync + 'static) {
        let address_native = CString::new(address).expect("string argument contains interior nul byte");
        let locale_native = CString::new(locale).expect("string argument contains interior nul byte");
        unsafe extern "C" fn trampoline(arg0: u64, delivery: cnativeapi::native_event_delivery_t, user_data: *mut std::ffi::c_void) {
            let mut _guard = crate::support::DeliveryGuard::new(delivery);
            if !cnativeapi::native_event_delivery_is_active(delivery) { return; }
            if user_data.is_null() { return; }
            let cb = &*(user_data as *const std::sync::Arc<dyn Fn(Option<GeocodeSession>) + Send + Sync>);
            if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb(GeocodeSession::from_raw(cnativeapi::native_handle_retain(arg0))))).is_ok() { _guard.accept(); }
        }
        let callback_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn(Option<GeocodeSession>) + Send + Sync>>(std::sync::Arc::new(callback));
        unsafe {
            cnativeapi::native_location_manager_geocode_address(address_native.as_ptr(), locale_native.as_ptr(), Some(trampoline), callback_user_data, Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn(Option<GeocodeSession>) + Send + Sync>>));
        }
    }

    /// Registers `callback` for every `LocationEvent` this `LocationManager` emits.
    pub fn add_listener(callback: impl Fn(&LocationEvent) + Send + Sync + 'static) -> ListenerId {
        unsafe extern "C" fn trampoline(event: *const cnativeapi::native_location_event_t, user_data: *mut std::ffi::c_void) {
            if event.is_null() || user_data.is_null() { return; }
            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                let cb = &*(user_data as *const Box<dyn Fn(&LocationEvent) + Send + Sync>); if let Some(ev) = LocationEvent::from_raw(&*event) { cb(&ev); }
            }));
        }
        let user_data = crate::support::box_user_data::<Box<dyn Fn(&LocationEvent) + Send + Sync>>(Box::new(callback));
        unsafe { cnativeapi::native_location_manager_add_listener(Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&LocationEvent) + Send + Sync>>)) }
    }

    /// Unregisters a listener. Returns false if unknown.
    pub fn remove_listener(listener_id: ListenerId) -> bool { unsafe { cnativeapi::native_location_manager_remove_listener(listener_id) } }

}

