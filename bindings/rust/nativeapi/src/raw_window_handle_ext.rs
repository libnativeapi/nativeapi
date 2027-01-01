use raw_window_handle::RawWindowHandle;

use crate::window::Window;

impl Window {
    /// Wraps an existing platform window from a [`RawWindowHandle`].
    ///
    /// Supported handles:
    /// - macOS (`RawWindowHandle::AppKit`): resolves the owning `NSWindow` from
    ///   `ns_view`. Returns `None` if called off the main thread or if the view
    ///   is detached (`[ns_view window]` is `nil`).
    /// - Windows (`RawWindowHandle::Win32`): wraps `hwnd`.
    ///
    /// Returns `None` for unsupported handle variants or if the native side
    /// fails to wrap the window.
    ///
    /// # Safety
    /// - **Live handle:** `handle` must refer to a valid, live platform window
    ///   or view of the expected native type (`NSView*` on macOS, `HWND` on
    ///   Windows).
    /// - **Ownership & lifetime:** The returned `Window` does not take
    ///   ownership of the underlying platform window. The caller must ensure
    ///   the platform window remains alive for as long as the returned `Window`
    ///   is used.
    /// - **Thread:** Must be called on the platform UI / main thread (on macOS,
    ///   off-main-thread calls return `None` before messaging `ns_view`).
    /// - **Nil / detached views:** On macOS, a detached `NSView` whose `window`
    ///   is `nil` returns `None`, but `ns_view` itself must still be a valid
    ///   live `NSView*` pointer.
    pub unsafe fn from_raw_window_handle(handle: &RawWindowHandle) -> Option<Self> {
        match handle {
            #[cfg(target_os = "macos")]
            RawWindowHandle::AppKit(appkit) => {
                use objc2::runtime::AnyObject;
                use objc2::MainThreadMarker;

                if MainThreadMarker::new().is_none() {
                    return None;
                }

                let view = appkit.ns_view.as_ptr().cast::<AnyObject>();
                let ns_window: *mut AnyObject = unsafe { objc2::msg_send![view, window] };
                if ns_window.is_null() {
                    return None;
                }
                unsafe { Self::with_native_window(ns_window.cast()) }
            }
            #[cfg(target_os = "windows")]
            RawWindowHandle::Win32(win32) => unsafe {
                Self::with_native_window(win32.hwnd.get() as *mut std::ffi::c_void)
            },
            _ => None,
        }
    }
}
