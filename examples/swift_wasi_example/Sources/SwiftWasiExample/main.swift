import Foundation
import NativeAPI

var failures: [String] = []

func check(_ condition: Bool, _ message: String) {
  if condition {
    print("PASS: \(message)")
  } else {
    print("FAIL: \(message)")
    failures.append(message)
  }
}

// 1. Device metadata
let osName = DeviceInfo.shared.getOsName() ?? ""
let arch = DeviceInfo.shared.getArchitecture() ?? ""
print("INFO: os=\(osName) arch=\(arch)")
#if os(WASI)
check(osName == "WASI", "DeviceInfo reports OS name WASI")
check(arch == "wasm32" || arch == "wasm64", "DeviceInfo reports wasm32/wasm64 architecture")
#endif

// 2. Shared value helpers (Color, Geometry, KeyboardAccelerator)
check(Color.black.r == 0 && Color.white.a == 255, "Color constants work")
check(Color.fromHex("#112233").toRgba() == 0x1122_33FF, "Color hex round-trip works")
let accelerator = KeyboardAccelerator(modifiers: [.meta, .shift], key: "k")
check(!accelerator.isEmpty && accelerator.toString()?.contains("Shift") == true,
      "KeyboardAccelerator formatting works")

// 3. Preferences handle lifecycle and WASI non-persistence semantics
if let prefs = Preferences.createWithScope("swift-wasi-example") {
  defer { prefs.dispose() }
  #if os(WASI)
  check(!prefs.set("theme", value: "dark"), "Preferences.set returns false on WASI")
  check(prefs.get("theme", defaultValue: "fallback") == "fallback",
        "Preferences.get returns default value on WASI")
  #else
  check(prefs.get("nativeapi.wasi.example.missing", defaultValue: "fallback") == "fallback",
        "Preferences.get returns default value for absent key")
  #endif
} else {
  check(false, "Preferences.createWithScope returns a valid handle")
}

// 4. Desktop services report unavailable cleanly without crashing
#if os(WASI)
let hasBrowserHost = Window.isCloseSupported()
check(WindowManager.shared.getAll().isEmpty, "No windows before creation")
check(DisplayManager.shared.getAll().isEmpty, "DisplayManager.getAll is empty on WASI")
check(Clipboard.shared.isSupported() == hasBrowserHost,
      hasBrowserHost ? "Clipboard reports supported with browser host" : "Clipboard reports unsupported on WASI")
check(!TrayManager.shared.isSupported(), "TrayManager reports unsupported on WASI")
check(!NotificationManager.shared.isSupported(), "NotificationManager reports unsupported on WASI")
check(FileDialog.isSupported() == hasBrowserHost,
      hasBrowserHost ? "FileDialog reports supported with browser host" : "FileDialog reports unsupported on WASI")
check(!View.isSupported(), "View reports unsupported on WASI")
check(!SecureStorage.isAvailable(), "SecureStorage reports unavailable on WASI")
check(!LaunchAtLogin.isSupported(), "LaunchAtLogin reports unsupported on WASI")
check(!ScreenCapturer.isSupported(), "ScreenCapturer reports unsupported on WASI")
check(!ScreenRecorder.isSupported(), "ScreenRecorder reports unsupported on WASI")
check(Application.shared.run() == 0 && !Application.shared.isRunning(),
      "Application.run returns immediately without blocking WASI host")

// 5. Callback bridging and user_data release
var clipboardCallbackRan = false
Clipboard.shared.readText { success, text in
  clipboardCallbackRan = !success && text == nil
}
check(clipboardCallbackRan, "Clipboard.readText delivers failure callback cleanly on WASI")

// 6. Window handle creation & disposal
if Window.isCloseSupported() {
  let main = Window.create()!
  main.setTitle("Workspace")
  _ = main.setFrameless(true)
  main.setAlwaysOnBottom(true)
  main.maximize()
  main.show()

  let panel = Window.create()!
  panel.setTitle("Settings · 设置")
  panel.setSize(Size(width: min(340, main.bounds.width), height: 220), animate: false)
  panel.center()
  panel.show()
  let manager = WindowManager.shared
  check(main.id != panel.id && manager.getAll().count == 2, "Two hosted windows")
  check(manager.getCurrent()?.id == panel.id && !main.isFocused, "Panel is active")
  check(manager.get(panel.id)?.title == panel.title, "Title shared across wrappers")
  panel.hide()
  check(main.isFocused && !panel.isVisible, "Hide returns focus to the main window")
  panel.show()
} else if let window = Window.create() {
  defer { window.dispose() }
  check(!window.isVisible && !window.close(), "Window wrapper reports unavailable on WASI")
} else {
  check(false, "Window.create returns a valid wrapper handle")
}
#endif

if failures.isEmpty {
  print("ALL CHECKS PASSED")
  // A WASI reactor returns control to the host and continues handling DOM events.
} else {
  print("FAILED CHECKS: \(failures.count)")
  exit(1)
}
