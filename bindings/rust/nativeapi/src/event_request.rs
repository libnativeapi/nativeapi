// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]
#![allow(unused_imports)]

use cnativeapi;
use std::ffi::{CStr, CString};

define_handle!(EventDecision, EventDecisionRef, cnativeapi::native_event_decision_t, native_event_decision_free);

impl EventDecision {
    pub fn accept(&self) -> bool {
        unsafe {
            cnativeapi::native_event_decision_accept(self.handle)
        }
    }

    pub fn cancel(&self) -> bool {
        unsafe {
            cnativeapi::native_event_decision_cancel(self.handle)
        }
    }

    pub fn is_pending(&self) -> bool {
        unsafe {
            cnativeapi::native_event_decision_is_pending(self.handle)
        }
    }

}

define_handle!(EventRequest, EventRequestRef, cnativeapi::native_event_request_t, native_event_request_free);

impl EventRequest {
    pub fn is_cancelable(&self) -> bool {
        unsafe {
            cnativeapi::native_event_request_is_cancelable(self.handle)
        }
    }

    pub fn is_cancelled(&self) -> bool {
        unsafe {
            cnativeapi::native_event_request_is_cancelled(self.handle)
        }
    }

    pub fn is_pending(&self) -> bool {
        unsafe {
            cnativeapi::native_event_request_is_pending(self.handle)
        }
    }

    pub fn cancel(&self) -> bool {
        unsafe {
            cnativeapi::native_event_request_cancel(self.handle)
        }
    }

    pub fn defer(&self) -> Option<EventDecision> {
        unsafe {
            EventDecision::from_raw(cnativeapi::native_event_request_defer(self.handle))
        }
    }

}

