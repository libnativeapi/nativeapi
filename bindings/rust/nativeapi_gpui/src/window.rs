use gpui::{App, AsyncApp, Context, WeakEntity};
use nativeapi::window::Window as NativeWindow;
use raw_window_handle::HasWindowHandle;

/// Access to the platform window behind a GPUI window.
pub trait WindowExt {
    /// Wraps the platform window behind this GPUI window: the `NSWindow*`
    /// owning the GPUI view on macOS, the `HWND` on Windows. `None` on other
    /// platforms (nativeapi expects a `GtkWindow*` on Linux, which GPUI does
    /// not use) or when the window has no platform handle.
    ///
    /// Wrapping the same window again yields the same
    /// [`id`](NativeWindow::id); keep the result rather than calling this
    /// on every frame.
    fn native_window(&self) -> Option<NativeWindow>;
}

impl WindowExt for gpui::Window {
    fn native_window(&self) -> Option<NativeWindow> {
        let handle = HasWindowHandle::window_handle(self).ok()?;
        let raw = handle.as_raw();
        unsafe { NativeWindow::from_raw_window_handle(&raw) }
    }
}

/// Runs `f` once the current GPUI update is over.
///
/// Use it for every native call that moves, resizes, shows or re-styles a GPUI
/// window (`set_bounds`, `set_content_bounds`, `set_size`, `maximize`,
/// `set_title_bar_style`, `show`, …) and for the calls that track the mouse
/// (`start_dragging`, `start_resizing`). The platform reports the change to
/// GPUI synchronously, and while an update is running — inside an event
/// handler, an `update` closure or the `open_window` build closure — GPUI
/// cannot take the report and drops it, so the content keeps its old size.
pub fn defer_native(cx: &App, f: impl FnOnce() + 'static) {
    cx.spawn(async move |_| f()).detach();
}

/// Runs `f` once the current GPUI update is over, passing a [`WeakEntity`] for
/// the entity `cx` belongs to and an [`AsyncApp`] handle.
///
/// Like [`defer_native`], use this for native window mutations that trigger
/// synchronous platform callbacks into GPUI (such as `set_title_bar_style`,
/// `set_content_under_title_bar`, or `set_window_control_buttons_visible`)
/// when you also need to update the entity afterward via
/// `this.update(cx, |this, cx| ...)` without holding a GPUI update borrow
/// during the native call.
pub fn defer_native_entity<T: 'static>(
    cx: &mut Context<T>,
    f: impl FnOnce(WeakEntity<T>, &mut AsyncApp) + 'static,
) {
    cx.spawn(async move |this: WeakEntity<T>, cx: &mut AsyncApp| {
        f(this, cx);
    })
    .detach();
}
