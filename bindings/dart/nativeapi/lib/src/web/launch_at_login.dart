// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'unsupported.dart';

/// Manage launching the application at user login (cross-platform).
///
/// LaunchAtLogin provides a unified API to enable or disable starting your application automatically when the user logs in. The actual mechanism is platform-specific, but this class abstracts away those differences.
///
/// Platform implementations:
/// - Windows: HKCU\Software\Microsoft\Windows\CurrentVersion\Run registry key, and the matching Explorer\StartupApproved\Run flag so that an entry the user switched off in Task Manager reads as disabled. An app running from an MSIX package sees a virtualized registry instead, so there it is a shortcut in the user's Startup folder.
/// - macOS: ServiceManagement SMAppService for the main app or bundled login item helpers
/// - Linux (XDG): ~/.config/autostart/\[app_id\].desktop
/// - Android/iOS: Not supported (returns false from IsSupported/operations)
/// - OpenHarmony: Current-bundle startup status through the public API 21+ SDK. Programmatic registration is unavailable: IsSupported/Enable/Disable return false. Metadata can be recorded; arbitrary executables are unsupported.
///
/// Notes:
/// - This API is intended for desktop environments. On mobile platforms this API is typically unsupported by design. Methods will fail gracefully.
/// - You can let the implementation determine the current executable path, or call SetProgram() to customize the target binary and arguments recorded in the OS where the platform supports arbitrary launch commands. On macOS, SMAppService can only register the main app or a bundled helper, so a custom executable path is not supported and arguments are never delivered.
/// - Some platforms may require application-specific permissions or entitlements (e.g., sandbox restrictions on macOS). In such cases, operations may fail.
///
/// Typical usage:
///
/// ```cpp
/// using namespace nativeapi;
///
/// if (LaunchAtLogin::IsSupported()) {
///   LaunchAtLogin launch_at_login("com.example.myapp", "MyApp");
///   // Optionally override the program and arguments where supported:
///   launch_at_login.SetProgram("/usr/local/bin/myapp", {"--minimized"});
///
///   launch_at_login.Enable();
///   bool enabled = launch_at_login.IsEnabled(); // should be true
/// }
/// ```
class LaunchAtLogin {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  LaunchAtLogin.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  LaunchAtLogin.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Construct a LaunchAtLogin manager with default identifier and display name.
  ///
  /// The default identifier and display name are implementation-defined. Typically, the identifier is derived from the current process/bundle information, and the display name is derived from the application or executable name.
  ///
  /// Returns `null` if the native side failed.
  static LaunchAtLogin? create() => unsupported();

  /// Construct a LaunchAtLogin manager with a custom identifier.
  ///
  /// Recommendation: Use a reverse-DNS identifier when possible, e.g., "com.example.myapp".
  ///
  /// - `id`: A stable, unique identifier for your app. Examples:
  /// - Windows: used as the registry value name, e.g., "MyApp"
  /// - macOS: bundle identifier for a bundled LoginItem helper, e.g., "com.example.myapp.Helper"; the default constructor registers the main app
  /// - Linux: used as the .desktop file name (without extension), e.g., "myapp"
  ///
  /// Returns `null` if the native side failed.
  static LaunchAtLogin? createWithId(String id) => unsupported();

  /// Construct a LaunchAtLogin manager with a custom identifier and display name.
  ///
  /// - `id`: Stable, unique identifier (see above).
  /// - `displayName`: Human-readable name shown in OS surfaces where applicable.
  ///
  /// Returns `null` if the native side failed.
  static LaunchAtLogin? createWithIdAndDisplayName(
    String id,
    String displayName,
  ) => unsupported();

  /// Check whether launch-at-login is supported on this platform.
  ///
  /// Returns: true if programmatic startup registration is supported; false otherwise. OpenHarmony can still query the current bundle status through IsEnabled(), but its public SDK has no registration controls, so this method returns false.
  static bool isSupported() => unsupported();

  /// Get the unique identifier associated with this LaunchAtLogin instance.
  ///
  /// Returns: The identifier string.
  String? get id => unsupported();

  /// Get the human-readable display name used where applicable.
  ///
  /// Returns: The display name string.
  String? get displayName => unsupported();

