//! GPUI integration for [nativeapi](https://github.com/libnativeapi/nativeapi).
//!
//! On Linux, macOS and Windows, GPUI apps can convert geometry and colors
//! and forward nativeapi events to GPUI entities.
//!
//! - [`ToNative`] / [`ToGpui`] — geometry and color conversions.
//! - [`observe_window_events`] / [`observe_drag_session`] — deliver nativeapi
//!   events to a GPUI entity, with a context to act in.
//!
//! ## Controlling GPUI windows on macOS and Windows
//!
//! [`WindowExt::native_window`] wraps the `NSWindow` or `HWND` behind a
//! [`gpui::Window`] as a nativeapi [`Window`](nativeapi::window::Window).
//! On Linux it returns `None` because GPUI does not use the `GtkWindow`
//! handle that nativeapi expects.
//!
//! - [`defer_native`] / [`defer_native_entity`] — run a native call once the
//!   current GPUI update is over. Calls that move, resize or re-style a window
//!   make the platform call back into GPUI right away, and GPUI drops those
//!   callbacks while an update is running (inside an event handler, an `update`
//!   closure, or the `open_window` build closure): the content would not follow
//!   the new size. Use [`defer_native_entity`] when the deferred closure also
//!   needs a [`WeakEntity`](gpui::WeakEntity) and [`AsyncApp`](gpui::AsyncApp)
//!   to update an entity afterward.
//! - [`DragToMoveArea`] / [`DragToResizeArea`] — elements that move or resize
//!   the window, like `nativeapi_flutter`'s widgets of the same names.

mod conversions;
mod drag_to_move_area;
mod drag_to_resize_area;
mod events;
mod window;

pub use conversions::{ToGpui, ToNative};
pub use drag_to_move_area::DragToMoveArea;
pub use drag_to_resize_area::DragToResizeArea;
pub use events::{observe_drag_session, observe_window_events, NativeSubscription};
pub use window::{defer_native, defer_native_entity, WindowExt};
