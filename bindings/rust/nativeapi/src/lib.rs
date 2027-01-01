//! Native API - Rust bindings for cross-platform native system APIs
//!
//! This crate provides safe, high-level Rust bindings for the nativeapi library,
//! offering seamless access to native system APIs across different platforms.

pub use cnativeapi::{native_point_t, native_rectangle_t, native_size_t};

// Re-export convenience function
pub use cnativeapi::to_cstring;

// Every generated module, listed by codegen so adding a header does not need a
// manual edit here.
include!("modules.rs");

#[cfg(feature = "raw-window-handle")]
mod raw_window_handle_ext;
