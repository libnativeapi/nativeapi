// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/event_request.dart';
import 'image.dart';
import 'menu.dart';
import 'window.dart';

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// Raw C enum conversion for [LogLevel].
extension LogLevelNativeRaw on LogLevel {
  /// The corresponding raw C enum value.
  c.native_log_level_t get raw => c.native_log_level_t.fromValue(value);
}

/// Raw C enum conversion for [SystemShutdownReason].
extension SystemShutdownReasonNativeRaw on SystemShutdownReason {
  /// The corresponding raw C enum value.
  c.native_system_shutdown_reason_t get raw =>
      c.native_system_shutdown_reason_t.fromValue(value);
}

/// Raw C enum conversion for [SystemSessionChangeReason].
extension SystemSessionChangeReasonNativeRaw on SystemSessionChangeReason {
  /// The corresponding raw C enum value.
  c.native_system_session_change_reason_t get raw =>
      c.native_system_session_change_reason_t.fromValue(value);
}

/// Raw C enum conversion for [ApplicationLifecyclePhase].
extension ApplicationLifecyclePhaseNativeRaw on ApplicationLifecyclePhase {
  /// The corresponding raw C enum value.
  c.native_application_lifecycle_phase_t get raw =>
      c.native_application_lifecycle_phase_t.fromValue(value);
}

/// Raw C enum conversion for [MemoryPressureLevel].
extension MemoryPressureLevelNativeRaw on MemoryPressureLevel {
  /// The corresponding raw C enum value.
  c.native_memory_pressure_level_t get raw =>
      c.native_memory_pressure_level_t.fromValue(value);
}

/// Resolved metadata and icon for an installed or running application.
///
/// Returned by Application::ResolveAppMetadata(). When the target application cannot be resolved, `identifier` and `name` are empty and `icon` is nullptr.
class ApplicationMetadata {
  /// Creates a [ApplicationMetadata] value.
  const ApplicationMetadata({
    required this.identifier,
    required this.name,
    this.icon,
  });

  /// Canonical platform identifier (bundle ID, executable filename, or desktop ID).
  final String? identifier;

  /// Human-readable application display name, or empty string when unavailable.
  final String? name;

  /// Resolved application icon, or nullptr when unavailable.
  final Image? icon;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ApplicationMetadata &&
          other.identifier == identifier &&
          other.name == name &&
          other.icon == icon);

  @override
  int get hashCode => Object.hash(identifier, name, icon);

  @override
  String toString() =>
      'ApplicationMetadata(identifier: $identifier, name: $name, icon: $icon)';

  /// Reads a [ApplicationMetadata] from its native C form.
  factory ApplicationMetadata.fromNative(c.native_application_metadata_t raw) =>
      ApplicationMetadata(
        identifier: NativeFfi.fromCString(raw.identifier),
        name: NativeFfi.fromCString(raw.name),
        icon: NativeFfi.retainOwned(raw.icon, Image.fromHandle),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_application_metadata_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_application_metadata_t>();
    pointer.ref.identifier = identifier == null
        ? ffi.nullptr
        : identifier!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.name = name == null
        ? ffi.nullptr
        : name!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.icon = icon?.nativeHandle ?? 0;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_application_metadata_t> pointer) {
    if (pointer.ref.identifier != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.identifier);
    }
    if (pointer.ref.name != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.name);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Snapshot of the operating system's currently active (frontmost) application.
///
/// Returned by Application::GetFrontmostApplication(). When the foreground application cannot be determined (for example on Wayland, mobile platforms, or when no window is focused), `process_id` is 0 and `identifier` and `name` are empty strings.
class FrontmostApplication {
  /// Creates a [FrontmostApplication] value.
  const FrontmostApplication({
    required this.processId,
    required this.identifier,
    required this.name,
  });

  /// Operating system process ID, or 0 when unavailable.
  final int processId;

  /// Platform application identifier, or empty string when unavailable:
  /// - macOS: bundle identifier (e.g. `com.apple.Terminal`), falling back to executable name.
  /// - Windows: executable filename (e.g. `Code.exe`), or empty if inaccessible.
  /// - Linux (X11): `WM_CLASS` instance name (falling back to class name or `/proc/<pid>/comm`).
  final String? identifier;

  /// Human-readable application display name, or empty string when unavailable.
  final String? name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FrontmostApplication &&
          other.processId == processId &&
          other.identifier == identifier &&
          other.name == name);

  @override
  int get hashCode => Object.hash(processId, identifier, name);

  @override
  String toString() =>
      'FrontmostApplication(processId: $processId, identifier: $identifier, name: $name)';

  /// Reads a [FrontmostApplication] from its native C form.
  factory FrontmostApplication.fromNative(
    c.native_frontmost_application_t raw,
  ) => FrontmostApplication(
    processId: raw.process_id,
    identifier: NativeFfi.fromCString(raw.identifier),
    name: NativeFfi.fromCString(raw.name),
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_frontmost_application_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_frontmost_application_t>();
    pointer.ref.process_id = processId;
    pointer.ref.identifier = identifier == null
        ? ffi.nullptr
        : identifier!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.name = name == null
        ? ffi.nullptr
        : name!.toNativeUtf8().cast<ffi.Char>();
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_frontmost_application_t> pointer,
  ) {
    if (pointer.ref.identifier != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.identifier);
    }
    if (pointer.ref.name != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.name);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Application lifecycle events
