// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';

/// Raw C enum conversion for [DeviceFormFactor].
extension DeviceFormFactorNativeRaw on DeviceFormFactor {
  /// The corresponding raw C enum value.
  c.native_device_form_factor_t get raw =>
      c.native_device_form_factor_t.fromValue(value);
}

/// Raw C enum conversion for [DesktopEnvironment].
extension DesktopEnvironmentNativeRaw on DesktopEnvironment {
  /// The corresponding raw C enum value.
  c.native_desktop_environment_t get raw =>
      c.native_desktop_environment_t.fromValue(value);
}

/// Read-only description of the machine the process runs on.
///
/// DeviceInfo answers "what is this machine": its user-visible name, hardware model, and operating system. It deliberately excludes dynamic resource metrics (CPU load, memory) and any unique machine identifier. Values are queried on every call, except immutable process/build architecture data. A getter whose value the platform cannot provide returns an empty string.
///
/// Typical usage:
///
/// ```cpp
/// auto& info = nativeapi::DeviceInfo::GetInstance();
/// std::string model = info.GetModel();  // e.g. "MacBookPro18,1"
/// ```
class DeviceInfo {
  const DeviceInfo._();

  /// The shared instance backed by the native singleton.
  static const DeviceInfo instance = DeviceInfo._();

