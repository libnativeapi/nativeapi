// ignore_for_file: invalid_use_of_internal_member, implementation_imports

import 'dart:ffi' as ffi;

import 'package:flutter/src/widgets/_window.dart' as fw;
import 'package:flutter/src/widgets/_window_linux.dart' as fw_linux;
import 'package:flutter/src/widgets/_window_macos.dart' as fw_macos;
import 'package:flutter/src/widgets/_window_win32.dart' as fw_win32;

import 'package:nativeapi/nativeapi.dart' show Window;

/// The native window behind a Flutter window [controller], as a nativeapi
/// [Window].
///
/// Flutter hands out an `NSWindow*` on macOS, an `HWND` on Windows, and a
/// `GtkWindow*` on Linux; these are the handles [Window.createWithNativeWindow]
/// wraps. Wrapping reuses the ID already attached to the native window, so the
/// result compares equal (by [Window.id]) to what `WindowManager` returns.
///
/// The Flutter [controller] retains ownership of the underlying native window.
/// Calling [Window.dispose] on the returned handle releases only the nativeapi
/// wrapper and its listeners without closing or destroying the Flutter window.
///
/// Returns `null` once [controller] is destroyed, or on a platform whose
/// controller does not expose a native window handle.
Window? nativeWindowOf(fw.BaseWindowController controller) {
  final ffi.Pointer<ffi.Void> handle;
  try {
    handle = switch (controller) {
      final fw_macos.WindowControllerMacOS c => c.windowHandle,
      final fw_win32.WindowControllerWin32 c => c.windowHandle,
      final fw_linux.WindowControllerLinux c => c.windowHandle,
      _ => ffi.nullptr,
    };
  } on StateError {
    // The stable channel has no `isDestroyed`; a destroyed controller throws
    // from `windowHandle` instead.
    return null;
  }
  if (handle == ffi.nullptr) return null;
  return Window.createWithNativeWindow(handle);
}

/// Convenience getter for accessing the nativeapi [Window] behind a Flutter
/// window controller.
extension FlutterWindowControllerNativeWindow on fw.BaseWindowController {
  /// The nativeapi [Window] wrapping this controller's native window, or `null`
  /// if destroyed or unsupported. Shorthand for [nativeWindowOf].
  Window? get nativeWindow => nativeWindowOf(this);
}