sealed class ApplicationEvent {
  /// Creates a [ApplicationEvent].
  const ApplicationEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static ApplicationEvent? fromNative(c.native_application_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_application_event_type_t
            .NATIVE_APPLICATION_EVENT_TYPE_STARTED
            .value) {
      return ApplicationStartedEvent();
    }
    if (raw.typeAsInt ==
        c
            .native_application_event_type_t
            .NATIVE_APPLICATION_EVENT_TYPE_EXITING
            .value) {
      return ApplicationExitingEvent(exitCode: raw.data.exiting.exit_code);
    }
    if (raw.typeAsInt ==
        c
            .native_application_event_type_t
            .NATIVE_APPLICATION_EVENT_TYPE_ACTIVATED
            .value) {
      return ApplicationActivatedEvent();
    }
    if (raw.typeAsInt ==
        c
            .native_application_event_type_t
            .NATIVE_APPLICATION_EVENT_TYPE_DEACTIVATED
            .value) {
      return ApplicationDeactivatedEvent();
    }
    if (raw.typeAsInt ==
        c
            .native_application_event_type_t
            .NATIVE_APPLICATION_EVENT_TYPE_QUIT_REQUESTED
            .value) {
      return ApplicationQuitRequestedEvent(
        request: EventRequest.borrowed(raw.data.quit_requested.request),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_application_event_type_t
            .NATIVE_APPLICATION_EVENT_TYPE_SYSTEM_BRIGHTNESS_CHANGED
            .value) {
      return ApplicationSystemBrightnessChangedEvent(
        brightness: Brightness.fromValue(
          raw.data.system_brightness_changed.brightnessAsInt,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_application_event_type_t
            .NATIVE_APPLICATION_EVENT_TYPE_SECOND_INSTANCE
            .value) {
      return ApplicationSecondInstanceEvent(
        arguments: NativeFfi.readStringList(raw.data.second_instance.arguments),
        workingDirectory: NativeFfi.fromCString(
          raw.data.second_instance.working_directory,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_application_event_type_t
            .NATIVE_APPLICATION_EVENT_TYPE_REOPENED
            .value) {
      return ApplicationReopenedEvent(
        hasVisibleWindows: raw.data.reopened.has_visible_windows,
      );
    }
    if (raw.typeAsInt ==
        c
            .native_application_event_type_t
            .NATIVE_APPLICATION_EVENT_TYPE_SYSTEM_SHUTDOWN
            .value) {
      return ApplicationSystemShutdownEvent(
        shutdownReason: SystemShutdownReason.fromValue(
          raw.data.system_shutdown.shutdown_reasonAsInt,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_application_event_type_t
            .NATIVE_APPLICATION_EVENT_TYPE_SYSTEM_SESSION_CHANGED
            .value) {
      return ApplicationSystemSessionChangedEvent(
        sessionChangeReason: SystemSessionChangeReason.fromValue(
          raw.data.system_session_changed.session_change_reasonAsInt,
        ),
        sessionId: raw.data.system_session_changed.session_id,
      );
    }
    if (raw.typeAsInt ==
        c
            .native_application_event_type_t
            .NATIVE_APPLICATION_EVENT_TYPE_RUNNING_APPLICATION_LAUNCHED
            .value) {
      return RunningApplicationLaunchedEvent(
        application: RunningApplication.borrowed(
          raw.data.running_application_launched.application,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_application_event_type_t
            .NATIVE_APPLICATION_EVENT_TYPE_RUNNING_APPLICATION_TERMINATED
            .value) {
      return RunningApplicationTerminatedEvent(
        application: RunningApplication.borrowed(
          raw.data.running_application_terminated.application,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_application_event_type_t
            .NATIVE_APPLICATION_EVENT_TYPE_LIFECYCLE_PHASE_CHANGED
            .value) {
      return ApplicationLifecyclePhaseChangedEvent(
        phase: ApplicationLifecyclePhase.fromValue(
          raw.data.lifecycle_phase_changed.phaseAsInt,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_application_event_type_t
            .NATIVE_APPLICATION_EVENT_TYPE_MEMORY_WARNING
            .value) {
      return ApplicationMemoryWarningEvent(
        level: MemoryPressureLevel.fromValue(
          raw.data.memory_warning.levelAsInt,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_application_event_type_t
            .NATIVE_APPLICATION_EVENT_TYPE_LOCALE_CHANGED
            .value) {
      return ApplicationLocaleChangedEvent(
        locale: NativeFfi.fromCString(raw.data.locale_changed.locale),
      );
    }
    return null;
  }
}

/// Event emitted when the application starts
final class ApplicationStartedEvent extends ApplicationEvent {
  /// Creates a [ApplicationStartedEvent].
  const ApplicationStartedEvent();
}

/// Event emitted when the application is about to exit
final class ApplicationExitingEvent extends ApplicationEvent {
  /// Creates a [ApplicationExitingEvent].
  const ApplicationExitingEvent({required this.exitCode});

  final int exitCode;
}

/// Event emitted when the application becomes the active foreground application.
///
/// Application activation is distinct from individual window focus, key/main window status, and child control focus: switching focus between two windows of this same application does not emit ApplicationDeactivatedEvent or ApplicationActivatedEvent. Once transitions settle, Application::IsActive() returns true.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Emitted on `NSApplicationDidBecomeActiveNotification`.
/// - Windows: ✅ Fully supported - Emitted when the foreground window transitions from outside this process to a window belonging to this process.
/// - Linux: ✅ Fully supported - Emitted when any top-level GTK window becomes active while the application was previously inactive.
/// - Android: ❌ Not implemented - Never emitted.
/// - iOS: ✅ Fully supported - Emitted on `UIApplicationDidBecomeActiveNotification`.
/// - OpenHarmony: ✅ Supported - Emitted when the owning UIAbility enters the visible foreground state.
final class ApplicationActivatedEvent extends ApplicationEvent {
  /// Creates a [ApplicationActivatedEvent].
  const ApplicationActivatedEvent();
}

/// Event emitted when the application loses foreground activation.
///
/// Emitted when foreground activation leaves this application for another application or when no window of this application remains active. Switching focus between two windows of this same application does not emit this event. Once transitions settle, Application::IsActive() returns false.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Emitted on `NSApplicationDidResignActiveNotification`.
/// - Windows: ✅ Fully supported - Emitted when the foreground window transitions from this process to another process or none.
/// - Linux: ✅ Fully supported - Emitted after the last active top-level GTK window becomes inactive without another window of this app taking focus.
/// - Android: ❌ Not implemented - Never emitted.
/// - iOS: ✅ Fully supported - Emitted on `UIApplicationWillResignActiveNotification`.
/// - OpenHarmony: ✅ Supported - Emitted when the owning UIAbility enters the background or is hidden at the application level.
final class ApplicationDeactivatedEvent extends ApplicationEvent {
  /// Creates a [ApplicationDeactivatedEvent].
  const ApplicationDeactivatedEvent();
}

/// Event emitted when the application receives a quit request
///
/// Programmatic Quit() and macOS native quit queries supply a shared, cancelable request. Native termination that must continue supplies a noncancelable request. An existing host retains its final termination decision.
final class ApplicationQuitRequestedEvent extends ApplicationEvent {
  /// Creates a [ApplicationQuitRequestedEvent].
  const ApplicationQuitRequestedEvent({required this.request});

  /// Gets the shared quit confirmation request.
  ///
  /// Returns: The shared request supplied by the producer.
  final EventRequest request;
}

/// Event emitted when the operating system's light or dark appearance changes.
final class ApplicationSystemBrightnessChangedEvent extends ApplicationEvent {
  /// Creates a [ApplicationSystemBrightnessChangedEvent].
  const ApplicationSystemBrightnessChangedEvent({required this.brightness});

  /// Gets the operating system's new appearance.
  ///
  /// Returns: Brightness::Light or Brightness::Dark.
  final Brightness brightness;
}

/// Event emitted on the primary instance when a second instance launches.
///
/// Dispatched on the main/UI thread when another process calls Application::RequestSingleInstanceLock() with the same identifier while this process holds the lock.
final class ApplicationSecondInstanceEvent extends ApplicationEvent {
  /// Creates a [ApplicationSecondInstanceEvent].
  const ApplicationSecondInstanceEvent({
    required this.arguments,
    required this.workingDirectory,
  });

  /// Gets the command-line arguments forwarded by the second instance.
  ///
  /// Returns: Vector of UTF-8 argument strings.
  final List<String> arguments;

  /// Gets the working directory of the second instance when it launched.
  ///
  /// Returns: UTF-8 working directory path, or empty string if unavailable.
  final String? workingDirectory;
}

/// AppKit received a reopen request, for example a click on the Dock icon. The host delegate keeps its normal handling. Only macOS emits this event.
final class ApplicationReopenedEvent extends ApplicationEvent {
  /// Creates a [ApplicationReopenedEvent].
  const ApplicationReopenedEvent({required this.hasVisibleWindows});

  /// Returns false if no windows were visible when the app reopened.
  final bool hasVisibleWindows;
}

/// Event emitted when the operating system initiates shutdown, restart, or logoff.
///
/// - On macOS, emitted on `NSWorkspaceWillPowerOffNotification` (reports `SystemShutdownReason::Shutdown`, as AppKit does not distinguish shutdown/restart from logoff).
/// - On Windows, emitted when the hidden application monitor window receives `WM_QUERYENDSESSION`, returning `TRUE` so the operating system shutdown is not blocked.
/// - On Linux, emitted on `systemd-logind` `PrepareForShutdown(true)` (`Shutdown`) and when the current logind session `State` transitions to `"closing"` (`Logoff`).
///
/// **Note:** Platform availability:
/// - macOS: ✅ Supported - Emitted on `NSWorkspaceWillPowerOffNotification`
/// - Windows: ✅ Fully supported - Emitted on `WM_QUERYENDSESSION`
/// - Linux: ✅ Supported - Emitted via `systemd-logind` D-Bus signals
/// - Android: ❌ Not implemented - Never emitted
/// - iOS: ❌ Not implemented - Never emitted
/// - OpenHarmony: ❌ Not implemented - Never emitted
final class ApplicationSystemShutdownEvent extends ApplicationEvent {
  /// Creates a [ApplicationSystemShutdownEvent].
  const ApplicationSystemShutdownEvent({required this.shutdownReason});

  /// Gets the reason the session or system is ending.
  ///
  /// Returns: SystemShutdownReason::Shutdown, SystemShutdownReason::Logoff, or Unknown.
  final SystemShutdownReason shutdownReason;
}

/// Event emitted when the user session changes state, such as switching user accounts or locking and unlocking the desktop.
///
/// - On macOS, emitted on `NSWorkspaceSessionDidBecomeActiveNotification` (`ConsoleConnect`), `NSWorkspaceSessionDidResignActiveNotification` (`ConsoleDisconnect`), and `com.apple.screenIsLocked` / `com.apple.screenIsUnlocked` (`SessionLock` / `SessionUnlock`).
/// - On Windows, emitted when the hidden application monitor window receives `WM_WTSSESSION_CHANGE` (registered via `WTSRegisterSessionNotification` for the current session).
/// - On Linux, emitted via `systemd-logind` session `Lock`/`Unlock` signals and `PropertiesChanged` (`LockedHint`, `Active`), as well as `org.freedesktop.ScreenSaver` / `org.gnome.ScreenSaver` `ActiveChanged` signals on the session bus.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Supported - Emitted on NSWorkspace session and screen lock/unlock notifications
/// - Windows: ✅ Fully supported - Emitted on `WM_WTSSESSION_CHANGE`
/// - Linux: ✅ Supported - Emitted via `systemd-logind` and ScreenSaver D-Bus signals
/// - Android: ❌ Not implemented - Never emitted
/// - iOS: ❌ Not implemented - Never emitted
/// - OpenHarmony: ❌ Not implemented - Never emitted
final class ApplicationSystemSessionChangedEvent extends ApplicationEvent {
  /// Creates a [ApplicationSystemSessionChangedEvent].
  const ApplicationSystemSessionChangedEvent({
    required this.sessionChangeReason,
    required this.sessionId,
  });

  /// Gets the reason the user session changed.
  ///
  /// Returns: The session change reason.
  final SystemSessionChangeReason sessionChangeReason;

  /// Gets the operating system session identifier, or -1 if unavailable.
  ///
  /// Returns: Session ID reported by the platform, or -1.
  final int sessionId;
}

/// Event emitted when another desktop application finishes launching.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Emitted on `NSWorkspaceDidLaunchApplicationNotification`
/// - Windows: ⚠️ Not monitored - Never emitted
/// - Linux: ⚠️ Not monitored - Never emitted
/// - Android: ❌ Not applicable - Never emitted
/// - iOS: ❌ Not applicable - Never emitted
/// - OpenHarmony: ❌ Not applicable - Never emitted
final class RunningApplicationLaunchedEvent extends ApplicationEvent {
  /// Creates a [RunningApplicationLaunchedEvent].
  const RunningApplicationLaunchedEvent({required this.application});

  /// Gets the snapshot of the launched application.
  final RunningApplication application;
}

/// Event emitted when another desktop application terminates.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Emitted on `NSWorkspaceDidTerminateApplicationNotification`
/// - Windows: ⚠️ Not monitored - Never emitted
/// - Linux: ⚠️ Not monitored - Never emitted
/// - Android: ❌ Not applicable - Never emitted
/// - iOS: ❌ Not applicable - Never emitted
/// - OpenHarmony: ❌ Not applicable - Never emitted
final class RunningApplicationTerminatedEvent extends ApplicationEvent {
  /// Creates a [RunningApplicationTerminatedEvent].
  const RunningApplicationTerminatedEvent({required this.application});

  /// Gets the snapshot of the terminated application.
  final RunningApplication application;
}

/// Event emitted when the application transitions between lifecycle phases.
///
/// On mobile platforms (Android, iOS, OpenHarmony), moving the application to the background and returning to the foreground dispatches transitions in `Active -> Inactive -> Background -> Active` order on the main thread.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Supported - Tracks NSApplication activation and hide/unhide notifications
/// - Windows: ⚠️ Partial - Tracks foreground activation (`Active` / `Inactive`)
/// - Linux: ⚠️ Partial - Tracks GTK activation (`Active` / `Inactive`)
/// - Android: ✅ Fully supported - Driven by Activity lifecycle callbacks via NativeApiHost
/// - iOS: ✅ Fully supported - Driven by UIApplication lifecycle notifications
/// - OpenHarmony: ✅ Fully supported - Driven by UIAbility lifecycle callbacks
final class ApplicationLifecyclePhaseChangedEvent extends ApplicationEvent {
  /// Creates a [ApplicationLifecyclePhaseChangedEvent].
  const ApplicationLifecyclePhaseChangedEvent({required this.phase});

  /// Gets the new application lifecycle phase.
  ///
  /// Returns: The current ApplicationLifecyclePhase.
  final ApplicationLifecyclePhase phase;
}

/// Event emitted when the operating system warns of low available memory.
///
/// **Note:** Platform availability:
/// - macOS: ❌ Not implemented - Never emitted
/// - Windows: ❌ Not implemented - Never emitted
/// - Linux: ❌ Not implemented - Never emitted
/// - Android: ✅ Fully supported - Driven by ComponentCallbacks2.onTrimMemory / onLowMemory
/// - iOS: ✅ Fully supported - Emits Critical on UIApplicationDidReceiveMemoryWarningNotification
/// - OpenHarmony: ✅ Fully supported - Driven by UIAbility.onMemoryLevel
final class ApplicationMemoryWarningEvent extends ApplicationEvent {
  /// Creates a [ApplicationMemoryWarningEvent].
  const ApplicationMemoryWarningEvent({required this.level});

  /// Gets the reported memory pressure severity.
  ///
  /// Returns: MemoryPressureLevel::Moderate, Low, or Critical.
  final MemoryPressureLevel level;
}

/// Event emitted when the operating system's active locale changes.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Observed via NSCurrentLocaleDidChangeNotification
/// - Windows: ✅ Fully supported - Observed via WM_SETTINGCHANGE ("intl")
/// - Linux: ❌ Not implemented - Never emitted
/// - Android: ✅ Fully supported - Observed via Configuration changes
/// - iOS: ✅ Fully supported - Observed via NSCurrentLocaleDidChangeNotification
/// - OpenHarmony: ✅ Fully supported - Observed via UIAbility.onConfigurationUpdate
final class ApplicationLocaleChangedEvent extends ApplicationEvent {
  /// Creates a [ApplicationLocaleChangedEvent].
  const ApplicationLocaleChangedEvent({required this.locale});

  /// Gets the updated normalized BCP-47 system locale tag (e.g. "zh-Hans-CN", "en-US").
  ///
  /// Returns: Normalized BCP-47 locale tag string.
  final String? locale;
}

/// Immutable process snapshot of a running desktop application.
///
/// Returned by Application::GetRunningApplications() and AudioCapturer::GetRunningApplications(). Identifiers can repeat across processes and process IDs can be reused after exit.
class RunningApplication extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  RunningApplication.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_running_application_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  RunningApplication.borrowed(super.nativeHandle) : super.borrowed();

  /// Returns the operating system process ID.
  int get processId {
    return c.native_running_application_get_process_id(nativeHandle);
  }

  /// Returns the bundle ID or platform application identifier, empty if unknown.
  String? get identifier {
    final resultPointer = c.native_running_application_get_identifier(
      nativeHandle,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the localized display name when available.
  String? get name {
    final resultPointer = c.native_running_application_get_name(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the application icon, or nullptr if unavailable.
  Image? get icon {
    final handle = c.native_running_application_get_icon(nativeHandle);
    if (handle == 0) return null;
    return Image.fromHandle(handle);
  }

  /// Returns false when this was not the foreground app or focus is unknown.
  bool get isFrontmost {
    return c.native_running_application_is_frontmost(nativeHandle);
  }
}

/// Application is a singleton class that manages the application lifecycle
///
/// The Application class provides centralized management of application-wide state, lifecycle events, and coordination between different managers. It follows the singleton pattern to ensure there's only one application instance throughout the application lifetime.
///
/// Key features:
/// - Singleton pattern ensures single application instance
/// - Event-driven architecture for application lifecycle notifications
/// - Cross-platform application management
/// - Integration with existing managers (WindowManager, DisplayManager, etc.)
/// - Thread-safe access to the singleton instance
/// - Automatic cleanup of resources on destruction
///
/// **Note:** This class is thread-safe for singleton access, but individual operations may require additional synchronization depending on the platform implementation.
///
/// **Note:** OpenHarmony hosts initialize the ArkTS UI environment, attach their owning UIAbilityContext and forward actual onCreate/onForeground/onBackground/onDestroy callbacks through the platform-internal application bridge. One owning UIAbility is tracked per linked core/UI environment; this does not manage other Abilities or forcibly kill the application's processes. Subscribe before onCreate to observe ApplicationStartedEvent. State queries and appearance calls marshal worker calls to the initialized UI environment.
class Application {
  const Application._();

  /// The shared instance backed by the native singleton.
  static const Application instance = Application._();

  /// Read a UTF-8 variable from the current process environment. Returns an empty string for a defined empty value and no value for an unset or invalid name. Names cannot contain '=' or embedded NULs.
  ///
  /// **Note:** Platform availability:
  /// - macOS: Process environment, including launch-time variables.
  /// - Windows: Unicode process environment, case-insensitive names.
  /// - Linux: Process environment.
  /// - Android: Native process environment.
  /// - iOS: Process environment.
  /// - OpenHarmony: Native process environment.
  /// - WASI: Always returns no value.
  String? getEnvironmentValue(String name) {
    final nameNative = name.toNativeUtf8().cast<ffi.Char>();
    final resultPointer = c.native_application_get_environment_value(
      nameNative,
    );
    pkg_ffi.calloc.free(nameNative);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Sets the runtime process application identifier.
  ///
  /// This sets the current process's runtime identity (such as the Windows explicit AppUserModelID used for taskbar grouping and notifications), which is explicitly distinct from AppInfo::GetIdentifier() (the static packaged bundle or package identifier).
  ///
  /// Call early during startup before creating windows. Rejects empty strings, strings containing embedded NUL bytes, ASCII spaces, invalid UTF-8, or identifiers exceeding the platform maximum length (128 UTF-16 code units on Windows).
  ///
  /// - `identifier`: Non-empty UTF-8 runtime process identifier (e.g. "Company.Product.SubProduct").
  ///
  /// Returns: true if the runtime process identifier was applied; false if `identifier` is invalid, the OS call failed, or the platform does not support setting a runtime process identifier.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not supported - Runtime process identity override is not supported; always returns false.
  /// - Windows: ✅ Fully supported - Calls `SetCurrentProcessExplicitAppUserModelID`.
  /// - Linux: ❌ Not supported - Runtime process identity override is not supported; always returns false.
  /// - Android: ❌ Not applicable - Always returns false.
  /// - iOS: ❌ Not applicable - Always returns false.
  /// - OpenHarmony: ❌ Not applicable - Always returns false.
  /// - WASI: ❌ Not applicable - Always returns false.
  bool setIdentifier(String identifier) {
    if (identifier.codeUnits.contains(0)) {
      return false;
    }
    final identifierNative = identifier.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_application_set_identifier(identifierNative);
    pkg_ffi.calloc.free(identifierNative);
    return result;
  }

  /// Gets the current runtime process application identifier.
  ///
  /// Strictly read-only with no side effects. Distinct from AppInfo::GetIdentifier(), which reports static package metadata.
  ///
  /// Returns: The current runtime process identifier (UTF-8), or an empty string when none has been set or the platform does not support it.
  ///
  /// **See also:** SetIdentifier() for platform availability.
  String? getIdentifier() {
    final resultPointer = c.native_application_get_identifier();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Run the application main event loop
  ///
  /// Starts the main event loop and blocks until Quit() stops it. This method handles platform-specific event processing and coordination between different managers.
  ///
  /// ```cpp
  /// auto& app = Application::GetInstance();
  /// int exit_code = app.Run();
  /// ```
  ///
  /// Returns: The exit code passed to Quit()
  ///
  /// **Note:** OpenHarmony's UIAbility owns the event loop. This method returns -1 without starting a nested loop; use the host lifecycle bridge instead.
  int run() {
    return c.native_application_run();
  }

  /// Run the application with the specified window
  ///
  /// Starts the main event loop with the given window and blocks until Quit() stops it. This method sets the window as the primary window and starts the event loop.
  ///
  /// ```cpp
  /// auto& app = Application::GetInstance();
  /// auto window = std::make_shared<Window>();
  /// int exit_code = app.Run(window);
  /// ```
  ///
  /// - `window`: The window to run the application with
  ///
  /// Returns: The exit code passed to Quit(), or -1 when `window` is null
  ///
  /// **Note:** On OpenHarmony the host owns the event loop: always returns -1, without changing the primary window or starting another loop.
  int runWithWindow(Window? window) {
    return c.native_application_run_with_window(window?.nativeHandle ?? 0);
  }

  /// Request the application to quit
  ///
  /// Emits ApplicationQuitRequestedEvent with a cancelable EventRequest. A listener can Cancel() or Defer() it for asynchronous confirmation. Only after every listener has finished and every deferred decision has accepted does the event loop stop: Run() returns `exit_code` after emitting ApplicationExitingEvent, and the process keeps going. Windows stay open until released. Callable from any thread: the request is carried over to the main thread, where the events are emitted. Repeated Quit() calls during confirmation share the pending request and update its exit code. A cancelled request leaves the application running; a later Quit() starts a fresh request. Exceptions during request dispatch cancel it. A failed main-thread dispatch does not quit from a worker.
  ///
  /// When the loop is not Run()'s own (a host such as a Flutter runner owns it), there is nothing to return to and the process ends instead, after ApplicationExitingEvent: on macOS through -\[NSApplication terminate:\], which exits with status 0 whatever `exit_code` is after the host delegate allows termination (the host may cancel or defer); on Linux with `exit_code`; on Windows the main thread's windows are destroyed while the host's loop still runs (a Flutter view shuts its engine down then), and the loop gets WM_QUIT and ends it.
  ///
  /// On macOS, a native AppKit quit query (Cmd+Q, Dock Quit, or an eligible system request) also emits a cancelable ApplicationQuitRequestedEvent. Native approval resumes the existing host's decision; the host may still refuse or defer. Duplicate attempts share the pending confirmation through the host's asynchronous reply. Mandatory termination only emits a noncancelable request, invalidates pending votes, and continues. Allowed native termination ends the process without Run() returning.
  ///
  /// ```cpp
  /// auto& app = Application::GetInstance();
  /// app.Quit(0);  // Quit with success code
  /// ```
  ///
  /// - `exitCode`: The exit code to use when quitting (default: 0)
  ///
  /// **Note:** Platform availability:
  /// - macOS: Supported - cancelable programmatic and native quit queries, then the host decision
  /// - Windows: Supported - cancelable Quit(), then the native loop stops
  /// - Linux: Supported - cancelable Quit(), then the native loop stops
  /// - Android: Not applicable - ignored; the Activity owns its lifecycle
  /// - iOS: Not applicable - ignored; UIApplication owns its lifecycle
  /// - OpenHarmony: Supported - cancelable programmatic Quit(), then public UIAbilityContext.terminateSelf() for the attached owning Ability. Actual onDestroy emits ApplicationExitingEvent; the requested code is event data, not a process exit status. Required host destruction cannot be vetoed.
  void quit(int exitCode) {
    c.native_application_quit(exitCode);
  }

  /// Check if the application is currently running
  ///
  /// Returns: true if the application is running, false otherwise
  ///
  /// **Note:** OpenHarmony reports the attached owning UIAbility's actual creation / destruction state. Before lifecycle attachment or after environment cleanup it returns false; a background Ability remains running.
  bool isRunning() {
    return c.native_application_is_running();
  }

  /// Check if this is a single instance application
  ///
  /// Returns: true if only one instance is allowed, false otherwise
  ///
  /// **Note:** OpenHarmony reads ApplicationInfo.multiAppMode from the actual owning context. Multi-instance/clone modes, missing context or failed queries return false. A singleton Ability launch type alone is not treated as proof.
  bool isSingleInstance() {
    return c.native_application_is_single_instance();
  }

  /// Requests the application's single-instance lock for an identifier.
  ///
  /// Call early during startup before creating windows. If no other instance holds the lock for `identifier`, this process acquires it, begins listening for secondary launches, and returns true. Calling again with the same `identifier` while already holding the lock returns true.
  ///
  /// If another instance already holds the lock for `identifier`, `arguments` and this process's current working directory are forwarded to the primary instance—which receives ApplicationSecondInstanceEvent on its main/UI thread—and this call returns false so the secondary process can exit.
  ///
  /// - `identifier`: Non-empty unique identifier for the application lock (e.g. "com.example.myapp").
  /// - `arguments`: Optional command-line arguments to forward if a primary instance is already running.
  ///
  /// Returns: true if this process holds the single-instance lock; false if another instance already holds it, `identifier` is empty, this process already holds a lock for a different identifier, or the platform does not support single-instance locking.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Exclusive flock lock file and Unix domain socket IPC.
  /// - Windows: ✅ Fully supported - Per-session named mutex and named pipe IPC; secondary instances also grant foreground focus permission to the primary.
  /// - Linux: ✅ Fully supported - Exclusive flock lock file and Unix domain socket IPC (under XDG_RUNTIME_DIR, TMPDIR, or /tmp).
  /// - Android: ❌ Not applicable - Always returns false.
  /// - iOS: ❌ Not applicable - Always returns false (iOS apps are single instance).
  /// - OpenHarmony: ❌ Not applicable - Always returns false (managed by system multiAppMode).
  bool requestSingleInstanceLock(String identifier, List<String> arguments) {
    final identifierNative = identifier.toNativeUtf8().cast<ffi.Char>();
    final argumentsItems = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(
      arguments.length,
    );
    for (var i = 0; i < arguments.length; i++) {
      argumentsItems[i] = arguments[i].toNativeUtf8().cast<ffi.Char>();
    }
    final argumentsList = pkg_ffi.calloc<c.native_string_list_t>();
    argumentsList.ref.items = argumentsItems;
    argumentsList.ref.count = arguments.length;
    final result = c.native_application_request_single_instance_lock(
      identifierNative,
      argumentsList.ref,
    );
    pkg_ffi.calloc.free(identifierNative);
    for (var i = 0; i < arguments.length; i++) {
      pkg_ffi.calloc.free(argumentsItems[i]);
    }
    pkg_ffi.calloc.free(argumentsItems);
    pkg_ffi.calloc.free(argumentsList);
    return result;
  }

  /// Checks whether this process currently holds the single-instance lock.
  ///
  /// Returns: true if RequestSingleInstanceLock() succeeded and the lock has not been released, false otherwise.
  ///
  /// **See also:** RequestSingleInstanceLock() for platform availability.
  bool hasSingleInstanceLock() {
    return c.native_application_has_single_instance_lock();
  }

  /// Releases the single-instance lock if held by this process.
  ///
  /// Stops listening for secondary instances and releases the OS lock so another process can become the primary instance. Safe to call when no lock is held; also called automatically when Application shuts down.
  ///
  /// **See also:** RequestSingleInstanceLock() for platform availability.
  void releaseSingleInstanceLock() {
    c.native_application_release_single_instance_lock();
  }

  /// Shows the application again after Hide(), and makes it active.
  ///
  /// The windows that Hide() took away come back where they were, and the application moves to the front, as when the user picks it in the Dock. Calling it on an application that is not hidden only activates it.
  ///
  /// Returns: true if the application was shown, false where the platform has no application-level hiding
  ///
  /// **See also:** Hide() for platform availability.
  bool show() {
    return c.native_application_show();
  }

  /// Hides the application: all of its windows at once.
  ///
  /// This is the system's own hiding (Cmd+H on macOS), not Window::Hide() on every window: the system knows the application is hidden, so the Dock offers "Show" rather than "Hide", clicking the Dock icon brings the windows back, and the application that was active before gets the focus. Hiding a hidden application does nothing.
  ///
  /// The system hides the application asynchronously: right after this call IsVisible() may still return true. While the application is hidden, Window::IsVisible() returns false for its windows, and Window::Show() on one of them shows the whole application again.
  ///
  /// Returns: true if the application was hidden, false where the platform has no application-level hiding
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - -\[NSApplication hide:\], for an application without a Dock icon (SetDockIconVisible(false)) as well.
  /// - Windows: ❌ Not applicable - No application-level hiding; always returns false. Hide the windows with Window::Hide().
  /// - Linux: ❌ Not applicable - No application-level hiding; always returns false. Hide the windows with Window::Hide().
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ⚠️ The attached owning UIAbility uses public showAbility / hideAbility on a desktop with the status-bar capability. Add the application to the status bar first. The system hides/restores the Ability's window group; no per-window hide loop is substituted. The SDK removes the running Dock item while hidden; restore through Show, a status-icon action or a normal launcher activation. UI calls return submission status; workers wait for the SDK result. Pending requests, absent lifecycle/context, phone profiles, synchronous SDK errors and rejected worker requests return false. Actual visibility changes update IsVisible and activation events.
  bool hide() {
    return c.native_application_hide();
  }

  /// Checks if the application is visible, that is, not hidden.
  ///
  /// An application without any window on screen is still visible; only Hide(), or the user hiding the application through the system (Cmd+H, the Dock menu), makes this false.
  ///
  /// Returns: false while the application is hidden; always true where the platform has no application-level hiding
  ///
  /// **Note:** OpenHarmony combines owning-Ability foreground/background state with actual SDK application hiding. Native primary-window restoration (including an external launcher restore) clears that hidden state. An ordinary per-window Hide does not mark the application hidden. State changes precede activation events. Before lifecycle attachment or after destruction it returns false.
  ///
  /// **See also:** Hide() for platform availability.
  bool isVisible() {
    return c.native_application_is_visible();
  }

  /// Set the application icon
  ///
  /// Sets the application icon that appears in the dock (macOS), taskbar (Windows), or application list (Linux).
  ///
  /// - `iconPath`: Path to the icon file (UTF-8)
  ///
  /// Returns: true if the icon was set successfully, false otherwise
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Supported - The Dock icon, from any image file NSImage reads.
  /// - Windows: ⚠️ Current windows - An .ico file, set as the big (taskbar, Alt+Tab) and small (title bar) icon of every top-level window the application has now; windows created later keep the executable's icon. False when the file is no icon or there is no window yet.
  /// - Linux: ✅ Supported - Updates GTK window icons. Desktop shells may prefer the installed launcher icon.
  /// - Android: ❌ Not supported - Always returns false
  /// - iOS: ❌ Not supported - Always returns false; the icon comes from Info.plist
  /// - OpenHarmony: ⚠️ Desktop UIAbilityContext.setMissionWindowIcon updates the owning Ability's window, mission card and shortcut-bar snapshot icon. It does not change the installed launcher icon or another Ability's icon. Requires an initialized owning context and loaded main window. Images must be square, decodable and at most 128 MB as RGBA. Invalid paths/images and phone profiles return false. UI calls report submission; workers wait for SDK success. The original Image data is isolated from SDK ownership.
  bool setIcon(String iconPath) {
    final iconPathNative = iconPath.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_application_set_icon(iconPathNative);
    pkg_ffi.calloc.free(iconPathNative);
    return result;
  }

  /// Set the application icon from an in-memory Image.
  ///
  /// Passing nullptr resets the application icon back to its platform default (equivalent to ResetIcon()).
  ///
  /// - `image`: Image to display as the application icon, or nullptr to reset
  ///
  /// Returns: true if the icon was updated, false otherwise
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Sets `NSApp.applicationIconImage` and refreshes `[NSApp.dockTile display]`
  /// - Windows: ✅ Fully supported - Converts the Image to big/small `HICON` handles and applies via `WM_SETICON` on current top-level windows
  /// - Linux: ✅ Supported - Sets GTK 3's default icon or updates GTK 4 toplevel icons where the desktop supports them
  /// - Android: ❌ Not supported - Always returns false
  /// - iOS: ❌ Not supported - Always returns false
  /// - OpenHarmony: ⚠️ Desktop `setMissionWindowIcon` for square PixelMaps up to 128 MB RGBA
  bool setIconImage(Image? image) {
    return c.native_application_set_icon_image(image?.nativeHandle ?? 0);
  }

  /// Reset the application icon back to its default bundle or executable icon.
  ///
  /// Returns: true if the icon was reset successfully, false otherwise
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Sets `NSApp.applicationIconImage = nil` and refreshes `[NSApp.dockTile display]`
  /// - Windows: ✅ Fully supported - Clears custom `WM_SETICON` overrides on current top-level windows and frees owned `HICON`s
  /// - Linux: ✅ Supported - Clears the GTK application icon override
  /// - Android: ❌ Not supported - Always returns false
  /// - iOS: ❌ Not supported - Always returns false
  /// - OpenHarmony: ❌ Not supported - Always returns false
  bool resetIcon() {
    return c.native_application_reset_icon();
  }

  /// Sets whether closing the last window ends the application. Call on the UI thread.
  ///
  /// - `isEnabled`: Set false to stay resident until explicit quit.
  ///
  /// Returns: false if the policy could not be applied.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Overrides the delegate policy. Standalone default is false.
  /// - Windows: ⚠️ Controls primary-window destruction in Run(window), default true.
  /// - Linux: ✅ Controls the GTK application hold for Run(window), default true.
  /// - Android: ❌ Host controlled.
  /// - iOS: ❌ Host controlled.
  /// - OpenHarmony: ❌ Host controlled.
  bool setTerminateAfterLastWindowClosed(bool isEnabled) {
    return c.native_application_set_terminate_after_last_window_closed(
      isEnabled,
    );
  }

  /// Checks whether closing the last window terminates the application.
  ///
  /// Returns: false for resident applications and unsupported platforms.
  ///
  /// **See also:** SetTerminateAfterLastWindowClosed() for platform availability.
  bool shouldTerminateAfterLastWindowClosed() {
    return c.native_application_should_terminate_after_last_window_closed();
  }

  /// Checks whether this application is currently the active foreground application.
  ///
  /// This is a strictly read-only query that never activates the application or steals window/control focus. It reports application-level activation rather than individual window focus (`Window::IsFocused()`), key-window status (`Window::IsKeyWindow()`), main-window status (`Window::IsMainWindow()`), or child control focus (`View::IsFocused()`).
  ///
  /// Note that on macOS a non-activating panel (`Window::SetNonActivating(true)`) can be the key window (`IsKeyWindow() == true`, `IsFocused() == true`) while `Application::IsActive()` remains `false`. Once native activation transitions settle, `IsActive()` agrees with `ApplicationActivatedEvent` and `ApplicationDeactivatedEvent`.
  ///
  /// Returns: true when this application is currently active in the foreground; false when inactive or unsupported.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ AppKit activation state.
  /// - Windows: ✅ Foreground window belongs to this process.
  /// - Linux: ✅ At least one active GTK top-level window.
  /// - Android: ✅ Active when the top Activity is resumed.
  /// - iOS: ✅ Active when UIApplicationState is UIApplicationStateActive.
  /// - OpenHarmony: ✅ Active when the owning UIAbility is visible in the foreground.
  bool isActive() {
    return c.native_application_is_active();
  }

  /// Gets the application's current three-state lifecycle phase.
  ///
  /// Returns: Current ApplicationLifecyclePhase (`Active`, `Inactive`, or `Background`).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Active, Inactive, or Background (when hidden)
  /// - Windows: ⚠️ Partial - Active when foreground, Inactive otherwise
  /// - Linux: ⚠️ Partial - Active when a GTK window is active, Inactive otherwise
  /// - Android: ✅ Fully supported - Tracked via Activity lifecycle callbacks
  /// - iOS: ✅ Fully supported - Mirrors UIApplication.applicationState
  /// - OpenHarmony: ✅ Fully supported - Tracked via owning UIAbility lifecycle
  ApplicationLifecyclePhase getLifecyclePhase() {
    final raw = c.native_application_get_lifecycle_phase();
    return ApplicationLifecyclePhase.fromValue(raw.value);
  }

  /// Relinquishes application activation without hiding windows on the UI thread.
  ///
  /// Returns: false when unsupported or called off the macOS main thread.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Deactivates the application.
  /// - Windows: ❌ Foreground activation is managed by the system.
  /// - Linux: ❌ Activation is managed by the compositor.
  /// - Android: ❌ Not available.
  /// - iOS: ❌ Not available.
  /// - OpenHarmony: ❌ Not available.
  bool deactivate() {
    return c.native_application_deactivate();
  }

  /// Show or hide the dock icon (macOS only)
  ///
  /// On macOS, switching to regular policy activates the app to restore its menu bar. Switching to accessory policy relinquishes activation when no visible, non-minimized window can become key. This method has no effect on other platforms.
  ///
  /// - `visible`: true to show the dock icon, false to hide it
  ///
  /// Returns: true if the operation succeeded, false otherwise
  bool setDockIconVisible(bool visible) {
    return c.native_application_set_dock_icon_visible(visible);
  }

  /// Show a progress bar on the application's dock or taskbar icon.
  ///
  /// - `progress`: Fraction complete in the range 0.0 to 1.0. A negative value removes the progress bar; a value above 1.0 shows an indeterminate (busy) indicator where the platform supports one.
  ///
  /// Returns: true if the progress bar was updated, false otherwise
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Drawn on the Dock tile.
  /// - Windows: ✅ Fully supported - Shown on the taskbar button of the primary window (or the first window when no primary window is set). Values above 1.0 show the marquee style.
  /// - Linux: ⚠️ Partial - Sent as a com.canonical.Unity.LauncherEntry signal keyed on the desktop file named after the program name; honored by Unity, KDE Plasma, elementary and GNOME's Dash to Dock. Indeterminate is shown as full.
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ❌ Not applicable - Always returns false
  bool setProgressBar(double progress) {
    return c.native_application_set_progress_bar(progress);
  }

  /// Show a short text badge on the application's dock or taskbar icon.
  ///
  /// - `label`: Text to display, typically a count such as "3" or "99+". An empty string removes the badge. Keep it to a few characters.
  ///
  /// Returns: true if the badge was updated, false otherwise
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - The Dock tile badge; any text is allowed.
  /// - Windows: ✅ Fully supported - Rendered as a taskbar overlay icon on the primary window (or the first window when no primary window is set); only the first three characters fit.
  /// - Linux: ⚠️ Partial - Sent as a LauncherEntry count, so the label must be an integer; other text returns false. See SetProgressBar() for which desktops honor it.
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ⚠️ Numeric count - Uses UNUserNotificationCenter.setBadgeCount on iOS 16+ (or applicationIconBadgeNumber on older iOS). Accepts empty string or nonnegative integer text; other text returns false.
  /// - OpenHarmony: ⚠️ Public notificationManager.setBadgeNumber updates this application's numeric launcher badge. Accepts nonnegative ASCII decimal counts through INT32_MAX and the label "99+" (count 100). Empty or "0" clears the badge; counts above 99 render as "99+". Other text returns false. UI calls report submission; workers wait for SDK success. Notification / badge settings control actual display. No notification is published and notification authorization is not requested automatically.
  bool setBadgeLabel(String label) {
    final labelNative = label.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_application_set_badge_label(labelNative);
    pkg_ffi.calloc.free(labelNative);
    return result;
  }

  /// Gets the current application badge label text.
  ///
  /// Returns: The current badge text, or an empty string when no badge is set or the platform does not support badges.
  ///
  /// **See also:** SetBadgeLabel() for platform availability.
  String? getBadgeLabel() {
    final resultPointer = c.native_application_get_badge_label();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Force the light or dark appearance for the whole application.
  ///
  /// - `brightness`: The appearance to use; Brightness::System restores the operating system's setting
  ///
  /// Returns: true if the appearance was applied, false otherwise
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Sets the NSApplication appearance, which all windows and menus inherit.
  /// - Windows: ⚠️ Partial - Toggles the dark title bar and frame on every window that exists at the time of the call; windows created later are not updated. Application content is unaffected.
  /// - Linux: ✅ Fully supported - Sets the GTK prefer-dark-theme setting; when switching to light while a "-dark" theme variant is active, the light variant of that theme is selected. Brightness::System restores both.
  /// - Android: ✅ Supported - Uses UiModeManager.setApplicationNightMode (API 31+) or AppCompatDelegate.setDefaultNightMode when available.
  /// - iOS: ✅ Supported - Sets overrideUserInterfaceStyle on connected UIWindows (iOS 13+).
  /// - OpenHarmony: ✅ ApplicationContext.setColorMode() updates application resources. System restores the system mode. Requires the owning Ability's window/content to be loaded; a UIAbility-specific override takes precedence. Invalid values, missing initialized context or SDK exceptions return false.
  bool setBrightness(Brightness brightness) {
    return c.native_application_set_brightness(brightness.raw);
  }

  /// Gets the operating system's current light or dark appearance.
  ///
  /// This reads the system preference rather than any application override applied with SetBrightness(). Subscribe to ApplicationSystemBrightnessChangedEvent to observe runtime changes.
  ///
  /// Returns: Brightness::Light or Brightness::Dark when known, or Brightness::System when the platform cannot determine it.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Reads AppleInterfaceStyle and observes AppleInterfaceThemeChangedNotification.
  /// - Windows: ✅ Fully supported - Reads HKCU AppsUseLightTheme and observes WM_SETTINGCHANGE (ImmersiveColorSet).
  /// - Linux: ✅ Supported - Reads XDG Desktop Portal org.freedesktop.appearance color-scheme with GtkSettings fallback, and observes portal changes.
  /// - Android: ✅ Fully supported - Reads Configuration.uiMode / UiModeManager and observes Configuration changes.
  /// - iOS: ✅ Fully supported - Reads UIScreen.mainScreen.traitCollection and observes root-window trait collection changes on iOS 13+.
  /// - OpenHarmony: ✅ Fully supported - Reads owning Ability context.config.colorMode and observes onConfigurationUpdate.
  Brightness getSystemBrightness() {
    final raw = c.native_application_get_system_brightness();
    return Brightness.fromValue(raw.value);
  }

  /// Returns normalized BCP-47 system locale tag (e.g. "zh-Hans-CN", "en-US").
  ///
  /// Subscribe to ApplicationLocaleChangedEvent to observe runtime changes.
  ///
  /// Returns: Normalized BCP-47 locale tag, or an empty string if unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Reads NSLocale preferred languages / current locale
  /// - Windows: ✅ Fully supported - Reads GetUserDefaultLocaleName
  /// - Linux: ✅ Supported - Reads GLib language names / POSIX locale environment variables
  /// - Android: ✅ Fully supported - Reads Configuration locales / Locale.getDefault()
  /// - iOS: ✅ Fully supported - Reads NSLocale preferred languages / current locale
  /// - OpenHarmony: ✅ Fully supported - Reads context.config.language / @ohos.i18n
  String? getSystemLocale() {
    final resultPointer = c.native_application_get_system_locale();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns priority-ordered unique normalized UI language tags.
  ///
  /// Applies locale-style normalization (hyphen-separated language, script, and region subtags such as "zh-Hans-CN" or "en-US"), removes duplicates and POSIX sentinels ("C", "POSIX"), and preserves user preference order. Falls back to GetSystemLocale() when the preferred language list is empty.
  ///
  /// Returns: Priority-ordered vector of unique normalized language tags, or an empty vector if unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Reads NSLocale preferredLanguages
  /// - Windows: ✅ Fully supported - Reads GetUserPreferredUILanguages(MUI_LANGUAGE_NAME)
  /// - Linux: ✅ Supported - Reads GLib g_get_language_names()
  /// - Android: ✅ Fully supported - Reads Configuration.getLocales() (API 24+) / Configuration.locale
  /// - iOS: ✅ Fully supported - Reads NSLocale preferredLanguages
  /// - OpenHarmony: ✅ Supported - Reads @ohos.i18n.System.getPreferredLanguageList()
  /// - WASI: ⚠️ Fallback only - Falls back to GetSystemLocale()
  List<String> getPreferredLanguages() {
    final list = c.native_application_get_preferred_languages();
    return NativeFfi.consumeStringList(list);
  }

  /// Set the application menu bar
  ///
  /// Sets the application-wide menu bar that appears at the top of the screen. This is primarily used on macOS, but may have effects on other platforms.
  ///
  /// - `menu`: Shared pointer to the menu to set as the application menu
  ///
  /// Returns: true if the menu was set successfully, false otherwise
  bool setMenuBar(Menu? menu) {
    return c.native_application_set_menu_bar(menu?.nativeHandle ?? 0);
  }

  /// Get the primary window of the application
  ///
  /// Returns the main window of the application, if one exists.
  ///
  /// Returns: Shared pointer to the primary window, or nullptr if none exists
  ///
  /// **Note:** OpenHarmony initially discovers the attached stage's main window. An explicit selection overrides it. A cleared or destroyed selection returns nullptr; destruction of the owning Ability clears this primary selection.
  Window? getPrimaryWindow() {
    final handle = c.native_application_get_primary_window();
    if (handle == 0) return null;
    return Window.fromHandle(handle);
  }

  /// Set the primary window of the application
  ///
  /// Sets the main window of the application. This window will be used for application-level operations and may receive special treatment from the platform.
  ///
  /// - `window`: Shared pointer to the window to set as primary
  ///
  /// **Note:** On OpenHarmony nullptr explicitly clears selection; invalid native wrappers are ignored. This changes application selection, not WindowStage ownership or the system window type.
  void setPrimaryWindow(Window? window) {
    c.native_application_set_primary_window(window?.nativeHandle ?? 0);
  }

  /// Get all application windows
  ///
  /// Returns a vector containing all windows belonging to this application.
  ///
  /// Returns: Vector of shared pointers to all application windows
  List<Window> getAllWindows() {
    final list = c.native_application_get_all_windows();
    final items = <Window>[];
    if (list.windows != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final handle = list.windows[i];
        if (handle != 0) items.add(Window.fromHandle(handle));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_window_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_window_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Gets the operating system's currently frontmost (active) application.
  ///
  /// Returns a lightweight snapshot without requesting screen-recording or accessibility permissions. When the active application cannot be determined, returns a default-initialized FrontmostApplication with `process_id == 0` and empty `identifier` and `name`.
  ///
  /// Returns: Snapshot of the currently active application
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Queries `NSWorkspace.sharedWorkspace.frontmostApplication`
  /// - Windows: ✅ Fully supported - Queries `GetForegroundWindow()` and its owning process
  /// - Linux: ⚠️ X11 only - Queries `_NET_ACTIVE_WINDOW` (`_NET_WM_PID` / `WM_CLASS`); returns empty on Wayland
  /// - Android: ❌ Not applicable - Always returns an empty snapshot
  /// - iOS: ❌ Not applicable - Always returns an empty snapshot
  /// - OpenHarmony: ❌ Not applicable - Always returns an empty snapshot
  FrontmostApplication getFrontmostApplication() {
    final raw = c.native_application_get_frontmost_application();
    final result = FrontmostApplication.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_frontmost_application_t>();
    rawPointer.ref = raw;
    c.native_frontmost_application_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Lists currently running user-facing desktop applications.
  ///
  /// Does not request screen-recording or accessibility permissions.
  ///
  /// Returns: Vector of running application snapshots, or empty when unavailable
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Regular non-terminated `NSWorkspace.runningApplications` with icons
  /// - Windows: ✅ Fully supported - Visible unowned top-level windows deduplicated by PID with shell icons
  /// - Linux: ⚠️ X11 only - Queries `_NET_CLIENT_LIST` windows with `WM_CLASS`, `_NET_WM_PID`, and `.desktop` metadata
  /// - Android: ❌ Not applicable - Always returns empty
  /// - iOS: ❌ Not applicable - Always returns empty
  /// - OpenHarmony: ❌ Not applicable - Always returns empty
  List<RunningApplication> getRunningApplications() {
    final list = c.native_application_get_running_applications();
    final items = <RunningApplication>[];
    if (list.running_applications != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final handle = list.running_applications[i];
        if (handle != 0) items.add(RunningApplication.fromHandle(handle));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_running_application_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_running_application_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Resolves display name, canonical identifier, and icon for an application.
  ///
  /// Accepts a platform application identifier (such as a macOS bundle ID, Windows executable filename, or Linux `.desktop` ID / `WM_CLASS`) or an absolute path to an application bundle, executable, or `.desktop` file.
  ///
  /// - `identifierOrPath`: Application identifier or filesystem path (UTF-8)
  ///
  /// Returns: Resolved ApplicationMetadata (empty fields / null icon if not found)
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Resolves via `NSWorkspace`, `NSBundle`, and `iconForFile:`
  /// - Windows: ✅ Fully supported - Resolves via executable path, version info, and `SHGetFileInfoW`
  /// - Linux: ✅ Supported - Resolves via XDG `.desktop` entries and system icon paths
  /// - Android: ❌ Not applicable - Returns empty metadata
  /// - iOS: ❌ Not applicable - Returns empty metadata
  /// - OpenHarmony: ❌ Not applicable - Returns empty metadata
  ApplicationMetadata resolveAppMetadata(String identifierOrPath) {
    final identifierOrPathNative = identifierOrPath
        .toNativeUtf8()
        .cast<ffi.Char>();
    final raw = c.native_application_resolve_app_metadata(
      identifierOrPathNative,
    );
    pkg_ffi.calloc.free(identifierOrPathNative);
    final result = ApplicationMetadata.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_application_metadata_t>();
    rawPointer.ref = raw;
    c.native_application_metadata_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Sets the minimum severity written by NativeAPI's internal logger.
  ///
  /// Logging is disabled (`LogLevel::Off`) by default unless enabled via the `NATIVEAPI_LOG` or `NATIVEAPI_LOG_FILE` environment variables. Calling this overrides any environment-variable setting for the rest of the process lifetime.
  ///
  /// - `level`: Minimum log level to emit, or LogLevel::Off to disable logging
  void setLogLevel(LogLevel level) {
    c.native_application_set_log_level(level.raw);
  }

  /// Gets the current minimum severity written by NativeAPI's internal logger.
  ///
  /// Returns: Current log level (`LogLevel::Off` when logging is disabled)
  LogLevel getLogLevel() {
    final raw = c.native_application_get_log_level();
    return LogLevel.fromValue(raw.value);
  }

  /// Redirects NativeAPI's internal log output to a file.
  ///
  /// Lines are appended to the UTF-8 file path and flushed after each entry. Passing an empty string closes the current log file and returns output to the platform console (stderr on desktop plus OutputDebugString on Windows, logcat on Android, hilog on OpenHarmony).
  ///
  /// - `path`: UTF-8 path to the log file, or an empty string to log to the console
  ///
  /// Returns: true if the file was opened (or closed when `path` is empty), false if the file could not be opened (keeping the previous destination)
  bool setLogFile(String path) {
    final pathNative = path.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_application_set_log_file(pathNative);
    pkg_ffi.calloc.free(pathNative);
    return result;
  }

  /// Gets the current log file path.
  ///
  /// Returns: UTF-8 path of the active log file, or an empty string when logging to the platform console
  String? getLogFile() {
    final resultPointer = c.native_application_get_log_file();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Registers [callback] for every `ApplicationEvent` this `Application` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(ApplicationEvent) callback) {
    final callable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> event,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          unawaited(
            NativeCallbacks.deliverEvent(
              delivery,
              () => event == ffi.nullptr
                  ? null
                  : ApplicationEvent.fromNative(
                      event.cast<c.native_application_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_application_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_application_remove_listener(listenerId);
}