  /// Get the user-visible device name.
  ///
  /// Returns: The device name, or "" if unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: the computer name, e.g. "Jerry's MacBook Pro"
  /// - Windows: the computer's DNS host name
  /// - Linux: the host name
  /// - Android: Settings.Global.DEVICE_NAME when initialized, falling back to Build.MODEL
  /// - iOS: the device name from UIDevice
  /// - OHOS: the current user-assigned Settings device name when an initialized UI host/context is attached and the public SDK read succeeds. Before host attachment, or if that name is unavailable/empty, the product market name is returned instead. Workers marshal the Settings read to the host UI.
  String? getName() {
    final resultPointer = c.native_device_info_get_name();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Get the hardware model identifier.
  ///
  /// - macOS / iOS: e.g. "MacBookPro18,1" / "iPhone15,2"
  /// - Windows / Linux: the SMBIOS product name, e.g. "XPS 13 9310"
  /// - Android: e.g. "Pixel 7 Pro"
  /// - OHOS: the public deviceinfo product model, which can be "emulator".
  ///
  /// Returns: The model, or "" if unavailable.
  String? getModel() {
    final resultPointer = c.native_device_info_get_model();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Get the hardware manufacturer, e.g. "Apple", "Dell Inc.".
  ///
  /// Returns: The manufacturer, or "" if unavailable.
  String? getManufacturer() {
    final resultPointer = c.native_device_info_get_manufacturer();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Get the operating system name.
  ///
  /// E.g. "macOS", "Windows", "Ubuntu", "iOS", "Android", "OpenHarmony". On Linux this is the distribution name from /etc/os-release. On OHOS this is the SDK distribution name; an unavailable name stays empty rather than being replaced with another operating system's name.
  ///
  /// Returns: The OS name, or "" if unavailable.
  String? getOsName() {
    final resultPointer = c.native_device_info_get_os_name();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Get the operating system version, e.g. "14.5" or "10.0.22631".
  ///
  /// On OHOS this is the SDK distribution version, falling back to the actual SDK full OS name if the distribution version is unavailable.
  ///
  /// Returns: The OS version, or "" if unavailable.
  String? getOsVersion() {
    final resultPointer = c.native_device_info_get_os_version();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Get the operating system API level or major version number.
  ///
  /// Returns: The API level or major version number, or 0 if unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Major OS version (e.g. 14, 15) from NSProcessInfo.operatingSystemVersion
  /// - Windows: ✅ Major OS version (e.g. 10) from RtlGetVersion
  /// - Linux: ⚠️ Parsed major number from /etc/os-release VERSION_ID (falling back to kernel major)
  /// - Android: ✅ Android SDK_INT (e.g. 34, 35)
  /// - iOS: ✅ Major iOS version (e.g. 17, 18) from NSProcessInfo.operatingSystemVersion
  /// - OpenHarmony: ✅ SDK API version from OH_GetSdkApiVersion()
  int getOsApiLevel() {
    return c.native_device_info_get_os_api_level();
  }

  /// Get the coarse physical form factor of this device.
  ///
  /// Returns: The detected DeviceFormFactor, or DeviceFormFactor::Unknown if unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Always DeviceFormFactor::Desktop
  /// - Windows: ✅ Always DeviceFormFactor::Desktop
  /// - Linux: ✅ Always DeviceFormFactor::Desktop
  /// - Android: ✅ Detects Wearable, Tv, Foldable (hinge sensor), Desktop, Tablet (sw&gt;=600dp), Phone
  /// - iOS: ✅ Maps UIDevice.userInterfaceIdiom to Phone, Tablet, Tv, or Desktop
  /// - OpenHarmony: ✅ Maps OH_GetDeviceType() and foldable display state
  DeviceFormFactor getFormFactor() {
    final raw = c.native_device_info_get_form_factor();
    return DeviceFormFactor.fromValue(raw.value);
  }

  /// Get the active Linux desktop environment or session style.
  ///
  /// Reads standard Linux session environment variables (such as XDG_CURRENT_DESKTOP, XDG_SESSION_DESKTOP, DESKTOP_SESSION, GDMSESSION, OMARCHY_PATH, OMARCHY_STATE_DIR, HYPRLAND_INSTANCE_SIGNATURE, and KDE_FULL_SESSION) and falls back to the OS name when no explicit session is present.
  ///
  /// Returns: The detected DesktopEnvironment, or DesktopEnvironment::Unknown if unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not applicable - Always returns DesktopEnvironment::Unknown
  /// - Windows: ❌ Not applicable - Always returns DesktopEnvironment::Unknown
  /// - Linux: ✅ Fully supported - Resolves from session environment and OS name
  /// - Android: ❌ Not applicable - Always returns DesktopEnvironment::Unknown
  /// - iOS: ❌ Not applicable - Always returns DesktopEnvironment::Unknown
  /// - OpenHarmony: ❌ Not applicable - Always returns DesktopEnvironment::Unknown
  DesktopEnvironment getDesktopEnvironment() {
    final raw = c.native_device_info_get_desktop_environment();
    return DesktopEnvironment.fromValue(raw.value);
  }

  /// Resolve a Linux desktop environment from a caller-supplied environment list.
  ///
  /// Pure, portable resolver that inspects the provided `KEY=value` entries and `os_name` without reading the current process environment. Explicit session variables take precedence over OS name fallbacks.
  ///
  /// - `environment`: List of environment entries in `KEY=value` format.
  /// - `osName`: Operating system or distribution name for fallback detection.
  ///
  /// Returns: The resolved DesktopEnvironment, or DesktopEnvironment::Unknown if unrecognized.
  DesktopEnvironment resolveDesktopEnvironment(
    List<String> environment,
    String osName,
  ) {
    final environmentItems = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(
      environment.length,
    );
    for (var i = 0; i < environment.length; i++) {
      environmentItems[i] = environment[i].toNativeUtf8().cast<ffi.Char>();
    }
    final environmentList = pkg_ffi.calloc<c.native_string_list_t>();
    environmentList.ref.items = environmentItems;
    environmentList.ref.count = environment.length;
    final osNameNative = osName.toNativeUtf8().cast<ffi.Char>();
    final raw = c.native_device_info_resolve_desktop_environment(
      environmentList.ref,
      osNameNative,
    );
    for (var i = 0; i < environment.length; i++) {
      pkg_ffi.calloc.free(environmentItems[i]);
    }
    pkg_ffi.calloc.free(environmentItems);
    pkg_ffi.calloc.free(environmentList);
    pkg_ffi.calloc.free(osNameNative);
    return DesktopEnvironment.fromValue(raw.value);
  }

  /// Whether direct touch input detection is available on this host. Returns false when the platform cannot report touchscreen capability.
  ///
  /// **Note:** Platform availability:
  /// - macOS: Supported, reports no touchscreen.
  /// - Windows: Uses the system touch contact count.
  /// - Linux: Requires readable input device information in sysfs.
  /// - Android: Requires an initialized application context.
  /// - iOS: Supported for phones and tablets.
  /// - OpenHarmony: Uses device form factor.
  /// - WASI: Unsupported.
  bool isTouchInputDetectionSupported() {
    return c.native_device_info_is_touch_input_detection_supported();
  }

  /// Whether the device has direct touch input, excluding trackpads. Returns false when unavailable. See IsTouchInputDetectionSupported().
  bool hasTouchInput() {
    return c.native_device_info_has_touch_input();
  }

  /// Get the kernel version.
  ///
  /// - macOS / iOS / Linux / Android / OHOS: the uname release, e.g. "23.5.0"
  /// - Windows: same as GetOsVersion()
  ///
  /// Returns: The kernel version, or "" if unavailable.
  String? getKernelVersion() {
    final resultPointer = c.native_device_info_get_kernel_version();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Get the processor architecture of the running process.
  ///
  /// E.g. "arm64", "x86_64".
  ///
  /// Returns: The architecture, or "" if unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: uname machine; OS-reported architecture may reflect translation.
  /// - Windows: native system architecture from GetNativeSystemInfo, which can differ from this process under compatibility/emulation.
  /// - Linux: uname machine, which may differ from the process ABI.
  /// - Android: uname machine, which may differ from the process ABI.
  /// - iOS: compiler target architecture (arm64/x86_64); unknown targets return empty.
  /// - OHOS: compiler target architecture (aarch64/x86_64/arm/i686), independent of the kernel's machine value or supported ABI list. Unknown targets return empty. This describes the running library's process ABI.
  String? getArchitecture() {
    final resultPointer = c.native_device_info_get_architecture();
    return NativeFfi.consumeCString(resultPointer);
  }
}