  /// Set a human-readable display name used where applicable.
  ///
  /// Some platforms surface a name in their UI (e.g., Linux .desktop Name).
  ///
  /// - `displayName`: The human-readable name.
  ///
  /// Returns: true if the value was stored locally; does not change OS registration until Enable().
  ///
  /// **Note:** Platform availability:
  /// - macOS: ⚠️ Metadata only; ServiceManagement uses the bundle label.
  /// - Windows: ✅ Stored locally; used for packaged-app startup shortcuts.
  /// - Linux: ✅ Stored locally; written to the XDG entry by Enable().
  /// - Android: ❌ Always returns false.
  /// - iOS: ❌ Always returns false.
  /// - OpenHarmony: ⚠️ Metadata only; Settings continues to use the bundle label.
  bool setDisplayName(String displayName) => unsupported();

  /// Set the program (executable) path and optional arguments used to launch at login.
  ///
  /// If not set, implementations will try to use the current process executable path. On platforms that require a single string (e.g., Windows registry), arguments will be encoded appropriately (quoted when needed). On Linux, arguments are stored in the .desktop Exec line. On macOS, SMAppService does not support arbitrary executable paths or arguments for main-app login items.
  ///
  /// - `executablePath`: Absolute path to the executable to run on login.
  /// - `arguments`: Optional arguments; order is preserved.
  ///
  /// Returns: true if stored locally; does not change OS registration until Enable().
  ///
  /// **Note:** Platform availability:
  /// - macOS: ⚠️ Recorded only - SMAppService starts the app bundle; naming the running application registers it whatever the identifier says, any other path makes Enable() fail, and arguments are never delivered
  /// - Windows: ✅ Fully supported - written as a quoted command line
  /// - Linux: ✅ Fully supported - written to the .desktop Exec line
  /// - Android: ❌ Not applicable - Always ignored
  /// - iOS: ❌ Not applicable - Always ignored
  /// - OpenHarmony: ❌ Not applicable - Always ignored
  bool setProgram(String executablePath, List<String> arguments) =>
      unsupported();

  /// Get the currently configured executable path used to launch at login.
  ///
  /// This returns the locally configured value (not necessarily what is stored in the OS). If never set explicitly and cannot be resolved from the current process, it may be empty.
  ///
  /// Returns: Executable path string (may be empty).
  String? get executablePath => unsupported();

  /// Get the currently configured arguments used to launch at login.
  ///
  /// This returns the locally configured value (not necessarily what is stored in the OS).
  ///
  /// Returns: Vector of arguments (may be empty).
  List<String> get arguments => unsupported();

  /// Enable launch-at-login for the configured program and arguments.
  ///
  /// If no program was explicitly set via SetProgram(), the implementation will attempt to resolve the current executable path and use that as the program to start.
  ///
  /// Returns: true on success; false on error or when unsupported.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ⚠️ Recorded only - fails when the user has denied the app in System Settings, or when SetProgram() named an executable that is not this application
  /// - Windows: ✅ Fully supported - also clears the Task Manager "disabled" flag
  /// - Linux: ✅ Fully supported
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ❌ Not applicable - Always returns false
  bool enable() => unsupported();

  /// Disable launch-at-login.
  ///
  /// Returns: true on success; false on error or when unsupported.
  bool disable() => unsupported();

  /// Query whether launch-at-login is currently enabled for this manager's identifier.
  ///
  /// This checks the platform-specific mechanism for an entry under this manager's identifier. It does not compare the registered command against the program and arguments currently configured: an entry written by an older version of the app, from a different path, still reads as enabled.
  ///
  /// Returns: true if currently enabled; false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Reads the main app or bundled helper registration status.
  /// - Windows: ✅ Reads the registration and applicable user-disabled state.
  /// - Linux: ✅ Reads the XDG autostart registration.
  /// - Android: ❌ Always returns false.
  /// - iOS: ❌ Always returns false.
  /// - OpenHarmony: ⚠️ Reads only the current bundle through the initialized UI environment. Worker calls await the actual SDK Promise; UI calls request a refresh and return the last completed value for that environment, initially false. Missing host, invalid/foreign identifier and SDK failure return false. Enable/Disable remain unavailable; the user controls startup in Settings.
  bool get isEnabled => unsupported();
}
