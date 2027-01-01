// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

/// Enumeration of keyboard modifier keys.
///
/// Defines the various modifier keys that can be combined with regular keys to create keyboard shortcuts and accelerators. Modifiers can be combined using bitwise OR operations.
enum ModifierKey {
  /// No modifier keys pressed.
  none(0),

  /// Shift key modifier.
  shift(1),

  /// Control key modifier (Ctrl on Windows/Linux).
  ctrl(2),

  /// Alt key modifier (Option on macOS).
  alt(4),

  /// Meta key modifier (Windows key on Windows, Command key on macOS, Super on Linux).
  meta(8),

  /// Function key modifier (Fn key, typically on laptops).
  fn(16),

  /// Caps Lock state indicator.
  capsLock(32),

  /// Num Lock state indicator.
  numLock(64),

  /// Scroll Lock state indicator.
  scrollLock(128);

  /// Creates a [ModifierKey] with its native integer [value].
  const ModifierKey(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ModifierKey] matching [value], falling back to [ModifierKey.none].
  static ModifierKey fromValue(int value) => switch (value) {
    0 => ModifierKey.none,
    1 => ModifierKey.shift,
    2 => ModifierKey.ctrl,
    4 => ModifierKey.alt,
    8 => ModifierKey.meta,
    16 => ModifierKey.fn,
    32 => ModifierKey.capsLock,
    64 => ModifierKey.numLock,
    128 => ModifierKey.scrollLock,
    _ => ModifierKey.none,
  };
}

/// Placement options for positioning UI elements relative to an anchor.
///
/// Defines how a UI element (such as a menu, tooltip, or popover) should be positioned relative to an anchor element or point. The placement consists of a primary direction (top, right, bottom, left) and an optional alignment (start, center, end).
///
/// Primary directions:
/// - Top: Element appears above the anchor
/// - Right: Element appears to the right of the anchor
/// - Bottom: Element appears below the anchor
/// - Left: Element appears to the left of the anchor
///
/// Alignments:
/// - Start: Element aligns to the start edge (left for horizontal, top for vertical)
/// - Center: Element centers along the anchor (default if not specified)
/// - End: Element aligns to the end edge (right for horizontal, bottom for vertical)
///
/// **Example**
///
/// ```cpp
/// // Position menu below the button, aligned to the left
/// menu->Open(PositioningStrategy::Absolute({100, 100}), Placement::BottomStart);
///
/// // Position popover to the right, aligned to the top
/// popover->Open(PositioningStrategy::CursorPosition(), Placement::RightStart);
/// ```
enum Placement {
  /// Position above the anchor, horizontally centered.
  top(0),

  /// Position above the anchor, aligned to the start (left).
  topStart(1),

  /// Position above the anchor, aligned to the end (right).
  topEnd(2),

  /// Position to the right of the anchor, vertically centered.
  right(3),

  /// Position to the right of the anchor, aligned to the start (top).
  rightStart(4),

  /// Position to the right of the anchor, aligned to the end (bottom).
  rightEnd(5),

  /// Position below the anchor, horizontally centered.
  bottom(6),

  /// Position below the anchor, aligned to the start (left).
  bottomStart(7),

  /// Position below the anchor, aligned to the end (right).
  bottomEnd(8),

  /// Position to the left of the anchor, vertically centered.
  left(9),

  /// Position to the left of the anchor, aligned to the start (top).
  leftStart(10),

  /// Position to the left of the anchor, aligned to the end (bottom).
  leftEnd(11);

  /// Creates a [Placement] with its native integer [value].
  const Placement(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [Placement] matching [value], falling back to [Placement.top].
  static Placement fromValue(int value) => switch (value) {
    0 => Placement.top,
    1 => Placement.topStart,
    2 => Placement.topEnd,
    3 => Placement.right,
    4 => Placement.rightStart,
    5 => Placement.rightEnd,
    6 => Placement.bottom,
    7 => Placement.bottomStart,
    8 => Placement.bottomEnd,
    9 => Placement.left,
    10 => Placement.leftStart,
    11 => Placement.leftEnd,
    _ => Placement.top,
  };
}

/// Dialog modality types.
///
/// Defines how the dialog blocks user interaction.
enum DialogModality {
  /// None - Non-modal dialog.
  ///
  /// The dialog does not block user interaction. The application continues to run and users can interact with other windows while the dialog is open.
  none(0),

  /// Application - Blocks the current application.
  ///
  /// Blocks interaction with all windows in the current application, but allows interaction with other applications.
  application(1),

  /// Window - Blocks the parent window (requires parent window handle).
  ///
  /// Blocks interaction with a specific parent window. Requires a parent window handle to be provided.
  window(2);

  /// Creates a [DialogModality] with its native integer [value].
  const DialogModality(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [DialogModality] matching [value], falling back to [DialogModality.none].
  static DialogModality fromValue(int value) => switch (value) {
    0 => DialogModality.none,
    1 => DialogModality.application,
    2 => DialogModality.window,
    _ => DialogModality.none,
  };
}

/// Availability and enabled state of a boolean accessibility preference.
///
/// Distinguishes a preference that is explicitly disabled from one that cannot be queried on the current platform or environment.
enum AccessibilityPreferenceState {
  /// The preference cannot be queried on this platform or environment.
  unavailable(0),

  /// The preference was queried and is currently disabled.
  disabled(1),

  /// The preference was queried and is currently enabled.
  enabled(2);

  /// Creates a [AccessibilityPreferenceState] with its native integer [value].
  const AccessibilityPreferenceState(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [AccessibilityPreferenceState] matching [value], falling back to [AccessibilityPreferenceState.unavailable].
  static AccessibilityPreferenceState fromValue(int value) => switch (value) {
    0 => AccessibilityPreferenceState.unavailable,
    1 => AccessibilityPreferenceState.disabled,
    2 => AccessibilityPreferenceState.enabled,
    _ => AccessibilityPreferenceState.unavailable,
  };
}

/// Priority level for an accessibility announcement.
///
/// Controls how assistive technologies schedule spoken or braille output relative to ongoing speech.
enum AccessibilityAnnouncementPriority {
  /// Normal (polite) priority; queued after current speech where supported.
  /// - macOS: NSAccessibilityPriorityMedium
  /// - Windows: NotificationProcessing_All
  /// - Linux: GTK_ACCESSIBLE_ANNOUNCEMENT_PRIORITY_MEDIUM (GTK 4.14+)
  normal(0),

  /// High (assertive) priority; interrupts current speech where supported.
  /// - macOS: NSAccessibilityPriorityHigh
  /// - Windows: NotificationProcessing_ImportantMostRecent
  /// - Linux: GTK_ACCESSIBLE_ANNOUNCEMENT_PRIORITY_HIGH (GTK 4.14+)
  high(1);

  /// Creates a [AccessibilityAnnouncementPriority] with its native integer [value].
  const AccessibilityAnnouncementPriority(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [AccessibilityAnnouncementPriority] matching [value], falling back to [AccessibilityAnnouncementPriority.normal].
  static AccessibilityAnnouncementPriority fromValue(int value) =>
      switch (value) {
        0 => AccessibilityAnnouncementPriority.normal,
        1 => AccessibilityAnnouncementPriority.high,
        _ => AccessibilityAnnouncementPriority.normal,
      };
}

/// Unique identifier for a display instance.
///
/// Allocated from IdAllocator when the Display object is created. Stable for as long as the display stays connected: DisplayManager hands out the same Display instance (and therefore the same id) on every enumeration. A display that is disconnected and reconnected gets a fresh instance with a fresh id.
typedef DisplayId = int;

/// Display orientation enumeration
enum DisplayOrientation {
  portrait(0),
  landscape(90),
  portraitFlipped(180),
  landscapeFlipped(270);

  /// Creates a [DisplayOrientation] with its native integer [value].
  const DisplayOrientation(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [DisplayOrientation] matching [value], falling back to [DisplayOrientation.portrait].
  static DisplayOrientation fromValue(int value) => switch (value) {
    0 => DisplayOrientation.portrait,
    90 => DisplayOrientation.landscape,
    180 => DisplayOrientation.portraitFlipped,
    270 => DisplayOrientation.landscapeFlipped,
    _ => DisplayOrientation.portrait,
  };
}

enum UrlOpenErrorCode {
  none(0),
  invalidUrlEmpty(1),
  invalidUrlMissingScheme(2),
  invalidUrlUnsupportedScheme(3),
  unsupportedPlatform(4),
  invocationFailed(5);

  /// Creates a [UrlOpenErrorCode] with its native integer [value].
  const UrlOpenErrorCode(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [UrlOpenErrorCode] matching [value], falling back to [UrlOpenErrorCode.none].
  static UrlOpenErrorCode fromValue(int value) => switch (value) {
    0 => UrlOpenErrorCode.none,
    1 => UrlOpenErrorCode.invalidUrlEmpty,
    2 => UrlOpenErrorCode.invalidUrlMissingScheme,
    3 => UrlOpenErrorCode.invalidUrlUnsupportedScheme,
    4 => UrlOpenErrorCode.unsupportedPlatform,
    5 => UrlOpenErrorCode.invocationFailed,
    _ => UrlOpenErrorCode.none,
  };
}

/// Identifier for an active directory watch registered with FileManager.
typedef FileWatchId = int;

/// Classification of a filesystem path returned by FileManager::GetPathKind().
enum FilePathKind {
  /// Path is invalid, missing, inaccessible, unsupported, or not a regular file or directory.
  unknown(0),

  /// Path resolves to a regular file.
  file(1),

  /// Path resolves to a directory.
  directory(2);

  /// Creates a [FilePathKind] with its native integer [value].
  const FilePathKind(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [FilePathKind] matching [value], falling back to [FilePathKind.unknown].
  static FilePathKind fromValue(int value) => switch (value) {
    0 => FilePathKind.unknown,
    1 => FilePathKind.file,
    2 => FilePathKind.directory,
    _ => FilePathKind.unknown,
  };
}

/// Status code returned by FileManager::ReadUtf8TextFile().
enum FileReadTextStatus {
  /// File was read successfully and contains valid UTF-8 (including empty files).
  ok(0),

  /// The requested path was empty or contained invalid NUL characters.
  invalidPath(1),

  /// The file does not exist.
  notFound(2),

  /// Access to the file was denied by the operating system.
  permissionDenied(3),

  /// The file exceeds the configured maximum byte size.
  tooLarge(4),

  /// The file contents are not valid UTF-8.
  invalidUtf8(5),

  /// The target path is not a regular readable file (for example, a directory).
  notAFile(6),

  /// Reading failed due to another operating system I/O error.
  ioError(7),

  /// Reading files through FileManager is not supported on this platform.
  unsupported(8);

  /// Creates a [FileReadTextStatus] with its native integer [value].
  const FileReadTextStatus(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [FileReadTextStatus] matching [value], falling back to [FileReadTextStatus.ok].
  static FileReadTextStatus fromValue(int value) => switch (value) {
    0 => FileReadTextStatus.ok,
    1 => FileReadTextStatus.invalidPath,
    2 => FileReadTextStatus.notFound,
    3 => FileReadTextStatus.permissionDenied,
    4 => FileReadTextStatus.tooLarge,
    5 => FileReadTextStatus.invalidUtf8,
    6 => FileReadTextStatus.notAFile,
    7 => FileReadTextStatus.ioError,
    8 => FileReadTextStatus.unsupported,
    _ => FileReadTextStatus.ok,
  };
}

/// Identifier of a FileLock instance, unique per process.
typedef FileLockId = int;

typedef TimerId = int;

typedef FrameClockId = int;

/// Identifier of an HttpClient instance, unique per process.
typedef HttpClientId = int;

/// HTTP methods supported by HttpClient.
enum HttpMethod {
  /// Fetch a resource with GET.
  get(0),

  /// Fetch only the response headers with HEAD.
  head(1);

  /// Creates a [HttpMethod] with its native integer [value].
  const HttpMethod(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [HttpMethod] matching [value], falling back to [HttpMethod.get].
  static HttpMethod fromValue(int value) => switch (value) {
    0 => HttpMethod.get,
    1 => HttpMethod.head,
    _ => HttpMethod.get,
  };
}

/// Why an HttpClient request did not complete successfully.
enum HttpErrorCode {
  /// The request completed; the response (including HTTP error statuses) is valid.
  none(0),

  /// Cancel() was called before the response completed.
  cancelled(1),

  /// The request exceeded HttpRequestOptions::timeout_ms.
  timeout(2),

  /// The host could not be resolved, connected to, or the TLS handshake failed.
  connectionFailed(3),

  /// The URL is empty, malformed, or its scheme is not http: or https:.
  invalidUrl(4),

  /// The response exceeded HttpRequestOptions::max_response_bytes.
  responseTooLarge(5),

  /// The transfer failed after connecting (read error, protocol error).
  ioError(6),

  /// The platform has no HTTP backend.
  unsupported(7);

  /// Creates a [HttpErrorCode] with its native integer [value].
  const HttpErrorCode(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [HttpErrorCode] matching [value], falling back to [HttpErrorCode.none].
  static HttpErrorCode fromValue(int value) => switch (value) {
    0 => HttpErrorCode.none,
    1 => HttpErrorCode.cancelled,
    2 => HttpErrorCode.timeout,
    3 => HttpErrorCode.connectionFailed,
    4 => HttpErrorCode.invalidUrl,
    5 => HttpErrorCode.responseTooLarge,
    6 => HttpErrorCode.ioError,
    7 => HttpErrorCode.unsupported,
    _ => HttpErrorCode.none,
  };
}

/// Coarse physical form factor of the device.
enum DeviceFormFactor {
  /// Form factor cannot be determined.
  unknown(0),

  /// Desktop, laptop, or 2-in-1 workstation computer.
  desktop(1),

  /// Handheld smartphone.
  phone(2),

  /// Tablet computer.
  tablet(3),

  /// Foldable mobile device with a hinge or folding display.
  foldable(4),

  /// Wearable device such as a smartwatch.
  wearable(5),

  /// Television or set-top box.
  tv(6);

  /// Creates a [DeviceFormFactor] with its native integer [value].
  const DeviceFormFactor(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [DeviceFormFactor] matching [value], falling back to [DeviceFormFactor.unknown].
  static DeviceFormFactor fromValue(int value) => switch (value) {
    0 => DeviceFormFactor.unknown,
    1 => DeviceFormFactor.desktop,
    2 => DeviceFormFactor.phone,
    3 => DeviceFormFactor.tablet,
    4 => DeviceFormFactor.foldable,
    5 => DeviceFormFactor.wearable,
    6 => DeviceFormFactor.tv,
    _ => DeviceFormFactor.unknown,
  };
}

/// Linux desktop environment or session style.
///
/// Ubuntu and Omarchy represent distinct session styles built on top of GNOME and Hyprland respectively. Non-Linux platforms always report Unknown.
enum DesktopEnvironment {
  /// Desktop environment is unavailable, unrecognized, or not applicable.
  unknown(0),

  /// GNOME desktop environment.
  gnome(1),

  /// KDE Plasma desktop environment.
  kde(2),

  /// Ubuntu GNOME session style (e.g. ubuntu:GNOME).
  ubuntu(3),

  /// Hyprland Wayland compositor session.
  hyprland(4),

  /// Omarchy session style (Hyprland-based).
  omarchy(5),

  /// Xfce desktop environment.
  xfce(6),

  /// Cinnamon desktop environment.
  cinnamon(7),

  /// MATE desktop environment.
  mate(8),

  /// LXQt desktop environment.
  lxqt(9),

  /// Unity desktop environment.
  unity(10);

  /// Creates a [DesktopEnvironment] with its native integer [value].
  const DesktopEnvironment(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [DesktopEnvironment] matching [value], falling back to [DesktopEnvironment.unknown].
  static DesktopEnvironment fromValue(int value) => switch (value) {
    0 => DesktopEnvironment.unknown,
    1 => DesktopEnvironment.gnome,
    2 => DesktopEnvironment.kde,
    3 => DesktopEnvironment.ubuntu,
    4 => DesktopEnvironment.hyprland,
    5 => DesktopEnvironment.omarchy,
    6 => DesktopEnvironment.xfce,
    7 => DesktopEnvironment.cinnamon,
    8 => DesktopEnvironment.mate,
    9 => DesktopEnvironment.lxqt,
    10 => DesktopEnvironment.unity,
    _ => DesktopEnvironment.unknown,
  };
}

/// Overall network connectivity level reported by the operating system.
enum NetworkConnectivity {
  /// Connectivity state cannot be determined (unsupported platform or missing permission).
  unknown(0),

  /// Disconnected or Airplane Mode; no active network route.
  none(1),

  /// Connected to local link/router or behind a captive portal without verified internet.
  local(2),

  /// Internet reachability verified by the OS connectivity probe.
  validated(3);

  /// Creates a [NetworkConnectivity] with its native integer [value].
  const NetworkConnectivity(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [NetworkConnectivity] matching [value], falling back to [NetworkConnectivity.unknown].
  static NetworkConnectivity fromValue(int value) => switch (value) {
    0 => NetworkConnectivity.unknown,
    1 => NetworkConnectivity.none,
    2 => NetworkConnectivity.local,
    3 => NetworkConnectivity.validated,
    _ => NetworkConnectivity.unknown,
  };
}

/// Underlying network transport medium.
enum NetworkTransport {
  /// No active network transport.
  none(0),

  /// Wi-Fi wireless transport.
  wifi(1),

  /// Cellular / mobile data transport.
  cellular(2),

  /// Wired Ethernet transport.
  ethernet(3),

  /// Virtual Private Network (VPN) tunnel transport.
  vpn(4),

  /// Bluetooth PAN / tethering transport.
  bluetooth(5),

  /// Local loopback interface.
  loopback(6),

  /// Another active transport not represented by the values above.
  other(7);

  /// Creates a [NetworkTransport] with its native integer [value].
  const NetworkTransport(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [NetworkTransport] matching [value], falling back to [NetworkTransport.none].
  static NetworkTransport fromValue(int value) => switch (value) {
    0 => NetworkTransport.none,
    1 => NetworkTransport.wifi,
    2 => NetworkTransport.cellular,
    3 => NetworkTransport.ethernet,
    4 => NetworkTransport.vpn,
    5 => NetworkTransport.bluetooth,
    6 => NetworkTransport.loopback,
    7 => NetworkTransport.other,
    _ => NetworkTransport.none,
  };
}

/// Active cellular radio access generation.
enum CellularGeneration {
  /// Cellular generation is unknown, unavailable, or not on a cellular link.
  unknown(0),

  /// 2G (GPRS, EDGE, CDMA 1x, iDEN, GSM).
  gen2G(1),

  /// 3G (UMTS, EV-DO, HSDPA, HSUPA, HSPA, HSPA+, TD-SCDMA).
  gen3G(2),

  /// 4G (LTE, LTE-A, IWLAN).
  gen4G(3),

  /// 5G (NR SA / NSA).
  gen5G(4);

  /// Creates a [CellularGeneration] with its native integer [value].
  const CellularGeneration(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [CellularGeneration] matching [value], falling back to [CellularGeneration.unknown].
  static CellularGeneration fromValue(int value) => switch (value) {
    0 => CellularGeneration.unknown,
    1 => CellularGeneration.gen2G,
    2 => CellularGeneration.gen3G,
    3 => CellularGeneration.gen4G,
    4 => CellularGeneration.gen5G,
    _ => CellularGeneration.unknown,
  };
}

/// Charging and presence state of the system battery.
enum BatteryState {
  /// Battery state cannot be determined on the current platform or environment.
  unknown(0),

  /// Device is running on battery power and not currently charging.
  unplugged(1),

  /// Battery is connected to external power and actively charging.
  charging(2),

  /// Battery is connected to external power and fully charged.
  full(3),

  /// System has no installed battery (for example, a desktop workstation).
  noBattery(4);

  /// Creates a [BatteryState] with its native integer [value].
  const BatteryState(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [BatteryState] matching [value], falling back to [BatteryState.unknown].
  static BatteryState fromValue(int value) => switch (value) {
    0 => BatteryState.unknown,
    1 => BatteryState.unplugged,
    2 => BatteryState.charging,
    3 => BatteryState.full,
    4 => BatteryState.noBattery,
    _ => BatteryState.unknown,
  };
}

/// System thermal pressure / throttling state.
enum ThermalState {
  /// Thermal state cannot be queried on the current platform or OS version.
  unknown(0),

  /// Thermal state is within normal operating limits.
  nominal(1),

  /// Thermal state is slightly elevated; consider trimming non-essential work.
  fair(2),

  /// Thermal state is high; reduce GPU/CPU load and frame rate.
  serious(3),

  /// Thermal state is critical; minimize workload to avoid throttling or shutdown.
  critical(4);

  /// Creates a [ThermalState] with its native integer [value].
  const ThermalState(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ThermalState] matching [value], falling back to [ThermalState.unknown].
  static ThermalState fromValue(int value) => switch (value) {
    0 => ThermalState.unknown,
    1 => ThermalState.nominal,
    2 => ThermalState.fair,
    3 => ThermalState.serious,
    4 => ThermalState.critical,
    _ => ThermalState.unknown,
  };
}

/// Standard control size tiers for system-aligned UI controls.
///
/// `Regular` is the default neutral tier. Not every operating system defines native metrics for all five tiers; callers can inspect `ControlSizingMetrics::is_native_tier` or `SystemTypography::GetSupportedControlSizes()` to distinguish native OS tiers from scaled fallback tiers.
enum ControlSize {
  /// Standard default control size tier.
  regular(0),

  /// Most compact control size tier (native on macOS).
  mini(1),

  /// Compact control size tier (native on macOS).
  small(2),

  /// Prominent control size tier (native on macOS).
  large(3),

  /// Extra-large control size tier (native on macOS 26+).
  extraLarge(4);

  /// Creates a [ControlSize] with its native integer [value].
  const ControlSize(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ControlSize] matching [value], falling back to [ControlSize.regular].
  static ControlSize fromValue(int value) => switch (value) {
    0 => ControlSize.regular,
    1 => ControlSize.mini,
    2 => ControlSize.small,
    3 => ControlSize.large,
    4 => ControlSize.extraLarge,
    _ => ControlSize.regular,
  };
}

/// Semantic system color roles resolved against window or system appearance.
///
/// Each role corresponds to a native UI element color on the active platform backend rather than a cross-platform theme simulation.
enum SystemColorRole {
  /// Primary foreground text color for standard body and label content.
  primaryText(0),

  /// Secondary foreground text color for muted labels, captions, and metadata.
  secondaryText(1),

  /// Foreground text color for disabled controls and inactive items.
  disabledText(2),

  /// Primary window surface background color.
  windowBackground(3),

  /// Standard control surface fill color (buttons, inputs, panels).
  controlBackground(4),

  /// Hairline separator and divider stroke color.
  separator(5),

  /// User-configured operating system accent or tint color.
  accent(6),

  /// Selection highlight background color when the window or control is focused/active.
  selectedBackground(7),

  /// Foreground text color drawn over an active/focused selection highlight.
  selectedText(8),

  /// Selection highlight background color when the window or control is unfocused/inactive.
  unfocusedSelectedBackground(9),

  /// Foreground text color drawn over an unfocused/inactive selection highlight.
  unfocusedSelectedText(10),

  /// Keyboard focus indicator / focus ring stroke color.
  focusRing(11);

  /// Creates a [SystemColorRole] with its native integer [value].
  const SystemColorRole(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [SystemColorRole] matching [value], falling back to [SystemColorRole.primaryText].
  static SystemColorRole fromValue(int value) => switch (value) {
    0 => SystemColorRole.primaryText,
    1 => SystemColorRole.secondaryText,
    2 => SystemColorRole.disabledText,
    3 => SystemColorRole.windowBackground,
    4 => SystemColorRole.controlBackground,
    5 => SystemColorRole.separator,
    6 => SystemColorRole.accent,
    7 => SystemColorRole.selectedBackground,
    8 => SystemColorRole.selectedText,
    9 => SystemColorRole.unfocusedSelectedBackground,
    10 => SystemColorRole.unfocusedSelectedText,
    11 => SystemColorRole.focusRing,
    _ => SystemColorRole.primaryText,
  };
}

/// Color space of resolved semantic colors in a SystemColorsSnapshot.
enum SystemColorSpace {
  /// Color space is unknown because the snapshot is invalid or unsupported.
  unknown(0),

  /// Standard sRGB (IEC 61966-2-1) color space using 8-bit straight RGBA channels.
  srgb(1);

  /// Creates a [SystemColorSpace] with its native integer [value].
  const SystemColorSpace(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [SystemColorSpace] matching [value], falling back to [SystemColorSpace.unknown].
  static SystemColorSpace fromValue(int value) => switch (value) {
    0 => SystemColorSpace.unknown,
    1 => SystemColorSpace.srgb,
    _ => SystemColorSpace.unknown,
  };
}

/// Provenance indicating how a semantic color entry was resolved.
///
/// Callers can inspect this value to distinguish direct native per-window tokens from high-contrast palettes, same-backend derivations, application/system-level fallbacks, and missing roles.
enum SystemColorSource {
  /// The role is missing or unavailable on the active platform/backend.
  missing(0),

  /// Resolved directly from a native semantic or dynamic color token on the active backend.
  native(1),

  /// Resolved from the operating system's native high-contrast palette.
  highContrast(2),

  /// Derived from another native system color on the same backend because no dedicated token exists for this role.
  derived(3),

  /// Resolved from an application-level or system-level native source because per-window resolution is unavailable on this backend or theme.
  systemFallback(4);

  /// Creates a [SystemColorSource] with its native integer [value].
  const SystemColorSource(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [SystemColorSource] matching [value], falling back to [SystemColorSource.missing].
  static SystemColorSource fromValue(int value) => switch (value) {
    0 => SystemColorSource.missing,
    1 => SystemColorSource.native,
    2 => SystemColorSource.highContrast,
    3 => SystemColorSource.derived,
    4 => SystemColorSource.systemFallback,
    _ => SystemColorSource.missing,
  };
}

/// Toolkit backend used to sample semantic system colors.
///
/// On Windows builds compiled with `NATIVEAPI_ENABLE_WINUI3`, classic Win32 (`Native`) and WinUI 3 (`WinUI3`) can be sampled independently.
enum SystemColorBackend {
  /// Automatically select the backend matching the queried window or platform default.
  auto(0),

  /// Platform native toolkit backend: AppKit on macOS, classic Win32/GDI/UxTheme on Windows, GTK on Linux.
  native(1),

  /// WinUI 3 (Windows App SDK) XAML theme resources (Windows builds with NATIVEAPI_ENABLE_WINUI3 only).
  winUi3(2);

  /// Creates a [SystemColorBackend] with its native integer [value].
  const SystemColorBackend(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [SystemColorBackend] matching [value], falling back to [SystemColorBackend.auto].
  static SystemColorBackend fromValue(int value) => switch (value) {
    0 => SystemColorBackend.auto,
    1 => SystemColorBackend.native,
    2 => SystemColorBackend.winUi3,
    _ => SystemColorBackend.auto,
  };
}

/// Reason a SystemColorsChangedEvent was emitted.
enum SystemColorChangeReason {
  /// Unknown, manual refresh, or combined system color change.
  unknown(0),

  /// Operating system or application light/dark theme changed.
  theme(1),

  /// Operating system accent or highlight color changed.
  accentColor(2),

  /// High-contrast or increased-contrast accessibility preference changed.
  highContrast(3),

  /// An observed window's activation or focus state changed.
  windowActivation(4),

  /// An observed window's per-window appearance override was applied or cleared.
  windowAppearance(5);

  /// Creates a [SystemColorChangeReason] with its native integer [value].
  const SystemColorChangeReason(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [SystemColorChangeReason] matching [value], falling back to [SystemColorChangeReason.unknown].
  static SystemColorChangeReason fromValue(int value) => switch (value) {
    0 => SystemColorChangeReason.unknown,
    1 => SystemColorChangeReason.theme,
    2 => SystemColorChangeReason.accentColor,
    3 => SystemColorChangeReason.highContrast,
    4 => SystemColorChangeReason.windowActivation,
    5 => SystemColorChangeReason.windowAppearance,
    _ => SystemColorChangeReason.unknown,
  };
}

/// Status of a native font match query returned by FontManager::ResolveFont().
enum FontMatchStatus {
  /// Native font match resolution is unavailable or failed on this backend.
  unavailable(0),

  /// A native font face was resolved by the active platform text engine.
  resolved(1);

  /// Creates a [FontMatchStatus] with its native integer [value].
  const FontMatchStatus(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [FontMatchStatus] matching [value], falling back to [FontMatchStatus.unavailable].
  static FontMatchStatus fromValue(int value) => switch (value) {
    0 => FontMatchStatus.unavailable,
    1 => FontMatchStatus.resolved,
    _ => FontMatchStatus.unavailable,
  };
}

/// Granularity at which the active backend inspects font substitution and missing-glyph fallback.
enum FontFallbackGranularity {
  /// Fallback inspection is unavailable on this platform or backend.
  unavailable(0),

  /// Fallback is determined at the font-family substitution level only.
  family(1),

  /// Fallback is determined at the font-face level (family, weight, and style).
  face(2),

  /// Fallback is determined per character / glyph run, distinguishing primary face selection from missing-glyph substitution on sample text.
  glyphRun(3);

  /// Creates a [FontFallbackGranularity] with its native integer [value].
  const FontFallbackGranularity(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [FontFallbackGranularity] matching [value], falling back to [FontFallbackGranularity.unavailable].
  static FontFallbackGranularity fromValue(int value) => switch (value) {
    0 => FontFallbackGranularity.unavailable,
    1 => FontFallbackGranularity.family,
    2 => FontFallbackGranularity.face,
    3 => FontFallbackGranularity.glyphRun,
    _ => FontFallbackGranularity.unavailable,
  };
}

/// How a font family matches requested numeric weights (100-900) on the active backend.
enum FontWeightMatchingMode {
  /// Weight matching capability cannot be determined on this backend.
  unavailable(0),

  /// Discrete installed faces only; requested weights snap to the closest installed face (or apply synthetic emboldening where supported).
  discreteFaces(1),

  /// Continuous variable-font weight axis (`wght`) within `[min_weight, max_weight]`; weights outside the axis clamp to the nearest supported endpoint.
  variableAxis(2);

  /// Creates a [FontWeightMatchingMode] with its native integer [value].
  const FontWeightMatchingMode(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [FontWeightMatchingMode] matching [value], falling back to [FontWeightMatchingMode.unavailable].
  static FontWeightMatchingMode fromValue(int value) => switch (value) {
    0 => FontWeightMatchingMode.unavailable,
    1 => FontWeightMatchingMode.discreteFaces,
    2 => FontWeightMatchingMode.variableAxis,
    _ => FontWeightMatchingMode.unavailable,
  };
}

/// Device lock and backup accessibility policy for newly stored secure items.
///
/// Controls when an encrypted entry can be decrypted and whether it may be included in device backups or cross-device sync where the platform supports those distinctions.
enum SecureStorageAccessibility {
  /// Accessible after the first device unlock following restart; backup/sync follows platform defaults.
  afterFirstUnlock(0),

  /// Accessible only while the device is unlocked; backup/sync follows platform defaults.
  whenUnlocked(1),

  /// Accessible after the first device unlock following restart; bound to this device only.
  afterFirstUnlockThisDeviceOnly(2),

  /// Accessible only while the device is unlocked; bound to this device only.
  whenUnlockedThisDeviceOnly(3);

  /// Creates a [SecureStorageAccessibility] with its native integer [value].
  const SecureStorageAccessibility(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [SecureStorageAccessibility] matching [value], falling back to [SecureStorageAccessibility.afterFirstUnlock].
  static SecureStorageAccessibility fromValue(int value) => switch (value) {
    0 => SecureStorageAccessibility.afterFirstUnlock,
    1 => SecureStorageAccessibility.whenUnlocked,
    2 => SecureStorageAccessibility.afterFirstUnlockThisDeviceOnly,
    3 => SecureStorageAccessibility.whenUnlockedThisDeviceOnly,
    _ => SecureStorageAccessibility.afterFirstUnlock,
  };
}

/// Status code returned by structured SecureStorage read operations.
enum SecureStorageStatus {
  /// Entry was read and decrypted successfully (including empty values).
  ok(0),

  /// No entry exists for the requested key in this scope.
  notFound(1),

  /// Access was denied, or the backing key or ciphertext is invalidated or tampered.
  accessDenied(2),

  /// Device or keychain is currently locked and cannot decrypt the entry.
  deviceLocked(3),

  /// Scope, key, or encoded payload argument is invalid (for example, embedded NUL or malformed Base64).
  invalidArgument(4),

  /// Value exceeds the maximum supported payload size (64 KiB).
  tooLarge(5),

  /// Platform storage or cryptographic subsystem failed with an I/O or internal error.
  ioError(6),

  /// SecureStorage or its backing platform service is unavailable on this platform.
  unsupported(7);

  /// Creates a [SecureStorageStatus] with its native integer [value].
  const SecureStorageStatus(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [SecureStorageStatus] matching [value], falling back to [SecureStorageStatus.ok].
  static SecureStorageStatus fromValue(int value) => switch (value) {
    0 => SecureStorageStatus.ok,
    1 => SecureStorageStatus.notFound,
    2 => SecureStorageStatus.accessDenied,
    3 => SecureStorageStatus.deviceLocked,
    4 => SecureStorageStatus.invalidArgument,
    5 => SecureStorageStatus.tooLarge,
    6 => SecureStorageStatus.ioError,
    7 => SecureStorageStatus.unsupported,
    _ => SecureStorageStatus.ok,
  };
}

/// Opaque identifier for an in-flight biometric authentication request.
///
/// Non-zero values identify an active request that can be queried with BiometricAuth::IsAuthenticationPending() or canceled with BiometricAuth::CancelAuthentication(). Zero indicates no active request (for example, when authentication completed or failed before a prompt was shown).
typedef BiometricAuthRequestId = int;

/// Biometric hardware modality supported by the device.
enum BiometricType {
  /// No biometric sensor is available.
  none(0),

  /// Fingerprint / Touch ID sensor.
  fingerprint(1),

  /// Facial recognition / Face ID sensor.
  face(2),

  /// Iris scanner.
  iris(3),

  /// Optic ID sensor.
  optic(4);

  /// Creates a [BiometricType] with its native integer [value].
  const BiometricType(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [BiometricType] matching [value], falling back to [BiometricType.none].
  static BiometricType fromValue(int value) => switch (value) {
    0 => BiometricType.none,
    1 => BiometricType.fingerprint,
    2 => BiometricType.face,
    3 => BiometricType.iris,
    4 => BiometricType.optic,
    _ => BiometricType.none,
  };
}

/// Readiness state of biometric authentication on the current device.
enum BiometricAvailability {
  /// Availability could not be determined or the module is unsupported.
  unknown(0),

  /// Biometric authentication hardware is present, enrolled, and ready.
  available(1),

  /// Device has no biometric authentication hardware.
  noHardware(2),

  /// Biometric hardware exists but is temporarily unavailable or disabled.
  hardwareUnavailable(3),

  /// Biometric hardware exists but no biometric credentials are enrolled.
  notEnrolled(4),

  /// Device has no lock-screen passcode, PIN, or pattern configured.
  passcodeNotSet(5),

  /// A system security update is required before biometrics can be used.
  securityUpdateRequired(6);

  /// Creates a [BiometricAvailability] with its native integer [value].
  const BiometricAvailability(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [BiometricAvailability] matching [value], falling back to [BiometricAvailability.unknown].
  static BiometricAvailability fromValue(int value) => switch (value) {
    0 => BiometricAvailability.unknown,
    1 => BiometricAvailability.available,
    2 => BiometricAvailability.noHardware,
    3 => BiometricAvailability.hardwareUnavailable,
    4 => BiometricAvailability.notEnrolled,
    5 => BiometricAvailability.passcodeNotSet,
    6 => BiometricAvailability.securityUpdateRequired,
    _ => BiometricAvailability.unknown,
  };
}

/// Final outcome of a biometric or device-credential authentication request.
enum BiometricAuthStatus {
  /// User successfully authenticated.
  authenticated(0),

  /// Authentication was canceled by the user or via CancelAuthentication().
  userCanceled(1),

  /// Authentication was canceled by the operating system (for example, app backgrounded or timeout).
  systemCanceled(2),

  /// User tapped custom fallback button when allow_device_credential is false.
  fallbackRequested(3),

  /// Biometric authentication is unavailable, unsupported, or missing required configuration.
  notAvailable(4),

  /// No biometric credentials are enrolled on the device.
  notEnrolled(5),

  /// Device lock-screen passcode, PIN, or pattern is not configured.
  passcodeNotSet(6),

  /// Temporary lockout after consecutive failed attempts (~30s).
  lockout(7),

  /// Permanent biometric lockout until unlocked with device PIN/passcode.
  lockoutPermanent(8),

  /// Authentication failed due to an unrecognized credential or unexpected error.
  failed(9);

  /// Creates a [BiometricAuthStatus] with its native integer [value].
  const BiometricAuthStatus(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [BiometricAuthStatus] matching [value], falling back to [BiometricAuthStatus.authenticated].
  static BiometricAuthStatus fromValue(int value) => switch (value) {
    0 => BiometricAuthStatus.authenticated,
    1 => BiometricAuthStatus.userCanceled,
    2 => BiometricAuthStatus.systemCanceled,
    3 => BiometricAuthStatus.fallbackRequested,
    4 => BiometricAuthStatus.notAvailable,
    5 => BiometricAuthStatus.notEnrolled,
    6 => BiometricAuthStatus.passcodeNotSet,
    7 => BiometricAuthStatus.lockout,
    8 => BiometricAuthStatus.lockoutPermanent,
    9 => BiometricAuthStatus.failed,
    _ => BiometricAuthStatus.authenticated,
  };
}

/// Single-bit barcode format flags (pass OR-combined mask as uint32_t; 0 = all formats).
///
/// No combined constant is declared inside this enum so Swift codegen emits an OptionSet and Python codegen emits an IntFlag.
enum BarcodeFormat {
  /// Sentinel / unrecognized barcode format.
  unknown(0),

  /// QR Code (ISO/IEC 18004) 2D matrix barcode.
  qrCode(1),

  /// Aztec 2D matrix barcode.
  aztec(2),

  /// Data Matrix 2D barcode.
  dataMatrix(4),

  /// PDF417 stacked linear 2D barcode.
  pdf417(8),

  /// Code 128 linear barcode.
  code128(16),

  /// Code 39 linear barcode.
  code39(32),

  /// Code 93 linear barcode.
  code93(64),

  /// Codabar linear barcode.
  codabar(128),

  /// EAN-13 linear barcode.
  ean13(256),

  /// EAN-8 linear barcode.
  ean8(512),

  /// Interleaved 2 of 5 (ITF) linear barcode.
  itf(1024),

  /// UPC-A linear barcode.
  upcA(2048),

  /// UPC-E linear barcode.
  upcE(4096);

  /// Creates a [BarcodeFormat] with its native integer [value].
  const BarcodeFormat(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [BarcodeFormat] matching [value], falling back to [BarcodeFormat.unknown].
  static BarcodeFormat fromValue(int value) => switch (value) {
    0 => BarcodeFormat.unknown,
    1 => BarcodeFormat.qrCode,
    2 => BarcodeFormat.aztec,
    4 => BarcodeFormat.dataMatrix,
    8 => BarcodeFormat.pdf417,
    16 => BarcodeFormat.code128,
    32 => BarcodeFormat.code39,
    64 => BarcodeFormat.code93,
    128 => BarcodeFormat.codabar,
    256 => BarcodeFormat.ean13,
    512 => BarcodeFormat.ean8,
    1024 => BarcodeFormat.itf,
    2048 => BarcodeFormat.upcA,
    4096 => BarcodeFormat.upcE,
    _ => BarcodeFormat.unknown,
  };
}

/// Outcome status of a barcode scan or static image detection session.
enum BarcodeScanStatus {
  /// Operation succeeded (check GetBarcodes() for detected results).
  ok(0),

  /// User cancelled the interactive scanner UI before capturing a code.
  cancelled(1),

  /// Camera permission was denied or required privacy declaration is missing.
  permissionDenied(2),

  /// Operation failed due to invalid input, runtime error, or decode failure.
  failed(3),

  /// Operation is not supported on the current platform or device.
  unsupported(4);

  /// Creates a [BarcodeScanStatus] with its native integer [value].
  const BarcodeScanStatus(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [BarcodeScanStatus] matching [value], falling back to [BarcodeScanStatus.ok].
  static BarcodeScanStatus fromValue(int value) => switch (value) {
    0 => BarcodeScanStatus.ok,
    1 => BarcodeScanStatus.cancelled,
    2 => BarcodeScanStatus.permissionDenied,
    3 => BarcodeScanStatus.failed,
    4 => BarcodeScanStatus.unsupported,
    _ => BarcodeScanStatus.ok,
  };
}

/// Opaque identifier for a single-shot location request.
///
/// A value of 0 indicates that no pending request was scheduled (for example, when the platform does not support location services).
typedef LocationRequestId = int;

/// Desired horizontal accuracy tier for location fixes.
enum LocationAccuracy {
  /// Coarse / approximate city-level accuracy (~3-5 km), lowest power usage.
  reduced(0),

  /// Approximate accuracy within roughly 100 meters.
  hundredMeters(1),

  /// High accuracy within roughly 10 meters.
  tenMeters(2),

  /// Highest general-purpose accuracy available from platform providers.
  best(3),

  /// Highest accuracy tuned for turn-by-turn navigation, highest power usage.
  bestForNavigation(4);

  /// Creates a [LocationAccuracy] with its native integer [value].
  const LocationAccuracy(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [LocationAccuracy] matching [value], falling back to [LocationAccuracy.reduced].
  static LocationAccuracy fromValue(int value) => switch (value) {
    0 => LocationAccuracy.reduced,
    1 => LocationAccuracy.hundredMeters,
    2 => LocationAccuracy.tenMeters,
    3 => LocationAccuracy.best,
    4 => LocationAccuracy.bestForNavigation,
    _ => LocationAccuracy.reduced,
  };
}

/// Normalized cross-platform status code for location and geocoding operations.
enum LocationStatus {
  /// Operation succeeded.
  ok(0),

  /// Operation was explicitly cancelled by the caller.
  cancelled(1),

  /// Location permission was denied or restricted by the user or OS policy.
  permissionDenied(2),

  /// System-wide location services are disabled or unavailable.
  serviceDisabled(3),

  /// Request timed out before a valid fix could be obtained.
  timeout(4),

  /// A network error prevented obtaining a fix or completing geocoding.
  networkError(5),

  /// Operation failed due to a platform or invalid-input error.
  failed(6),

  /// Location or geocoding is not supported on the current platform or device.
  unsupported(7);

  /// Creates a [LocationStatus] with its native integer [value].
  const LocationStatus(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [LocationStatus] matching [value], falling back to [LocationStatus.ok].
  static LocationStatus fromValue(int value) => switch (value) {
    0 => LocationStatus.ok,
    1 => LocationStatus.cancelled,
    2 => LocationStatus.permissionDenied,
    3 => LocationStatus.serviceDisabled,
    4 => LocationStatus.timeout,
    5 => LocationStatus.networkError,
    6 => LocationStatus.failed,
    7 => LocationStatus.unsupported,
    _ => LocationStatus.ok,
  };
}

/// Hardware sensor categories exposed by SensorManager.
enum SensorType {
  /// Neutral default / unrecognized sensor type.
  unknown(0),

  /// 3-axis accelerometer including gravity, normalized to m/s^2.
  accelerometer(1),

  /// 3-axis linear acceleration excluding gravity, normalized to m/s^2.
  userAccelerometer(2),

  /// 3-axis gyroscope measuring angular velocity in rad/s.
  gyroscope(3),

  /// 3-axis magnetometer measuring geomagnetic field in microtesla (uT).
  magnetometer(4),

  /// Ear/object proximity sensor reporting near/far state and optional distance in cm.
  proximity(5),

  /// Ambient light sensor measuring illuminance in lux (unsupported on iOS).
  ambientLight(6),

  /// Barometric pressure sensor measuring atmospheric pressure in hPa.
  barometer(7),

  /// Cumulative step counter since boot/session (may require Permission::Sensors).
  stepCounter(8);

  /// Creates a [SensorType] with its native integer [value].
  const SensorType(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [SensorType] matching [value], falling back to [SensorType.unknown].
  static SensorType fromValue(int value) => switch (value) {
    0 => SensorType.unknown,
    1 => SensorType.accelerometer,
    2 => SensorType.userAccelerometer,
    3 => SensorType.gyroscope,
    4 => SensorType.magnetometer,
    5 => SensorType.proximity,
    6 => SensorType.ambientLight,
    7 => SensorType.barometer,
    8 => SensorType.stepCounter,
    _ => SensorType.unknown,
  };
}

/// Requested sampling rate tier for continuous sensors.
///
/// The C++ sampling layer enforces a hard 100 Hz (10 ms minimum interval) cap even for SensorSamplingRate::Fastest to avoid Android 12+ `HIGH_SAMPLING_RATE_SENSORS` security exceptions and prevent cross-FFI main-thread queue flooding.
enum SensorSamplingRate {
  /// Low-rate sampling (~5 Hz / 200 ms interval).
  normal(0),

  /// UI-oriented sampling (~16 Hz / 60 ms interval).
  ui(1),

  /// Game-oriented sampling (~50 Hz / 20 ms interval).
  game(2),

  /// Fastest permitted sampling, hard-capped at 100 Hz (10 ms interval) in C++.
  fastest(3);

  /// Creates a [SensorSamplingRate] with its native integer [value].
  const SensorSamplingRate(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [SensorSamplingRate] matching [value], falling back to [SensorSamplingRate.normal].
  static SensorSamplingRate fromValue(int value) => switch (value) {
    0 => SensorSamplingRate.normal,
    1 => SensorSamplingRate.ui,
    2 => SensorSamplingRate.game,
    3 => SensorSamplingRate.fastest,
    _ => SensorSamplingRate.normal,
  };
}

/// Result of the most recently dismissed extended dialog. None while open.
enum MessageDialogResult {
  none(0),
  primary(1),
  secondary(2),
  close(3);

  /// Creates a [MessageDialogResult] with its native integer [value].
  const MessageDialogResult(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [MessageDialogResult] matching [value], falling back to [MessageDialogResult.none].
  static MessageDialogResult fromValue(int value) => switch (value) {
    0 => MessageDialogResult.none,
    1 => MessageDialogResult.primary,
    2 => MessageDialogResult.secondary,
    3 => MessageDialogResult.close,
    _ => MessageDialogResult.none,
  };
}

enum FileDialogMode {
  /// Select a single existing file.
  openFile(0),

  /// Select one or more existing files.
  openFiles(1),

  /// Choose a destination path to save a file.
  saveFile(2),

  /// Select a single directory.
  selectFolder(3),

  /// Select one or more directories.
  selectFolders(4);

  /// Creates a [FileDialogMode] with its native integer [value].
  const FileDialogMode(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [FileDialogMode] matching [value], falling back to [FileDialogMode.openFile].
  static FileDialogMode fromValue(int value) => switch (value) {
    0 => FileDialogMode.openFile,
    1 => FileDialogMode.openFiles,
    2 => FileDialogMode.saveFile,
    3 => FileDialogMode.selectFolder,
    4 => FileDialogMode.selectFolders,
    _ => FileDialogMode.openFile,
  };
}

enum FileDialogResult {
  /// No final outcome yet (initial state or picker in progress).
  none(0),

  /// User accepted the picker and selected one or more items.
  accepted(1),

  /// User cancelled or dismissed the picker without selecting.
  cancelled(2),

  /// Picker failed due to an invalid request, I/O error, or interruption.
  failed(3),

  /// Picker was rejected because permission or user activation was denied.
  permissionDenied(4),

  /// Picker or requested mode is unsupported on the current host.
  unsupported(5);

  /// Creates a [FileDialogResult] with its native integer [value].
  const FileDialogResult(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [FileDialogResult] matching [value], falling back to [FileDialogResult.none].
  static FileDialogResult fromValue(int value) => switch (value) {
    0 => FileDialogResult.none,
    1 => FileDialogResult.accepted,
    2 => FileDialogResult.cancelled,
    3 => FileDialogResult.failed,
    4 => FileDialogResult.permissionDenied,
    5 => FileDialogResult.unsupported,
    _ => FileDialogResult.none,
  };
}

/// Completion status of a system contact picker session.
enum ContactPickStatus {
  /// The user selected one or more contacts.
  ok(0),

  /// The user dismissed or cancelled the picker without selecting any contact.
  cancelled(1),

  /// The picker could not be presented or failed to read the selection.
  failed(2),

  /// System contact picking is not supported on this platform.
  unsupported(3);

  /// Creates a [ContactPickStatus] with its native integer [value].
  const ContactPickStatus(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ContactPickStatus] matching [value], falling back to [ContactPickStatus.ok].
  static ContactPickStatus fromValue(int value) => switch (value) {
    0 => ContactPickStatus.ok,
    1 => ContactPickStatus.cancelled,
    2 => ContactPickStatus.failed,
    3 => ContactPickStatus.unsupported,
    _ => ContactPickStatus.ok,
  };
}

/// Start menu shortcut handling for unpackaged Windows apps.
enum NotificationShortcutPolicy {
  /// Create a missing shortcut or update its application ID.
  requireCreate(0),

  /// Require a matching shortcut without modifying it.
  requireNoCreate(1),

  /// Use the supplied application ID without checking the shortcut.
  ignore(2);

  /// Creates a [NotificationShortcutPolicy] with its native integer [value].
  const NotificationShortcutPolicy(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [NotificationShortcutPolicy] matching [value], falling back to [NotificationShortcutPolicy.requireCreate].
  static NotificationShortcutPolicy fromValue(int value) => switch (value) {
    0 => NotificationShortcutPolicy.requireCreate,
    1 => NotificationShortcutPolicy.requireNoCreate,
    2 => NotificationShortcutPolicy.ignore,
    _ => NotificationShortcutPolicy.requireCreate,
  };
}

/// Reason reported by the desktop notification service.
enum NotificationCloseReason {
  /// Programmatic removal or no specific reason supplied.
  unknown(0),

  /// The user dismissed the notification.
  userCanceled(1),

  /// The notification expired.
  timedOut(2);

  /// Creates a [NotificationCloseReason] with its native integer [value].
  const NotificationCloseReason(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [NotificationCloseReason] matching [value], falling back to [NotificationCloseReason.unknown].
  static NotificationCloseReason fromValue(int value) => switch (value) {
    0 => NotificationCloseReason.unknown,
    1 => NotificationCloseReason.userCanceled,
    2 => NotificationCloseReason.timedOut,
    _ => NotificationCloseReason.unknown,
  };
}

/// Authorization state for system notifications.
enum NotificationPermissionStatus {
  /// Authorization has not yet been requested.
  notDetermined(0),

  /// Notifications are authorized.
  granted(1),

  /// Notifications were denied by the user or system settings.
  denied(2),

  /// Notifications are permanently denied and must be enabled in system settings.
  permanentlyDenied(3),

  /// Quiet provisional notification delivery is authorized (e.g. iOS).
  provisional(4),

  /// Notification permissions are not supported on this platform.
  unsupported(5);

  /// Creates a [NotificationPermissionStatus] with its native integer [value].
  const NotificationPermissionStatus(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [NotificationPermissionStatus] matching [value], falling back to [NotificationPermissionStatus.notDetermined].
  static NotificationPermissionStatus fromValue(int value) => switch (value) {
    0 => NotificationPermissionStatus.notDetermined,
    1 => NotificationPermissionStatus.granted,
    2 => NotificationPermissionStatus.denied,
    3 => NotificationPermissionStatus.permanentlyDenied,
    4 => NotificationPermissionStatus.provisional,
    5 => NotificationPermissionStatus.unsupported,
    _ => NotificationPermissionStatus.notDetermined,
  };
}

/// Importance level for a notification channel or slot.
enum NotificationImportance {
  /// Default importance (makes sound and appears in the notification shade).
  default_(0),

  /// Minimal importance (no sound, does not appear in the status bar).
  min(1),

  /// Low importance (no sound).
  low(2),

  /// High importance (makes sound and peeks as a heads-up notification).
  high(3);

  /// Creates a [NotificationImportance] with its native integer [value].
  const NotificationImportance(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [NotificationImportance] matching [value], falling back to [NotificationImportance.default_].
  static NotificationImportance fromValue(int value) => switch (value) {
    0 => NotificationImportance.default_,
    1 => NotificationImportance.min,
    2 => NotificationImportance.low,
    3 => NotificationImportance.high,
    _ => NotificationImportance.default_,
  };
}

/// Outcome status for saving an image or video to the system media library.
enum MediaSaveStatus {
  /// Media asset was successfully saved to the system media library or user media directory.
  ok(0),

  /// The user explicitly cancelled the system save confirmation prompt.
  cancelled(1),

  /// Permission was denied or required host usage descriptions are missing.
  permissionDenied(2),

  /// File I/O, encoding, or system media store error occurred.
  ioError(3),

  /// Media library saving is not supported on the current platform or build configuration.
  unsupported(4);

  /// Creates a [MediaSaveStatus] with its native integer [value].
  const MediaSaveStatus(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [MediaSaveStatus] matching [value], falling back to [MediaSaveStatus.ok].
  static MediaSaveStatus fromValue(int value) => switch (value) {
    0 => MediaSaveStatus.ok,
    1 => MediaSaveStatus.cancelled,
    2 => MediaSaveStatus.permissionDenied,
    3 => MediaSaveStatus.ioError,
    4 => MediaSaveStatus.unsupported,
    _ => MediaSaveStatus.ok,
  };
}

/// Media kind of a picked or captured asset.
enum MediaType {
  /// Unrecognized or undetermined media type.
  unknown(0),

  /// Still image (for example, JPEG, PNG, HEIC, GIF, or WebP).
  image(1),

  /// Video asset (for example, MP4 or QuickTime MOV).
  video(2),

  /// Live Photo / Moving Photo containing a still image and an optional paired video.
  livePhoto(3);

  /// Creates a [MediaType] with its native integer [value].
  const MediaType(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [MediaType] matching [value], falling back to [MediaType.unknown].
  static MediaType fromValue(int value) => switch (value) {
    0 => MediaType.unknown,
    1 => MediaType.image,
    2 => MediaType.video,
    3 => MediaType.livePhoto,
    _ => MediaType.unknown,
  };
}

/// Filter controlling which media kinds appear in the system gallery picker.
enum MediaFilter {
  /// Show still images (and Live Photos when include_live_photo is enabled).
  images(0),

  /// Show videos only.
  videos(1),

  /// Show both images and videos.
  imagesAndVideos(2);

  /// Creates a [MediaFilter] with its native integer [value].
  const MediaFilter(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [MediaFilter] matching [value], falling back to [MediaFilter.images].
  static MediaFilter fromValue(int value) => switch (value) {
    0 => MediaFilter.images,
    1 => MediaFilter.videos,
    2 => MediaFilter.imagesAndVideos,
    _ => MediaFilter.images,
  };
}

/// Preferred camera lens facing direction for CaptureFromCamera().
enum CameraDevice {
  /// Back / environment-facing camera (default).
  rear(0),

  /// Front / user-facing selfie camera.
  front(1);

  /// Creates a [CameraDevice] with its native integer [value].
  const CameraDevice(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [CameraDevice] matching [value], falling back to [CameraDevice.rear].
  static CameraDevice fromValue(int value) => switch (value) {
    0 => CameraDevice.rear,
    1 => CameraDevice.front,
    _ => CameraDevice.rear,
  };
}

/// Outcome status of a MediaPicker pick or camera capture operation.
enum MediaPickStatus {
  /// Operation succeeded and produced one or more media assets.
  ok(0),

  /// User dismissed or cancelled the picker or camera without selecting media.
  cancelled(1),

  /// Required permission (such as camera access) was denied or missing from host configuration.
  permissionDenied(2),

  /// Operation failed due to a runtime, I/O, or host integration error.
  failed(3),

  /// Media picking or camera capture is not supported on this platform or device.
  unsupported(4);

  /// Creates a [MediaPickStatus] with its native integer [value].
  const MediaPickStatus(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [MediaPickStatus] matching [value], falling back to [MediaPickStatus.ok].
  static MediaPickStatus fromValue(int value) => switch (value) {
    0 => MediaPickStatus.ok,
    1 => MediaPickStatus.cancelled,
    2 => MediaPickStatus.permissionDenied,
    3 => MediaPickStatus.failed,
    4 => MediaPickStatus.unsupported,
    _ => MediaPickStatus.ok,
  };
}

/// Runtime OS permission domains managed by PermissionManager.
enum Permission {
  /// Sentinel / unrecognized permission value.
  unknown(0),

  /// Camera / video capture device access.
  camera(1),

  /// Microphone / audio recording access.
  microphone(2),

  /// Read access to the user's photo and video library.
  ///
  /// **Warning:** On OpenHarmony, ordinary image/video selection MUST use the zero-permission system picker (MediaPicker / PhotoViewPicker). Do NOT declare the restricted ACL permission `ohos.permission.READ_IMAGEVIDEO` in `module.json5` unless your application has explicit store ACL approval.
  photosRead(3),

  /// Write/add access to save photos or videos into the user's media library.
  ///
  /// **Warning:** On OpenHarmony, saving images/videos SHOULD use the zero-permission MediaLibrary / SaveButton flow. Do NOT declare the restricted ACL permission `ohos.permission.WRITE_IMAGEVIDEO` in `module.json5` unless your application has explicit store ACL approval.
  photosAdd(4),

  /// Read access to audio media files (Android `READ_MEDIA_AUDIO`, OHOS `READ_AUDIO`).
  audioMediaRead(5),

  /// Precise foreground location access while the application is in use.
  locationWhenInUse(6),

  /// Background / always-on location access.
  ///
  /// **Note:** On Android 11+ (API 30+), `LocationWhenInUse` must be granted before requesting `LocationAlways`.
  locationAlways(7),

  /// Approximate (coarse) foreground location access.
  locationCoarse(8),

  /// User-facing local and push notifications permission.
  notifications(9),

  /// Bluetooth / BLE scanning and peripheral communication permission.
  bluetooth(10),

  /// Access to the user's contacts address book.
  ///
  /// **Warning:** On OpenHarmony, picking a contact MUST use the zero-permission system picker (ContactPicker). Do NOT declare the restricted ACL permission `ohos.permission.READ_CONTACTS` in `module.json5` unless your application has explicit store ACL approval.
  contacts(11),

  /// Access to the user's calendar events.
  calendar(12),

  /// Access to the user's reminders / tasks store.
  reminders(13),

  /// Body / motion & fitness sensors access.
  ///
  /// **Note:** On Android 10+ (API 29+), maps to `BODY_SENSORS` and `ACTIVITY_RECOGNITION` (required for step counter/detector) and filters checks/requests to whichever permission(s) are declared in `AndroidManifest.xml`. On API &lt; 29, maps to `BODY_SENSORS` only.
  sensors(14),

  /// Pasteboard / clipboard read permission (OpenHarmony `READ_PASTEBOARD`).
  pasteboardRead(15);

  /// Creates a [Permission] with its native integer [value].
  const Permission(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [Permission] matching [value], falling back to [Permission.unknown].
  static Permission fromValue(int value) => switch (value) {
    0 => Permission.unknown,
    1 => Permission.camera,
    2 => Permission.microphone,
    3 => Permission.photosRead,
    4 => Permission.photosAdd,
    5 => Permission.audioMediaRead,
    6 => Permission.locationWhenInUse,
    7 => Permission.locationAlways,
    8 => Permission.locationCoarse,
    9 => Permission.notifications,
    10 => Permission.bluetooth,
    11 => Permission.contacts,
    12 => Permission.calendar,
    13 => Permission.reminders,
    14 => Permission.sensors,
    15 => Permission.pasteboardRead,
    _ => Permission.unknown,
  };
}

/// Normalized cross-platform authorization status for a Permission.
enum PermissionStatus {
  /// Never requested yet; system authorization prompt can be presented.
  notDetermined(0),

  /// Full access granted by the user or not gated on this OS version.
  granted(1),

  /// Partial user-selected access (iOS 14+ Selected Photos, Android 14+ Visual User Selected).
  limited(2),

  /// Denied once, where the OS still allows re-prompting (e.g. Android first denial).
  denied(3),

  /// Permanently denied ("Don't ask again" or iOS/OpenHarmony post-denial); requires OpenAppSettingsAsync().
  permanentlyDenied(4),

  /// Restricted by MDM, Parental Controls, or missing mandatory host manifest/plist declaration.
  restricted(5);

  /// Creates a [PermissionStatus] with its native integer [value].
  const PermissionStatus(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [PermissionStatus] matching [value], falling back to [PermissionStatus.notDetermined].
  static PermissionStatus fromValue(int value) => switch (value) {
    0 => PermissionStatus.notDetermined,
    1 => PermissionStatus.granted,
    2 => PermissionStatus.limited,
    3 => PermissionStatus.denied,
    4 => PermissionStatus.permanentlyDenied,
    5 => PermissionStatus.restricted,
    _ => PermissionStatus.notDetermined,
  };
}

/// The kind of content bound to a capture source.
enum CaptureSourceType {
  /// No live target.
  none(0),

  /// One display.
  display(1),

  /// One application window.
  window(2),

  /// A valid system-selected source whose kind is not disclosed by the platform.
  unknown(3);

  /// Creates a [CaptureSourceType] with its native integer [value].
  const CaptureSourceType(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [CaptureSourceType] matching [value], falling back to [CaptureSourceType.none].
  static CaptureSourceType fromValue(int value) => switch (value) {
    0 => CaptureSourceType.none,
    1 => CaptureSourceType.display,
    2 => CaptureSourceType.window,
    3 => CaptureSourceType.unknown,
    _ => CaptureSourceType.none,
  };
}

/// Opaque identifier for an in-flight view capture request.
///
/// Non-zero values identify a pending asynchronous capture started by ScreenCapturer::CaptureView() that can be queried with ScreenCapturer::IsViewCapturePending() or cancelled with ScreenCapturer::CancelViewCapture(). Zero indicates the call did not start a pending request (empty callback or synchronous settlement without a main-thread dispatcher).
typedef ViewCaptureRequestId = int;

/// Strategy used to capture a single View into an independent SDR image.
///
/// Separates offscreen direct rendering of a view subtree from cropping an OS-authorized window capture. Backends never silently switch from an explicitly requested method to another, never bypass platform screen recording authorization, and never silently widen the capture scope beyond the view.
enum ViewCaptureMethod {
  /// Automatically choose the backend's preferred supported direct capture method without prompting for OS screen-recording permission. Currently resolves to DirectSnapshot on platforms that support view rendering.
  auto(0),

  /// Directly render the view's visual subtree offscreen without capturing other windows or requiring OS screen-recording authorization. Immune to occlusion by overlapping external windows.
  directSnapshot(1),

  /// Capture the owning window through the authorized window capture pipeline (ScreenCaptureKit on macOS 14+, Windows.Graphics.Capture on Windows 10 2004+, or GTK 4 window snapshot on Linux) and crop strictly to the view's rounded physical-pixel bounds inside that window. Obeys ScreenCapturer authorization and source exclusivity rules and never silently falls back to DirectSnapshot.
  windowCrop(2);

  /// Creates a [ViewCaptureMethod] with its native integer [value].
  const ViewCaptureMethod(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewCaptureMethod] matching [value], falling back to [ViewCaptureMethod.auto].
  static ViewCaptureMethod fromValue(int value) => switch (value) {
    0 => ViewCaptureMethod.auto,
    1 => ViewCaptureMethod.directSnapshot,
    2 => ViewCaptureMethod.windowCrop,
    _ => ViewCaptureMethod.auto,
  };
}

/// Pixel channel layout and alpha association of a captured view image.
enum ViewCapturePixelFormat {
  /// Pixel format is unavailable (for example, when capture did not succeed).
  unknown(0),

  /// 8-bit per channel BGRA with premultiplied alpha (32 bits per pixel).
  bgra8Premultiplied(1),

  /// 8-bit per channel BGRA with straight (unassociated) alpha (32 bits per pixel).
  bgra8Straight(2),

  /// 8-bit per channel RGBA with premultiplied alpha (32 bits per pixel).
  rgba8Premultiplied(3),

  /// 8-bit per channel RGBA with straight (unassociated) alpha (32 bits per pixel).
  rgba8Straight(4);

  /// Creates a [ViewCapturePixelFormat] with its native integer [value].
  const ViewCapturePixelFormat(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewCapturePixelFormat] matching [value], falling back to [ViewCapturePixelFormat.unknown].
  static ViewCapturePixelFormat fromValue(int value) => switch (value) {
    0 => ViewCapturePixelFormat.unknown,
    1 => ViewCapturePixelFormat.bgra8Premultiplied,
    2 => ViewCapturePixelFormat.bgra8Straight,
    3 => ViewCapturePixelFormat.rgba8Premultiplied,
    4 => ViewCapturePixelFormat.rgba8Straight,
    _ => ViewCapturePixelFormat.unknown,
  };
}

/// Color space of the SDR pixels returned by a view capture.
enum ViewCaptureColorSpace {
  /// Color space is unavailable (for example, when capture did not succeed).
  unknown(0),

  /// Standard IEC 61966-2-1 sRGB SDR color space.
  srgb(1);

  /// Creates a [ViewCaptureColorSpace] with its native integer [value].
  const ViewCaptureColorSpace(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewCaptureColorSpace] matching [value], falling back to [ViewCaptureColorSpace.unknown].
  static ViewCaptureColorSpace fromValue(int value) => switch (value) {
    0 => ViewCaptureColorSpace.unknown,
    1 => ViewCaptureColorSpace.srgb,
    _ => ViewCaptureColorSpace.unknown,
  };
}

/// Occlusion semantics of the capture method that produced a view image.
enum ViewCaptureOcclusionBehavior {
  /// Occlusion semantics are unavailable (for example, when capture did not succeed).
  unknown(0),

  /// Overlapping external windows are excluded from the captured image because the view or its owning window surface is captured independently of other desktop windows.
  excluded(1),

  /// Overlapping external windows or desktop surfaces may occlude the captured pixels.
  mayOcclude(2);

  /// Creates a [ViewCaptureOcclusionBehavior] with its native integer [value].
  const ViewCaptureOcclusionBehavior(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewCaptureOcclusionBehavior] matching [value], falling back to [ViewCaptureOcclusionBehavior.unknown].
  static ViewCaptureOcclusionBehavior fromValue(int value) => switch (value) {
    0 => ViewCaptureOcclusionBehavior.unknown,
    1 => ViewCaptureOcclusionBehavior.excluded,
    2 => ViewCaptureOcclusionBehavior.mayOcclude,
    _ => ViewCaptureOcclusionBehavior.unknown,
  };
}

/// Machine-readable outcome of a single view capture request.
enum ViewCaptureStatus {
  /// No outcome yet (neutral default).
  none(0),

  /// Capture succeeded and ViewCaptureResult::image holds an independent SDR image.
  succeeded(1),

  /// Target view was null or is not mounted in a live window.
  notMounted(2),

  /// Target view, an ancestor view, or the owning window is hidden or minimized.
  hidden(3),

  /// Target view or requested sub-region resolved to an empty pixel area after clipping.
  emptyRegion(4),

  /// Requested sub-region or option values are invalid (non-finite, negative, or out of view bounds).
  invalidRegion(5),

  /// Platform screen or window capture authorization was denied or not granted.
  permissionDenied(6),

  /// The owning window was closed or destroyed while the asynchronous capture was in flight.
  windowDestroyed(7),

  /// The capture was cancelled via ScreenCapturer::CancelViewCapture() before settlement.
  cancelled(8),

  /// The requested capture method, view backend, or option combination is unsupported.
  unsupported(9),

  /// Capture failed due to an unexpected platform rendering, cropping, source-mismatch, or runtime error.
  failed(10);

  /// Creates a [ViewCaptureStatus] with its native integer [value].
  const ViewCaptureStatus(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewCaptureStatus] matching [value], falling back to [ViewCaptureStatus.none].
  static ViewCaptureStatus fromValue(int value) => switch (value) {
    0 => ViewCaptureStatus.none,
    1 => ViewCaptureStatus.succeeded,
    2 => ViewCaptureStatus.notMounted,
    3 => ViewCaptureStatus.hidden,
    4 => ViewCaptureStatus.emptyRegion,
    5 => ViewCaptureStatus.invalidRegion,
    6 => ViewCaptureStatus.permissionDenied,
    7 => ViewCaptureStatus.windowDestroyed,
    8 => ViewCaptureStatus.cancelled,
    9 => ViewCaptureStatus.unsupported,
    10 => ViewCaptureStatus.failed,
    _ => ViewCaptureStatus.none,
  };
}

/// State of one recording attempt; terminal recorders cannot restart.
enum ScreenRecordingState {
  /// No request has been accepted.
  idle(0),

  /// Starting capture and the encoder.
  starting(1),

  /// At least one frame has been accepted by the encoder.
  recording(2),

  /// Finalizing output or discarding a cancelled recording.
  stopping(3),

  /// The finished file has been published.
  completed(4),

  /// Cancellation and cleanup completed.
  cancelled(5),

  /// Capture, encoding, publication or cleanup failed.
  failed(6);

  /// Creates a [ScreenRecordingState] with its native integer [value].
  const ScreenRecordingState(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ScreenRecordingState] matching [value], falling back to [ScreenRecordingState.idle].
  static ScreenRecordingState fromValue(int value) => switch (value) {
    0 => ScreenRecordingState.idle,
    1 => ScreenRecordingState.starting,
    2 => ScreenRecordingState.recording,
    3 => ScreenRecordingState.stopping,
    4 => ScreenRecordingState.completed,
    5 => ScreenRecordingState.cancelled,
    6 => ScreenRecordingState.failed,
    _ => ScreenRecordingState.idle,
  };
}

/// Audio session usage category controlling focus coordination and mixing behavior.
enum AudioSessionCategory {
  /// Mix with other apps and respect the hardware mute switch.
  ambient(0),

  /// Primary media playback; interrupts other non-mixable audio when active.
  playback(1),

  /// Microphone capture only.
  record(2),

  /// Full-duplex voice communication or voice message preview with capture.
  playAndRecord(3),

  /// Transient navigation or TTS prompt that ducks background music.
  voicePrompt(4);

  /// Creates a [AudioSessionCategory] with its native integer [value].
  const AudioSessionCategory(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [AudioSessionCategory] matching [value], falling back to [AudioSessionCategory.ambient].
  static AudioSessionCategory fromValue(int value) => switch (value) {
    0 => AudioSessionCategory.ambient,
    1 => AudioSessionCategory.playback,
    2 => AudioSessionCategory.record,
    3 => AudioSessionCategory.playAndRecord,
    4 => AudioSessionCategory.voicePrompt,
    _ => AudioSessionCategory.ambient,
  };
}

/// Active audio output route classification.
enum AudioRoute {
  /// The active audio output route could not be determined.
  unknown(0),

  /// Built-in phone receiver / earpiece.
  builtInEarpiece(1),

  /// Built-in device loudspeaker.
  builtInSpeaker(2),

  /// Wired headphones, headset, or analog line-out jack.
  wiredHeadset(3),

  /// Bluetooth audio device (A2DP, HFP/SCO, BLE Audio, or hearing aid).
  bluetooth(4),

  /// USB audio headset, DAC, or accessory.
  usb(5),

  /// External digital or display audio output (HDMI, DisplayPort, AirPlay, CarPlay).
  external(6);

  /// Creates a [AudioRoute] with its native integer [value].
  const AudioRoute(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [AudioRoute] matching [value], falling back to [AudioRoute.unknown].
  static AudioRoute fromValue(int value) => switch (value) {
    0 => AudioRoute.unknown,
    1 => AudioRoute.builtInEarpiece,
    2 => AudioRoute.builtInSpeaker,
    3 => AudioRoute.wiredHeadset,
    4 => AudioRoute.bluetooth,
    5 => AudioRoute.usb,
    6 => AudioRoute.external,
    _ => AudioRoute.unknown,
  };
}

/// Lifecycle phase of an audio session interruption (such as a phone call or alarm).
enum AudioInterruptionType {
  /// The interruption has ended and audio playback or capture may resume.
  ended(0),

  /// The audio session was interrupted by another system or app audio source.
  began(1);

  /// Creates a [AudioInterruptionType] with its native integer [value].
  const AudioInterruptionType(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [AudioInterruptionType] matching [value], falling back to [AudioInterruptionType.ended].
  static AudioInterruptionType fromValue(int value) => switch (value) {
    0 => AudioInterruptionType.ended,
    1 => AudioInterruptionType.began,
    _ => AudioInterruptionType.ended,
  };
}

/// Reason why the active audio output route changed.
enum AudioRouteChangeReason {
  /// Reason could not be determined or does not match a specific category.
  unknown(0),

  /// A new audio output device (such as headphones or Bluetooth) became available.
  newDeviceAvailable(1),

  /// The previously active audio output device was disconnected or became unavailable.
  oldDeviceUnavailable(2),

  /// The audio session category or mode was reconfigured.
  categoryChange(3),

  /// The output route was explicitly overridden (for example, speakerphone toggle).
  override(4);

  /// Creates a [AudioRouteChangeReason] with its native integer [value].
  const AudioRouteChangeReason(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [AudioRouteChangeReason] matching [value], falling back to [AudioRouteChangeReason.unknown].
  static AudioRouteChangeReason fromValue(int value) => switch (value) {
    0 => AudioRouteChangeReason.unknown,
    1 => AudioRouteChangeReason.newDeviceAvailable,
    2 => AudioRouteChangeReason.oldDeviceUnavailable,
    3 => AudioRouteChangeReason.categoryChange,
    4 => AudioRouteChangeReason.override,
    _ => AudioRouteChangeReason.unknown,
  };
}

/// Lifecycle and playback state of an AudioPlayer instance.
enum AudioPlayerState {
  /// No media source is loaded or playback has been reset.
  idle(0),

  /// Media source metadata or initial stream buffers are loading asynchronously.
  loading(1),

  /// Media source is prepared and ready to start playback.
  ready(2),

  /// Audio is actively playing.
  playing(3),

  /// Playback is paused and can resume from the current position.
  paused(4),

  /// Playback reached the end of the media source (when not looping).
  completed(5),

  /// An unrecoverable source or decoder error occurred.
  error(6);

  /// Creates a [AudioPlayerState] with its native integer [value].
  const AudioPlayerState(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [AudioPlayerState] matching [value], falling back to [AudioPlayerState.idle].
  static AudioPlayerState fromValue(int value) => switch (value) {
    0 => AudioPlayerState.idle,
    1 => AudioPlayerState.loading,
    2 => AudioPlayerState.ready,
    3 => AudioPlayerState.playing,
    4 => AudioPlayerState.paused,
    5 => AudioPlayerState.completed,
    6 => AudioPlayerState.error,
    _ => AudioPlayerState.idle,
  };
}

/// Audio output container and codec format for file-based microphone recording.
enum AudioRecordFormat {
  /// Hardware/OS AAC encoded audio in an `.m4a` container (default for voice messages).
  aacM4a(0),

  /// Uncompressed 16-bit signed little-endian PCM in a `.wav` container.
  wavPcm16(1),

  /// Opus encoded audio in an `.ogg` container where supported by the OS codec.
  opusOgg(2);

  /// Creates a [AudioRecordFormat] with its native integer [value].
  const AudioRecordFormat(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [AudioRecordFormat] matching [value], falling back to [AudioRecordFormat.aacM4a].
  static AudioRecordFormat fromValue(int value) => switch (value) {
    0 => AudioRecordFormat.aacM4a,
    1 => AudioRecordFormat.wavPcm16,
    2 => AudioRecordFormat.opusOgg,
    _ => AudioRecordFormat.aacM4a,
  };
}

/// Lifecycle state of an AudioRecorder instance.
enum AudioRecorderState {
  /// No recording is in progress and the recorder is ready to start.
  idle(0),

  /// Actively capturing microphone audio.
  recording(1),

  /// Capture is temporarily paused and can be resumed, stopped, or cancelled.
  paused(2),

  /// Finalizing output or cleaning up after a stop or cancel request.
  stopping(3),

  /// The last recording session terminated due to an error.
  error(4);

  /// Creates a [AudioRecorderState] with its native integer [value].
  const AudioRecorderState(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [AudioRecorderState] matching [value], falling back to [AudioRecorderState.idle].
  static AudioRecorderState fromValue(int value) => switch (value) {
    0 => AudioRecorderState.idle,
    1 => AudioRecorderState.recording,
    2 => AudioRecorderState.paused,
    3 => AudioRecorderState.stopping,
    4 => AudioRecorderState.error,
    _ => AudioRecorderState.idle,
  };
}

/// Lifecycle state of a SpeechSynthesizer instance.
enum SpeechSynthesizerState {
  /// No utterance is currently active.
  idle(0),

  /// Actively synthesizing and playing speech audio.
  speaking(1),

  /// Speech playback is temporarily paused and can be resumed or stopped.
  paused(2);

  /// Creates a [SpeechSynthesizerState] with its native integer [value].
  const SpeechSynthesizerState(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [SpeechSynthesizerState] matching [value], falling back to [SpeechSynthesizerState.idle].
  static SpeechSynthesizerState fromValue(int value) => switch (value) {
    0 => SpeechSynthesizerState.idle,
    1 => SpeechSynthesizerState.speaking,
    2 => SpeechSynthesizerState.paused,
    _ => SpeechSynthesizerState.idle,
  };
}

/// Combined microphone and speech-recognition authorization state.
enum SpeechAuthorizationStatus {
  /// Authorization has not been requested yet.
  notDetermined(0),

  /// Both microphone and speech recognition permissions are granted.
  authorized(1),

  /// One or more required permissions were denied or restricted by the user/system.
  denied(2),

  /// Speech recognition is unavailable on this platform or device configuration.
  unavailable(3);

  /// Creates a [SpeechAuthorizationStatus] with its native integer [value].
  const SpeechAuthorizationStatus(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [SpeechAuthorizationStatus] matching [value], falling back to [SpeechAuthorizationStatus.notDetermined].
  static SpeechAuthorizationStatus fromValue(int value) => switch (value) {
    0 => SpeechAuthorizationStatus.notDetermined,
    1 => SpeechAuthorizationStatus.authorized,
    2 => SpeechAuthorizationStatus.denied,
    3 => SpeechAuthorizationStatus.unavailable,
    _ => SpeechAuthorizationStatus.notDetermined,
  };
}

/// Categorized failure reason emitted by SpeechRecognitionFailedEvent.
enum SpeechRecognizerErrorCode {
  /// No error.
  none(0),

  /// Microphone capture permission was denied or missing.
  microphonePermissionDenied(1),

  /// OS speech recognition permission was denied or missing.
  speechPermissionDenied(2),

  /// Speech recognition is not supported on this platform.
  unsupportedPlatform(3),

  /// Requested language locale is not supported by the recognizer.
  languageUnsupported(4),

  /// Recognizer service is temporarily unavailable or busy.
  recognizerUnavailable(5),

  /// Audio input hardware or session could not be configured.
  audioInputUnavailable(6),

  /// Recognition session failed to start.
  startFailed(7),

  /// Audio session or route interruption terminated recognition.
  interrupted(8),

  /// Runtime recognition error reported by the platform engine.
  recognitionFailed(9);

  /// Creates a [SpeechRecognizerErrorCode] with its native integer [value].
  const SpeechRecognizerErrorCode(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [SpeechRecognizerErrorCode] matching [value], falling back to [SpeechRecognizerErrorCode.none].
  static SpeechRecognizerErrorCode fromValue(int value) => switch (value) {
    0 => SpeechRecognizerErrorCode.none,
    1 => SpeechRecognizerErrorCode.microphonePermissionDenied,
    2 => SpeechRecognizerErrorCode.speechPermissionDenied,
    3 => SpeechRecognizerErrorCode.unsupportedPlatform,
    4 => SpeechRecognizerErrorCode.languageUnsupported,
    5 => SpeechRecognizerErrorCode.recognizerUnavailable,
    6 => SpeechRecognizerErrorCode.audioInputUnavailable,
    7 => SpeechRecognizerErrorCode.startFailed,
    8 => SpeechRecognizerErrorCode.interrupted,
    9 => SpeechRecognizerErrorCode.recognitionFailed,
    _ => SpeechRecognizerErrorCode.none,
  };
}

/// Semantic intensity styles for impact haptic feedback.
enum HapticImpactStyle {
  /// Balanced default impact suitable for standard UI collisions and snaps.
  medium(0),

  /// Light, subtle tap suitable for small controls and delicate interactions.
  light(1),

  /// Strong, pronounced impact suitable for heavy objects or decisive actions.
  heavy(2),

  /// Cushioned, lower-sharpness impact suitable for flexible or soft surfaces.
  soft(3),

  /// Crisp, high-sharpness impact suitable for rigid or mechanical detents.
  rigid(4);

  /// Creates a [HapticImpactStyle] with its native integer [value].
  const HapticImpactStyle(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [HapticImpactStyle] matching [value], falling back to [HapticImpactStyle.medium].
  static HapticImpactStyle fromValue(int value) => switch (value) {
    0 => HapticImpactStyle.medium,
    1 => HapticImpactStyle.light,
    2 => HapticImpactStyle.heavy,
    3 => HapticImpactStyle.soft,
    4 => HapticImpactStyle.rigid,
    _ => HapticImpactStyle.medium,
  };
}

/// Semantic outcomes for notification haptic feedback.
enum HapticNotificationType {
  /// Indicates that a task or operation succeeded.
  success(0),

  /// Indicates a cautionary state or attention-worthy event.
  warning(1),

  /// Indicates that a task or operation failed.
  error(2);

  /// Creates a [HapticNotificationType] with its native integer [value].
  const HapticNotificationType(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [HapticNotificationType] matching [value], falling back to [HapticNotificationType.success].
  static HapticNotificationType fromValue(int value) => switch (value) {
    0 => HapticNotificationType.success,
    1 => HapticNotificationType.warning,
    2 => HapticNotificationType.error,
    _ => HapticNotificationType.success,
  };
}

/// Outcome status reported when a system share sheet session settles.
enum ShareStatus {
  /// No final outcome yet (initial/default value).
  none(0),

  /// User completed sharing with a target application or service.
  completed(1),

  /// User dismissed or canceled the share sheet without selecting a target.
  canceled(2),

  /// Sharing failed due to invalid/empty content, file access error, or an OS failure.
  failed(3),

  /// System share sheet is not supported on the current platform or host.
  unsupported(4);

  /// Creates a [ShareStatus] with its native integer [value].
  const ShareStatus(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ShareStatus] matching [value], falling back to [ShareStatus.none].
  static ShareStatus fromValue(int value) => switch (value) {
    0 => ShareStatus.none,
    1 => ShareStatus.completed,
    2 => ShareStatus.canceled,
    3 => ShareStatus.failed,
    4 => ShareStatus.unsupported,
    _ => ShareStatus.none,
  };
}

/// Playback state advertised to system media controls (lock screen, Dynamic Island, Live Window, notification shade, and desktop media applets).
enum MediaPlaybackState {
  /// No active playback session or state has been cleared.
  none(0),

  /// Playback is stopped.
  stopped(1),

  /// Playback is paused at the current position.
  paused(2),

  /// Media is actively playing.
  playing(3),

  /// Media is loading or buffering before resuming playback.
  buffering(4);

  /// Creates a [MediaPlaybackState] with its native integer [value].
  const MediaPlaybackState(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [MediaPlaybackState] matching [value], falling back to [MediaPlaybackState.none].
  static MediaPlaybackState fromValue(int value) => switch (value) {
    0 => MediaPlaybackState.none,
    1 => MediaPlaybackState.stopped,
    2 => MediaPlaybackState.paused,
    3 => MediaPlaybackState.playing,
    4 => MediaPlaybackState.buffering,
    _ => MediaPlaybackState.none,
  };
}

/// Remote media control commands triggered by lock screen controls, headsets, car stereos, or desktop media controllers.
enum MediaRemoteCommand {
  /// Sentinel / unknown command.
  none(0),

  /// Start or resume playback.
  play(1),

  /// Pause playback.
  pause(2),

  /// Toggle between playing and paused states (e.g., single-click headset button).
  togglePlayPause(3),

  /// Stop playback.
  stop(4),

  /// Skip to the next track.
  nextTrack(5),

  /// Return to the previous track.
  previousTrack(6),

  /// Skip or scrub forward.
  seekForward(7),

  /// Skip or scrub backward.
  seekBackward(8),

  /// Seek to an absolute playback position in seconds.
  seekTo(9);

  /// Creates a [MediaRemoteCommand] with its native integer [value].
  const MediaRemoteCommand(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [MediaRemoteCommand] matching [value], falling back to [MediaRemoteCommand.none].
  static MediaRemoteCommand fromValue(int value) => switch (value) {
    0 => MediaRemoteCommand.none,
    1 => MediaRemoteCommand.play,
    2 => MediaRemoteCommand.pause,
    3 => MediaRemoteCommand.togglePlayPause,
    4 => MediaRemoteCommand.stop,
    5 => MediaRemoteCommand.nextTrack,
    6 => MediaRemoteCommand.previousTrack,
    7 => MediaRemoteCommand.seekForward,
    8 => MediaRemoteCommand.seekBackward,
    9 => MediaRemoteCommand.seekTo,
    _ => MediaRemoteCommand.none,
  };
}

/// Power and authorization state of the local Bluetooth LE adapter.
enum BleAdapterState {
  /// Adapter state has not been determined yet or is transitioning.
  unknown(0),

  /// Bluetooth LE is not supported on this device or platform.
  unsupported(1),

  /// Application lacks required OS Bluetooth permissions.
  unauthorized(2),

  /// Bluetooth hardware radio is currently powered off.
  poweredOff(3),

  /// Bluetooth LE adapter is powered on and ready for scanning and GATT I/O.
  poweredOn(4);

  /// Creates a [BleAdapterState] with its native integer [value].
  const BleAdapterState(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [BleAdapterState] matching [value], falling back to [BleAdapterState.unknown].
  static BleAdapterState fromValue(int value) => switch (value) {
    0 => BleAdapterState.unknown,
    1 => BleAdapterState.unsupported,
    2 => BleAdapterState.unauthorized,
    3 => BleAdapterState.poweredOff,
    4 => BleAdapterState.poweredOn,
    _ => BleAdapterState.unknown,
  };
}

/// Connection lifecycle state of a remote BlePeripheral.
enum BleConnectionState {
  /// Peripheral is disconnected.
  disconnected(0),

  /// GATT connection attempt is in progress.
  connecting(1),

  /// Peripheral is connected and ready for GATT discovery and I/O.
  connected(2),

  /// Disconnection is in progress.
  disconnecting(3);

  /// Creates a [BleConnectionState] with its native integer [value].
  const BleConnectionState(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [BleConnectionState] matching [value], falling back to [BleConnectionState.disconnected].
  static BleConnectionState fromValue(int value) => switch (value) {
    0 => BleConnectionState.disconnected,
    1 => BleConnectionState.connecting,
    2 => BleConnectionState.connected,
    3 => BleConnectionState.disconnecting,
    _ => BleConnectionState.disconnected,
  };
}

/// NDEF Type Name Format (TNF) as defined by the NFC Forum NDEF specification.
enum NfcTnfType {
  /// Empty record (TNF 0x00). Default neutral value when no record is present.
  empty(0),

  /// NFC Forum well-known type (TNF 0x01), e.g. "T" (Text) or "U" (URI).
  wellKnown(1),

  /// RFC 2046 media-type / MIME record (TNF 0x02).
  mimeMedia(2),

  /// RFC 3986 absolute URI record (TNF 0x03).
  absoluteUri(3),

  /// NFC Forum external type record (TNF 0x04).
  external(4),

  /// Unknown payload type (TNF 0x05).
  unknown(5),

  /// Unchanged / chunked record continuation (TNF 0x06).
  unchanged(6);

  /// Creates a [NfcTnfType] with its native integer [value].
  const NfcTnfType(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [NfcTnfType] matching [value], falling back to [NfcTnfType.empty].
  static NfcTnfType fromValue(int value) => switch (value) {
    0 => NfcTnfType.empty,
    1 => NfcTnfType.wellKnown,
    2 => NfcTnfType.mimeMedia,
    3 => NfcTnfType.absoluteUri,
    4 => NfcTnfType.external,
    5 => NfcTnfType.unknown,
    6 => NfcTnfType.unchanged,
    _ => NfcTnfType.empty,
  };
}

/// Reason why an active NFC tag discovery session stopped.
enum NfcSessionStopReason {
  /// The user dismissed or cancelled the system scanning UI.
  userCancelled(0),

  /// The session finished normally (explicit stop or first-read auto-invalidation).
  completed(1),

  /// The system scanning session timed out before a tag was processed.
  timeout(2),

  /// A system or hardware error terminated the session.
  systemError(3),

  /// NFC hardware or NDEF scanning is unsupported or disabled on this device.
  unsupported(4);

  /// Creates a [NfcSessionStopReason] with its native integer [value].
  const NfcSessionStopReason(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [NfcSessionStopReason] matching [value], falling back to [NfcSessionStopReason.userCancelled].
  static NfcSessionStopReason fromValue(int value) => switch (value) {
    0 => NfcSessionStopReason.userCancelled,
    1 => NfcSessionStopReason.completed,
    2 => NfcSessionStopReason.timeout,
    3 => NfcSessionStopReason.systemError,
    4 => NfcSessionStopReason.unsupported,
    _ => NfcSessionStopReason.userCancelled,
  };
}

/// Opaque identifier for an active transient background task lease.
///
/// Non-zero values identify an active lease acquired via BackgroundTaskManager::BeginTask(). Zero represents an invalid or failed task request.
typedef BackgroundTaskId = int;

/// Unique identifier for a view instance. Shared by every View subclass.
typedef ViewId = int;

/// How a View places its subviews.
enum ViewLayout {
  /// Subviews keep the frame given by View::SetFrame(). The default.
  absolute(0),

  /// Left to right. SetSpacing() separates neighbours, SetPadding() insets the whole row from the container's edges.
  row(1),

  /// Top to bottom, with the same knobs as Row.
  column(2);

  /// Creates a [ViewLayout] with its native integer [value].
  const ViewLayout(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewLayout] matching [value], falling back to [ViewLayout.absolute].
  static ViewLayout fromValue(int value) => switch (value) {
    0 => ViewLayout.absolute,
    1 => ViewLayout.row,
    2 => ViewLayout.column,
    _ => ViewLayout.absolute,
  };
}

/// Cross-axis placement of a subview inside a Row or Column.
enum ViewAlignment {
  /// The subview fills the cross axis. The default.
  stretch(0),

  /// Top of a Row, left of a Column.
  start(1),

  /// Centred on the cross axis.
  center(2),

  /// Bottom of a Row, right of a Column.
  end(3);

  /// Creates a [ViewAlignment] with its native integer [value].
  const ViewAlignment(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewAlignment] matching [value], falling back to [ViewAlignment.stretch].
  static ViewAlignment fromValue(int value) => switch (value) {
    0 => ViewAlignment.stretch,
    1 => ViewAlignment.start,
    2 => ViewAlignment.center,
    3 => ViewAlignment.end,
    _ => ViewAlignment.stretch,
  };
}

/// Horizontal placement of text inside a Label or TextField.
enum TextAlignment {
  /// Leading edge: left in left-to-right locales.
  start(0),

  /// Centred.
  center(1),

  /// Trailing edge: right in left-to-right locales.
  end(2);

  /// Creates a [TextAlignment] with its native integer [value].
  const TextAlignment(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [TextAlignment] matching [value], falling back to [TextAlignment.start].
  static TextAlignment fromValue(int value) => switch (value) {
    0 => TextAlignment.start,
    1 => TextAlignment.center,
    2 => TextAlignment.end,
    _ => TextAlignment.start,
  };
}

/// Vertical placement of text inside a Label's content box.
///
/// The vertical alignment reference box is the Label's inner content rectangle (its frame inset by `TextLayoutMetrics::content_insets`), in logical points with the origin at the Label's top-left corner and y growing downwards.
enum TextVerticalAlignment {
  /// Aligns the top of the laid-out text block with the top of the content box. The default.
  top(0),

  /// Centres the laid-out text block vertically within the content box.
  center(1),

  /// Aligns the bottom of the laid-out text block with the bottom of the content box.
  bottom(2);

  /// Creates a [TextVerticalAlignment] with its native integer [value].
  const TextVerticalAlignment(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [TextVerticalAlignment] matching [value], falling back to [TextVerticalAlignment.top].
  static TextVerticalAlignment fromValue(int value) => switch (value) {
    0 => TextVerticalAlignment.top,
    1 => TextVerticalAlignment.center,
    2 => TextVerticalAlignment.bottom,
    _ => TextVerticalAlignment.top,
  };
}

/// Where an ellipsis is inserted when a Label or measured text overflows its available line limit and width.
///
/// `Tail` is the default (value 0) so existing callers that configure `line_limit > 0` without selecting a truncation mode retain trailing-ellipsis behaviour. When `line_limit <= 0` (unlimited lines), text wraps without inserting an ellipsis regardless of truncation mode.
enum TextTruncationMode {
  /// Truncate at the trailing edge of the final visible line (`prefix…`). The default.
  tail(0),

  /// Truncate at the leading edge of the final visible line (`…suffix`).
  head(1),

  /// Truncate in the middle of the final visible line (`prefix…suffix`), preserving both leading and trailing context whenever room permits.
  middle(2),

  /// Do not insert an ellipsis; clip or stop at the line limit without ellipsizing.
  none(3);

  /// Creates a [TextTruncationMode] with its native integer [value].
  const TextTruncationMode(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [TextTruncationMode] matching [value], falling back to [TextTruncationMode.tail].
  static TextTruncationMode fromValue(int value) => switch (value) {
    0 => TextTruncationMode.tail,
    1 => TextTruncationMode.head,
    2 => TextTruncationMode.middle,
    3 => TextTruncationMode.none,
    _ => TextTruncationMode.tail,
  };
}

/// Mouse cursor shape associated with a View.
///
/// Inherit defers to the enclosing parent view's cursor (or the platform default arrow when no ancestor specifies a cursor).
enum ViewCursor {
  /// Inherit the parent view's cursor, or use the platform default. The default.
  inherit(0),

  /// Standard pointing arrow cursor.
  default_(1),

  /// Interactive pointing hand (link / clickable control).
  pointer(2),

  /// Text I-beam insertion cursor.
  text(3),

  /// Crosshair selection cursor.
  crosshair(4),

  /// Open hand (grabbable).
  grab(5),

  /// Closed hand (actively dragging).
  grabbing(6),

  /// Horizontal resize cursor (left-right, e.g. vertical split divider).
  resizeHorizontal(7),

  /// Vertical resize cursor (up-down, e.g. horizontal split divider).
  resizeVertical(8),

  /// Action not allowed / forbidden cursor.
  notAllowed(9);

  /// Creates a [ViewCursor] with its native integer [value].
  const ViewCursor(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewCursor] matching [value], falling back to [ViewCursor.inherit].
  static ViewCursor fromValue(int value) => switch (value) {
    0 => ViewCursor.inherit,
    1 => ViewCursor.default_,
    2 => ViewCursor.pointer,
    3 => ViewCursor.text,
    4 => ViewCursor.crosshair,
    5 => ViewCursor.grab,
    6 => ViewCursor.grabbing,
    7 => ViewCursor.resizeHorizontal,
    8 => ViewCursor.resizeVertical,
    9 => ViewCursor.notAllowed,
    _ => ViewCursor.inherit,
  };
}

/// Which toolkit draws a view's controls.
///
/// A view keeps the backend it was created with. Views of different backends cannot be put in one tree: View::AddSubview() ignores such a subview.
enum ViewBackend {
  /// The platform's own controls: AppKit on macOS, Win32 common controls on Windows, GTK 3/4 on Linux, ArkUI on OpenHarmony.
  native(0),

  /// WinUI 3 (Windows App SDK) XAML controls. Windows builds with NATIVEAPI_ENABLE_WINUI3 only, where it is the default, as for menus. A window's root view is then a XAML Island covering its content area, and GetNativeObject() of a control returns its XAML element as an IInspectable*.
  winUi3(1);

  /// Creates a [ViewBackend] with its native integer [value].
  const ViewBackend(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewBackend] matching [value], falling back to [ViewBackend.native].
  static ViewBackend fromValue(int value) => switch (value) {
    0 => ViewBackend.native,
    1 => ViewBackend.winUi3,
    _ => ViewBackend.native,
  };
}

/// Indicates how glyph ink bounds in TextMetrics were obtained.
enum TextInkMetricsSource {
  /// Glyph ink bounds are unavailable on this platform/backend or could not be resolved. Do not interpret `ink_bounds` as a valid ink measurement.
  unavailable(0),

  /// Measured directly from native glyph outlines or font-engine ink extents (CoreText glyph path bounds on macOS, Pango ink extents on Linux, DirectWrite glyph metrics on Windows WinUI 3 / DirectWrite, or Win32 GDI rendered glyph extents on classic Win32).
  nativeGlyphBounds(1),

  /// Measured from native text-layout overhang metrics rather than per-glyph tight bounding boxes.
  nativeOverhang(2);

  /// Creates a [TextInkMetricsSource] with its native integer [value].
  const TextInkMetricsSource(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [TextInkMetricsSource] matching [value], falling back to [TextInkMetricsSource.unavailable].
  static TextInkMetricsSource fromValue(int value) => switch (value) {
    0 => TextInkMetricsSource.unavailable,
    1 => TextInkMetricsSource.nativeGlyphBounds,
    2 => TextInkMetricsSource.nativeOverhang,
    _ => TextInkMetricsSource.unavailable,
  };
}

/// Individual rendering or host capability queried on a View or ViewBackend.
enum ViewFeature {
  /// Fixed line height on text controls (Label::SetLineHeight(), TextView::SetLineHeight()).
  fixedLineHeight(0),

  /// Single-line and multi-line text truncation / ellipsization (Label::SetLineLimit()).
  textTruncation(1),

  /// Numeric font weight resolution across 100-900 on controls and text measurement (Label::SetFontWeight(), View::MeasureFontMetrics()).
  fontWeightResolution(2),

  /// Clipping content and subviews to rounded corners (View::SetCornerRadius() combined with View::SetClipToBounds()).
  roundedCornerClipping(3),

  /// Anti-aliased vector, shape, and rounded-border rendering (CanvasView paths/strokes and rounded container borders).
  antialiasing(4),

  /// Region-cropped capture of a window or display via ScreenCapturer::Capture() with ScreenCaptureOptions::crop_enabled. Reports backend capability only; query ScreenCapturer::HasPermission() separately for capture authorization.
  partialCapture(5),

  /// Coalesced asynchronous update / frame notification delivery via View::RequestUpdate() and ViewUpdatingEvent.
  frameNotification(6);

  /// Creates a [ViewFeature] with its native integer [value].
  const ViewFeature(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewFeature] matching [value], falling back to [ViewFeature.fixedLineHeight].
  static ViewFeature fromValue(int value) => switch (value) {
    0 => ViewFeature.fixedLineHeight,
    1 => ViewFeature.textTruncation,
    2 => ViewFeature.fontWeightResolution,
    3 => ViewFeature.roundedCornerClipping,
    4 => ViewFeature.antialiasing,
    5 => ViewFeature.partialCapture,
    6 => ViewFeature.frameNotification,
    _ => ViewFeature.fixedLineHeight,
  };
}

/// Degree of support for a ViewFeature on the active rendering backend and control or host context.
enum ViewFeatureSupport {
  /// Support cannot be determined in the current host or runtime context (for example, WinUI 3 before runtime startup has been attempted on this thread, Linux before GTK/GDK display initialization, OpenHarmony before ArkTS host initialization, an unbacked/destroyed native handle, or an unrecognized ViewFeature value).
  unknown(0),

  /// Implemented directly by the active rendering backend with the expected native semantics.
  native(1),

  /// Implemented through a partial, emulated, or platform-constrained fallback (for example, WinUI 3 baseline-only line height, Win32 custom-painted multi-line ellipsis or aliased HRGN corner regions, Linux GTK 4 in-process window snapshot capture, or coalesced non-vsync update notifications).
  approximate(2),

  /// The property or drawing state is accepted and retained for getters, but has no rendering effect on this backend or control.
  storedOnly(3),

  /// Not available on this platform, build configuration, runtime backend, or control/thread state (including after WinUI 3 falls back to classic Win32).
  unavailable(4);

  /// Creates a [ViewFeatureSupport] with its native integer [value].
  const ViewFeatureSupport(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewFeatureSupport] matching [value], falling back to [ViewFeatureSupport.unknown].
  static ViewFeatureSupport fromValue(int value) => switch (value) {
    0 => ViewFeatureSupport.unknown,
    1 => ViewFeatureSupport.native,
    2 => ViewFeatureSupport.approximate,
    3 => ViewFeatureSupport.storedOnly,
    4 => ViewFeatureSupport.unavailable,
    _ => ViewFeatureSupport.unknown,
  };
}

/// Native control kind supported by View::MeasureControl().
enum ControlKind {
  /// Standard push button (Button). Default value.
  button(0),

  /// Checkable button with a text label (Checkbox).
  checkbox(1),

  /// Single-selection dropdown picker (Picker).
  picker(2);

  /// Creates a [ControlKind] with its native integer [value].
  const ControlKind(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ControlKind] matching [value], falling back to [ControlKind.button].
  static ControlKind fromValue(int value) => switch (value) {
    0 => ControlKind.button,
    1 => ControlKind.checkbox,
    2 => ControlKind.picker,
    _ => ControlKind.button,
  };
}

/// Kind of pointer interaction reported by ViewPointerEvent.
enum ViewPointerEventKind {
  /// Primary button pressed down.
  down(0),

  /// Pointer moved while hovering or dragging.
  move(1),

  /// Primary button released.
  up(2),

  /// Pointer interaction was cancelled by the system.
  cancel(3),

  /// Pointer entered the view's hit-test area.
  enter(4),

  /// Pointer left the view's hit-test area.
  leave(5),

  /// Secondary (right) button pressed down.
  secondaryDown(6);

  /// Creates a [ViewPointerEventKind] with its native integer [value].
  const ViewPointerEventKind(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewPointerEventKind] matching [value], falling back to [ViewPointerEventKind.down].
  static ViewPointerEventKind fromValue(int value) => switch (value) {
    0 => ViewPointerEventKind.down,
    1 => ViewPointerEventKind.move,
    2 => ViewPointerEventKind.up,
    3 => ViewPointerEventKind.cancel,
    4 => ViewPointerEventKind.enter,
    5 => ViewPointerEventKind.leave,
    6 => ViewPointerEventKind.secondaryDown,
    _ => ViewPointerEventKind.down,
  };
}

/// Four-valued result of querying a native view or control state.
///
/// Distinguishes a genuinely inactive (false) state from a state that does not apply to the control kind (`NotApplicable`) and from a state that the active platform or backend cannot read natively (`Unsupported`).
enum ViewStateValue {
  /// The active platform or backend cannot read this state natively, or the view is invalid.
  unsupported(0),

  /// This state does not apply to this kind of view or control.
  notApplicable(1),

  /// The state is supported, applicable, and currently inactive (false).
  inactive(2),

  /// The state is supported, applicable, and currently active (true).
  active(3);

  /// Creates a [ViewStateValue] with its native integer [value].
  const ViewStateValue(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewStateValue] matching [value], falling back to [ViewStateValue.unsupported].
  static ViewStateValue fromValue(int value) => switch (value) {
    0 => ViewStateValue.unsupported,
    1 => ViewStateValue.notApplicable,
    2 => ViewStateValue.inactive,
    3 => ViewStateValue.active,
    _ => ViewStateValue.unsupported,
  };
}

/// Return key handling outside marked text.
enum TextViewSubmitMode {
  /// Always insert a newline.
  newline(0),

  /// Plain Return submits. Shift+Return inserts a newline.
  return_(1),

  /// Command+Return on macOS, Ctrl+Return elsewhere.
  commandReturn(2);

  /// Creates a [TextViewSubmitMode] with its native integer [value].
  const TextViewSubmitMode(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [TextViewSubmitMode] matching [value], falling back to [TextViewSubmitMode.newline].
  static TextViewSubmitMode fromValue(int value) => switch (value) {
    0 => TextViewSubmitMode.newline,
    1 => TextViewSubmitMode.return_,
    2 => TextViewSubmitMode.commandReturn,
    _ => TextViewSubmitMode.newline,
  };
}

/// Rendering pipeline stage guaranteed or reached for a view update.
///
/// Values are ordered from least to most complete so callers can compare reached stages against requested stages.
enum ViewFrameStage {
  /// No rendering stage could be confirmed (unsupported, unavailable, or aborted).
  none(0),

  /// View layout and native geometry/property updates were committed on the UI thread.
  layoutCommitted(1),

  /// The native toolkit completed its draw/paint pass for the updated view tree.
  painted(2),

  /// The platform compositor confirmed presentation of the updated frame.
  presented(3),

  /// The presented frame is committed to the compositor surface and ready to capture.
  capturable(4);

  /// Creates a [ViewFrameStage] with its native integer [value].
  const ViewFrameStage(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewFrameStage] matching [value], falling back to [ViewFrameStage.none].
  static ViewFrameStage fromValue(int value) => switch (value) {
    0 => ViewFrameStage.none,
    1 => ViewFrameStage.layoutCommitted,
    2 => ViewFrameStage.painted,
    3 => ViewFrameStage.presented,
    4 => ViewFrameStage.capturable,
    _ => ViewFrameStage.none,
  };
}

/// Terminal outcome reported by ViewFrameNotificationEvent.
enum ViewFrameNotificationStatus {
  /// Neutral default; never emitted for a real frame notification.
  none(0),

  /// The update reached at least the requested stage as the latest committed frame.
  completed(1),

  /// A newer update was committed in the same rendered frame before this update was presented. GetPresentedUpdateId() identifies the newer update whose pixels are on screen; callers should not attribute that frame to this superseded update ID.
  coalesced(2),

  /// The owning window was hidden before the requested stage completed.
  windowHidden(3),

  /// The owning window was minimized before the requested stage completed.
  windowMinimized(4),

  /// The owning window was closed or destroyed before completion.
  windowClosed(5),

  /// The view is not attached to a live window or was removed before completion.
  viewDetached(6),

  /// The platform or backend does not support confirming the requested stage.
  unsupported(7),

  /// The backend normally supports the requested stage, but the native presentation or display-sync signal is currently unavailable (for example, DWM composition disabled, asleep/inactive display, or missing frame clock).
  unavailable(8);

  /// Creates a [ViewFrameNotificationStatus] with its native integer [value].
  const ViewFrameNotificationStatus(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewFrameNotificationStatus] matching [value], falling back to [ViewFrameNotificationStatus.none].
  static ViewFrameNotificationStatus fromValue(int value) => switch (value) {
    0 => ViewFrameNotificationStatus.none,
    1 => ViewFrameNotificationStatus.completed,
    2 => ViewFrameNotificationStatus.coalesced,
    3 => ViewFrameNotificationStatus.windowHidden,
    4 => ViewFrameNotificationStatus.windowMinimized,
    5 => ViewFrameNotificationStatus.windowClosed,
    6 => ViewFrameNotificationStatus.viewDetached,
    7 => ViewFrameNotificationStatus.unsupported,
    8 => ViewFrameNotificationStatus.unavailable,
    _ => ViewFrameNotificationStatus.none,
  };
}

/// Orientation of a visual Separator line.
enum SeparatorOrientation {
  /// Horizontal divider line (default).
  horizontal(0),

  /// Vertical divider line.
  vertical(1);

  /// Creates a [SeparatorOrientation] with its native integer [value].
  const SeparatorOrientation(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [SeparatorOrientation] matching [value], falling back to [SeparatorOrientation.horizontal].
  static SeparatorOrientation fromValue(int value) => switch (value) {
    0 => SeparatorOrientation.horizontal,
    1 => SeparatorOrientation.vertical,
    _ => SeparatorOrientation.horizontal,
  };
}

/// Cap style applied to open endpoints of a stroked path and dash segments.
enum StrokeLineCap {
  /// Ends each stroke flush at the path endpoint without extension. The default.
  butt(0),

  /// Extends each stroke endpoint with a semicircle of radius `width / 2`.
  round(1),

  /// Extends each stroke endpoint with a half-square of length `width / 2`.
  square(2);

  /// Creates a [StrokeLineCap] with its native integer [value].
  const StrokeLineCap(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [StrokeLineCap] matching [value], falling back to [StrokeLineCap.butt].
  static StrokeLineCap fromValue(int value) => switch (value) {
    0 => StrokeLineCap.butt,
    1 => StrokeLineCap.round,
    2 => StrokeLineCap.square,
    _ => StrokeLineCap.butt,
  };
}

/// Join style applied where two consecutive stroked path segments meet.
enum StrokeLineJoin {
  /// Extends the outer edges until they meet at a sharp point, falling back to a bevel (or miter-limit clamp on WinUI 3) when the miter ratio exceeds `miter_limit`. The default.
  miter(0),

  /// Joins segments with a circular arc of radius `width / 2`.
  round(1),

  /// Joins segments with a flat beveled corner.
  bevel(2);

  /// Creates a [StrokeLineJoin] with its native integer [value].
  const StrokeLineJoin(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [StrokeLineJoin] matching [value], falling back to [StrokeLineJoin.miter].
  static StrokeLineJoin fromValue(int value) => switch (value) {
    0 => StrokeLineJoin.miter,
    1 => StrokeLineJoin.round,
    2 => StrokeLineJoin.bevel,
    _ => StrokeLineJoin.miter,
  };
}

/// Unique identifier for a taskbar thumbnail toolbar button.
typedef TaskbarThumbnailButtonId = int;

/// Progress indicator state shown on a window's taskbar button.
///
/// **See also:** WindowTaskbar::SetProgressState() for platform availability.
enum TaskbarProgressState {
  /// No progress indicator is shown.
  none(0),

  /// Busy / marquee progress indicator without a determinate value.
  indeterminate(1),

  /// Normal progress indicator (green on Windows).
  normal(2),

  /// Paused progress indicator (yellow on Windows).
  paused(3),

  /// Error progress indicator (red on Windows).
  error(4);

  /// Creates a [TaskbarProgressState] with its native integer [value].
  const TaskbarProgressState(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [TaskbarProgressState] matching [value], falling back to [TaskbarProgressState.none].
  static TaskbarProgressState fromValue(int value) => switch (value) {
    0 => TaskbarProgressState.none,
    1 => TaskbarProgressState.indeterminate,
    2 => TaskbarProgressState.normal,
    3 => TaskbarProgressState.paused,
    4 => TaskbarProgressState.error,
    _ => TaskbarProgressState.none,
  };
}

/// Visual target to flash when requesting user attention.
///
/// **See also:** WindowTaskbar::StartFlashing() for platform availability.
enum TaskbarFlashTarget {
  /// Flash both the window caption (title bar) and the taskbar button.
  all(0),

  /// Flash only the window caption (title bar).
  caption(1),

  /// Flash only the taskbar button.
  taskbar(2);

  /// Creates a [TaskbarFlashTarget] with its native integer [value].
  const TaskbarFlashTarget(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [TaskbarFlashTarget] matching [value], falling back to [TaskbarFlashTarget.all].
  static TaskbarFlashTarget fromValue(int value) => switch (value) {
    0 => TaskbarFlashTarget.all,
    1 => TaskbarFlashTarget.caption,
    2 => TaskbarFlashTarget.taskbar,
    _ => TaskbarFlashTarget.all,
  };
}

/// Unique identifier for a window instance.
///
/// This type is used to uniquely identify window instances across the system. Each window gets assigned a unique ID when created.
typedef WindowId = int;

/// Opaque token identifying a saved control-focus snapshot within a window.
///
/// Returned by Window::SaveFocus() and consumed by Window::RestoreFocus() or Window::DiscardSavedFocus(). Zero (IdAllocator::kInvalidId) indicates that no focusable control was saved.
typedef WindowFocusId = int;

/// Native window-server number; distinct from nativeapi's WindowId.
typedef WindowNumber = int;

/// Light or dark appearance for the application or an individual window.
///
/// Passed to Application::SetBrightness() and Window::SetBrightness() to override the appearance the operating system would otherwise apply, and returned by Application::GetSystemBrightness() and Window::GetBrightness().
enum Brightness {
  /// Follow the inherited or operating system appearance setting, or unknown.
  system(0),

  /// Always use the light appearance.
  light(1),

  /// Always use the dark appearance.
  dark(2);

  /// Creates a [Brightness] with its native integer [value].
  const Brightness(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [Brightness] matching [value], falling back to [Brightness.system].
  static Brightness fromValue(int value) => switch (value) {
    0 => Brightness.system,
    1 => Brightness.light,
    2 => Brightness.dark,
    _ => Brightness.system,
  };
}

/// Title bar style options for windows.
///
/// Defines how a window's title bar should be displayed. This affects the appearance and visibility of the standard window title bar including the title text and window control buttons (minimize, maximize, close).
///
/// **Note:** Platform behavior may vary:
/// - Windows: Hidden style removes the title bar; the desktop compositor's frame (border, shadow, rounded corners) stays. Without a shadow, or with a custom shadow or a shape, the window has no frame at all and its edges resize from inside the content
/// - macOS: Hidden style creates a borderless window with transparent title bar
/// - Linux: Hidden style removes window decorations entirely
enum TitleBarStyle {
  /// Standard title bar with default platform appearance. Shows title text and standard window control buttons.
  normal(0),

  /// No title bar and no window control buttons: the window is bare on every platform, for an application that draws its own chrome.
  ///
  /// The content owns the area where the title bar was: dragging there does not move the window. Move it from custom chrome with Window::StartDragging() (or a WindowDragSession). Handle a double-click in that custom chrome with Window::PerformTitleBarDoubleClick(). On macOS, empty backgrounds in the original title-bar band automatically perform that action; controls, custom mouse handlers and host window dispatchers keep it.
  /// - macOS: the content extends under a title bar that is transparent and empty; the window buttons are hidden. The system is kept from moving the window, even while IsMovable() is true. To keep the buttons over the content, use Normal with SetContentUnderTitleBar() instead, or turn them back on with SetWindowControlButtonsVisible() after setting this style.
  /// - Windows: the content reaches the top edge of the window; the resize border stays on the other sides. A band as thick as that border along the top of the content still resizes the window, also over child windows of the same thread (such as a Flutter view), so content there does not receive the mouse.
  /// - Linux: the window's header bar is hidden, which takes its buttons with it.
  ///
  /// Switching between styles keeps the window's frame (position and outer size); the content area grows or shrinks by the title bar instead, and the window control buttons go back to what the style implies - set SetWindowControlButtonsVisible() afterwards to override that.
  hidden(1),

  /// Compact transparent title bar with integrated toolbar styling.
  ///
  /// - macOS: configures a transparent, title-hidden full-size content window with `NSWindowToolbarStyleUnifiedCompact`, `NSTitlebarSeparatorStyleNone`, a borderless `NSToolbar` (`showsBaselineSeparator = NO`), visible window control buttons by default, and full-screen presentation options including `NSApplicationPresentationAutoHideToolbar`.
  /// - Windows / Linux / OpenHarmony / WASI: behaves like Hidden (content reaches the top edge for custom chrome) while preserving Compact from GetTitleBarStyle().
  compact(2);

  /// Creates a [TitleBarStyle] with its native integer [value].
  const TitleBarStyle(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [TitleBarStyle] matching [value], falling back to [TitleBarStyle.normal].
  static TitleBarStyle fromValue(int value) => switch (value) {
    0 => TitleBarStyle.normal,
    1 => TitleBarStyle.hidden,
    2 => TitleBarStyle.compact,
    _ => TitleBarStyle.normal,
  };
}

/// Screen edge reserved by a window docked as a desktop toolbar.
///
/// **See also:** Window::Dock() for platform availability.
enum WindowDockSide {
  /// No desktop space is reserved.
  none(0),

  /// Reserve space at the left edge of the window's monitor.
  left(1),

  /// Reserve space at the right edge of the window's monitor.
  right(2);

  /// Creates a [WindowDockSide] with its native integer [value].
  const WindowDockSide(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [WindowDockSide] matching [value], falling back to [WindowDockSide.none].
  static WindowDockSide fromValue(int value) => switch (value) {
    0 => WindowDockSide.none,
    1 => WindowDockSide.left,
    2 => WindowDockSide.right,
    _ => WindowDockSide.none,
  };
}

/// Preferred rounding of the corners drawn by the window compositor.
///
/// **See also:** Window::SetCornerPreference() for platform availability.
enum WindowCornerPreference {
  /// Let the system choose its normal corner style.
  default_(0),

  /// Ask the system to leave the corners square.
  doNotRound(1),

  /// Ask the system to round the corners.
  round(2),

  /// Ask the system to use a smaller corner radius.
  roundSmall(3);

  /// Creates a [WindowCornerPreference] with its native integer [value].
  const WindowCornerPreference(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [WindowCornerPreference] matching [value], falling back to [WindowCornerPreference.default_].
  static WindowCornerPreference fromValue(int value) => switch (value) {
    0 => WindowCornerPreference.default_,
    1 => WindowCornerPreference.doNotRound,
    2 => WindowCornerPreference.round,
    3 => WindowCornerPreference.roundSmall,
    _ => WindowCornerPreference.default_,
  };
}

/// Stacking level of a top-level window relative to system chrome.
///
/// **See also:** Window::SetLevel() for platform availability.
enum WindowLevel {
  /// Normal application window stacking order.
  normal(0),

  /// Above normal windows; equivalent to SetAlwaysOnTop(true).
  floating(1),

  /// Above the menu bar / taskbar, e.g. status overlays.
  status(2),

  /// Above everything normally visible, including the Dock.
  screenSaver(3);

  /// Creates a [WindowLevel] with its native integer [value].
  const WindowLevel(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [WindowLevel] matching [value], falling back to [WindowLevel.normal].
  static WindowLevel fromValue(int value) => switch (value) {
    0 => WindowLevel.normal,
    1 => WindowLevel.floating,
    2 => WindowLevel.status,
    3 => WindowLevel.screenSaver,
    _ => WindowLevel.normal,
  };
}

/// A window property reported by WindowPropertyChangedEvent.
///
/// Each value names a getter on Window; read it there for the new value.
enum WindowProperty {
  /// Window::GetTitle()
  title(0),

  /// Window::IsResizable()
  resizable(1),

  /// Window::IsMovable()
  movable(2),

  /// Window::IsMinimizable()
  minimizable(3),

  /// Window::IsMaximizable()
  maximizable(4),

  /// Window::IsFullScreenable()
  fullScreenable(5),

  /// Window::IsClosable()
  closable(6),

  /// Window::IsWindowControlButtonsVisible()
  windowControlButtonsVisible(7),

  /// Window::IsAlwaysOnTop()
  alwaysOnTop(8),

  /// Window::IsAlwaysOnBottom()
  alwaysOnBottom(9),

  /// Window::GetTitleBarStyle()
  titleBarStyle(10),

  /// Window::IsFrameless()
  frameless(11);

  /// Creates a [WindowProperty] with its native integer [value].
  const WindowProperty(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [WindowProperty] matching [value], falling back to [WindowProperty.title].
  static WindowProperty fromValue(int value) => switch (value) {
    0 => WindowProperty.title,
    1 => WindowProperty.resizable,
    2 => WindowProperty.movable,
    3 => WindowProperty.minimizable,
    4 => WindowProperty.maximizable,
    5 => WindowProperty.fullScreenable,
    6 => WindowProperty.closable,
    7 => WindowProperty.windowControlButtonsVisible,
    8 => WindowProperty.alwaysOnTop,
    9 => WindowProperty.alwaysOnBottom,
    10 => WindowProperty.titleBarStyle,
    11 => WindowProperty.frameless,
    _ => WindowProperty.title,
  };
}

/// Whether any part of a window can be seen.
///
/// **See also:** Window::GetOcclusionState() for platform availability.
enum WindowOcclusionState {
  /// The platform cannot tell.
  unknown(0),

  /// Some part of the window is on screen and not covered.
  visible(1),

  /// Nothing of the window can be seen: hidden, minimized, on another workspace, off screen or covered by other windows.
  occluded(2);

  /// Creates a [WindowOcclusionState] with its native integer [value].
  const WindowOcclusionState(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [WindowOcclusionState] matching [value], falling back to [WindowOcclusionState.unknown].
  static WindowOcclusionState fromValue(int value) => switch (value) {
    0 => WindowOcclusionState.unknown,
    1 => WindowOcclusionState.visible,
    2 => WindowOcclusionState.occluded,
    _ => WindowOcclusionState.unknown,
  };
}

/// Translucent materials that can replace a window's background.
///
/// A visual effect blurs or samples whatever is behind the window and draws the result where the background color would be. The window's content has to leave that area unpainted for the material to show.
///
/// The values are named after the platform that defines the material. Each of them is accepted on every platform that has visual effects at all; where the exact material does not exist, the closest one is used, as listed per value. Linux, Android, iOS and OpenHarmony have no visual effects.
///
/// **See also:** Window::SetVisualEffect() for platform availability.
enum VisualEffect {
  /// No visual effect: the window shows its background color.
  none(0),

  /// A plain blur of what is behind the window, the most see-through material.
  /// - Windows: the acrylic system backdrop on Windows 11 22H2 and later, the nearest material that covers the whole window there; the plain blur behind on Windows 10, which stops at the title bar
  /// - macOS: NSVisualEffectMaterialSidebar
  blur(1),

  /// A heavier, tinted blur.
  /// - Windows: Acrylic - the system backdrop on Windows 11 22H2 and later, the acrylic blur-behind on Windows 10 1803 and later
  /// - macOS: NSVisualEffectMaterialUnderWindowBackground
  acrylic(2),

  /// A nearly opaque material tinted by the desktop wallpaper.
  /// - Windows: Mica (Windows 11 22H2 and later)
  /// - macOS: NSVisualEffectMaterialWindowBackground
  mica(3),

  /// Mica with a stronger tint, meant for windows with tabs in the title bar.
  /// - Windows: Mica Alt (Windows 11 22H2 and later)
  /// - macOS: NSVisualEffectMaterialTitlebar
  micaAlt(4),

  /// The dark material of heads-up panels.
  /// - Windows: same as Acrylic
  /// - macOS: NSVisualEffectMaterialHUDWindow
  hud(5),

  /// The material of popovers.
  /// - Windows: same as Acrylic
  /// - macOS: NSVisualEffectMaterialPopover
  popover(6),

  /// The material of menus, which suits a window shown from a tray icon.
  /// - Windows: same as Acrylic
  /// - macOS: NSVisualEffectMaterialMenu
  menu(7);

  /// Creates a [VisualEffect] with its native integer [value].
  const VisualEffect(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [VisualEffect] matching [value], falling back to [VisualEffect.none].
  static VisualEffect fromValue(int value) => switch (value) {
    0 => VisualEffect.none,
    1 => VisualEffect.blur,
    2 => VisualEffect.acrylic,
    3 => VisualEffect.mica,
    4 => VisualEffect.micaAlt,
    5 => VisualEffect.hud,
    6 => VisualEffect.popover,
    7 => VisualEffect.menu,
    _ => VisualEffect.none,
  };
}

/// Window edges and corners that a user-driven resize can start from.
///
/// Passed to Window::StartResizing() to select which edge or corner follows the mouse. Edges are named from the user's point of view, so Top is the edge nearest the title bar on every platform.
enum ResizeEdge {
  /// The top edge; dragging changes the height while the bottom edge stays.
  top(0),

  /// The left edge; dragging changes the width while the right edge stays.
  left(1),

  /// The right edge; dragging changes the width while the left edge stays.
  right(2),

  /// The bottom edge; dragging changes the height while the top edge stays.
  bottom(3),

  /// The top-left corner; both width and height change.
  topLeft(4),

  /// The top-right corner; both width and height change.
  topRight(5),

  /// The bottom-left corner; both width and height change.
  bottomLeft(6),

  /// The bottom-right corner; both width and height change.
  bottomRight(7);

  /// Creates a [ResizeEdge] with its native integer [value].
  const ResizeEdge(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ResizeEdge] matching [value], falling back to [ResizeEdge.top].
  static ResizeEdge fromValue(int value) => switch (value) {
    0 => ResizeEdge.top,
    1 => ResizeEdge.left,
    2 => ResizeEdge.right,
    3 => ResizeEdge.bottom,
    4 => ResizeEdge.topLeft,
    5 => ResizeEdge.topRight,
    6 => ResizeEdge.bottomLeft,
    7 => ResizeEdge.bottomRight,
    _ => ResizeEdge.top,
  };
}

/// Preferred orientation policy for a top-level window or scene.
///
/// Distinct from the read-only DisplayOrientation reported by Display.
///
/// **See also:** Window::SetPreferredOrientation() for platform availability.
enum WindowOrientation {
  /// Follow the system or application default orientation policy.
  unspecified(0),

  /// Lock to upright portrait orientation.
  portrait(1),

  /// Lock to primary landscape orientation.
  landscape(2),

  /// Lock to upside-down portrait orientation.
  portraitInverted(3),

  /// Lock to secondary (180-degree rotated) landscape orientation.
  landscapeInverted(4),

  /// Allow any orientation driven by the device sensor.
  sensor(5),

  /// Allow either landscape orientation driven by the device sensor.
  sensorLandscape(6),

  /// Lock to the user's current orientation.
  userLocked(7);

  /// Creates a [WindowOrientation] with its native integer [value].
  const WindowOrientation(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [WindowOrientation] matching [value], falling back to [WindowOrientation.unspecified].
  static WindowOrientation fromValue(int value) => switch (value) {
    0 => WindowOrientation.unspecified,
    1 => WindowOrientation.portrait,
    2 => WindowOrientation.landscape,
    3 => WindowOrientation.portraitInverted,
    4 => WindowOrientation.landscapeInverted,
    5 => WindowOrientation.sensor,
    6 => WindowOrientation.sensorLandscape,
    7 => WindowOrientation.userLocked,
    _ => WindowOrientation.unspecified,
  };
}

/// Outcome status of a WebAuthSession authentication attempt.
enum WebAuthStatus {
  /// Authentication succeeded and callback_url contains the redirect URL.
  completed(0),

  /// The user dismissed the browser session or Cancel() / destruction aborted it.
  userCanceled(1),

  /// The auth URL, callback scheme, or HTTPS callback target is invalid.
  invalidUrl(2),

  /// No eligible presentation window or UI context was available to display the session.
  presentationContextMissing(3),

  /// Another WebAuthSession is already active in this process.
  sessionAlreadyActive(4),

  /// No supported system browser or authentication backend is available on this platform.
  browserUnavailable(5),

  /// The authentication session failed due to an unexpected platform or runtime error.
  failed(6);

  /// Creates a [WebAuthStatus] with its native integer [value].
  const WebAuthStatus(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [WebAuthStatus] matching [value], falling back to [WebAuthStatus.completed].
  static WebAuthStatus fromValue(int value) => switch (value) {
    0 => WebAuthStatus.completed,
    1 => WebAuthStatus.userCanceled,
    2 => WebAuthStatus.invalidUrl,
    3 => WebAuthStatus.presentationContextMissing,
    4 => WebAuthStatus.sessionAlreadyActive,
    5 => WebAuthStatus.browserUnavailable,
    6 => WebAuthStatus.failed,
    _ => WebAuthStatus.completed,
  };
}

/// What happens to dragged data when it is dropped.
///
/// A DragSource offers one operation and a DropTarget accepts one; a drop only happens when the two agree. Some SDKs cannot constrain the source offer; check DragSource::IsOperationSelectionSupported() for that capability.
enum DragOperation {
  /// Nothing: the drag was cancelled, or the target refused it.
  none(0),

  /// The target copies the data; the source keeps it.
  copy(1),

  /// The target takes the data; the source is expected to delete its copy.
  move(2),

  /// The target creates a link (alias, shortcut) to the data.
  link(3);

  /// Creates a [DragOperation] with its native integer [value].
  const DragOperation(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [DragOperation] matching [value], falling back to [DragOperation.none].
  static DragOperation fromValue(int value) => switch (value) {
    0 => DragOperation.none,
    1 => DragOperation.copy,
    2 => DragOperation.move,
    3 => DragOperation.link,
    _ => DragOperation.none,
  };
}

/// Type of positioning strategy.
enum PositioningStrategyType {
  /// Position at fixed screen coordinates.
  absolute(0),

  /// Position at current mouse cursor location.
  cursorPosition(1),

  /// Position relative to a rectangle.
  relative(2);

  /// Creates a [PositioningStrategyType] with its native integer [value].
  const PositioningStrategyType(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [PositioningStrategyType] matching [value], falling back to [PositioningStrategyType.absolute].
  static PositioningStrategyType fromValue(int value) => switch (value) {
    0 => PositioningStrategyType.absolute,
    1 => PositioningStrategyType.cursorPosition,
    2 => PositioningStrategyType.relative,
    _ => PositioningStrategyType.absolute,
  };
}

typedef MenuId = int;

typedef MenuItemId = int;

/// Standard actions and system submenus. Labels and shortcuts remain customizable.
enum MenuItemRole {
  /// Custom action.
  none(0),

  /// Show the application About panel.
  about(1),

  /// Register the attached Services submenu.
  services(2),

  /// Hide this application.
  hide(3),

  /// Hide other applications.
  hideOthers(4),

  /// Unhide other applications.
  showAll(5),

  /// Request termination.
  quit(6),

  /// Undo the last edit.
  undo(7),

  /// Redo the last undone edit.
  redo(8),

  /// Cut the selection.
  cut(9),

  /// Copy the selection.
  copy(10),

  /// Paste the clipboard.
  paste(11),

  /// Paste using the destination style.
  pasteAndMatchStyle(12),

  /// Delete the selection.
  delete(13),

  /// Select all content.
  selectAll(14),

  /// Show the text finder.
  find(15),

  /// Find the next occurrence.
  findNext(16),

  /// Find the previous occurrence.
  findPrevious(17),

  /// Use the selection as the search string.
  useSelectionForFind(18),

  /// Show spelling and grammar.
  spelling(19),

  /// Check spelling.
  checkSpelling(20),

  /// Toggle continuous spell checking.
  checkSpellingWhileTyping(21),

  /// Close the current window.
  closeWindow(22),

  /// Minimize the current window.
  minimize(23),

  /// Zoom the current window.
  zoom(24),

  /// Toggle full screen.
  toggleFullScreen(25),

  /// Bring application windows to the front.
  bringAllToFront(26),

  /// Register the attached Window submenu.
  windows(27),

  /// Register the attached Help submenu.
  help(28),

  /// Show the text finder replace interface.
  findAndReplace(29),

  /// Scroll to and center the current selection.
  jumpToSelection(30),

  /// Toggle grammar checking alongside spelling.
  checkGrammarWithSpelling(31),

  /// Toggle automatic spelling correction.
  correctSpellingAutomatically(32),

  /// Show the text substitutions panel.
  showSubstitutions(33),

  /// Toggle smart copy and paste.
  smartCopyPaste(34),

  /// Toggle automatic quote substitution.
  smartQuotes(35),

  /// Toggle automatic dash substitution.
  smartDashes(36),

  /// Toggle automatic link detection.
  smartLinks(37),

  /// Toggle automatic data detection.
  dataDetectors(38),

  /// Toggle automatic text replacement.
  textReplacement(39),

  /// Transform the selection to uppercase.
  uppercase(40),

  /// Transform the selection to lowercase.
  lowercase(41),

  /// Capitalize words in the selection.
  capitalize(42),

  /// Start speaking the selection or content.
  startSpeaking(43),

  /// Stop speaking.
  stopSpeaking(44);

  /// Creates a [MenuItemRole] with its native integer [value].
  const MenuItemRole(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [MenuItemRole] matching [value], falling back to [MenuItemRole.none].
  static MenuItemRole fromValue(int value) => switch (value) {
    0 => MenuItemRole.none,
    1 => MenuItemRole.about,
    2 => MenuItemRole.services,
    3 => MenuItemRole.hide,
    4 => MenuItemRole.hideOthers,
    5 => MenuItemRole.showAll,
    6 => MenuItemRole.quit,
    7 => MenuItemRole.undo,
    8 => MenuItemRole.redo,
    9 => MenuItemRole.cut,
    10 => MenuItemRole.copy,
    11 => MenuItemRole.paste,
    12 => MenuItemRole.pasteAndMatchStyle,
    13 => MenuItemRole.delete,
    14 => MenuItemRole.selectAll,
    15 => MenuItemRole.find,
    16 => MenuItemRole.findNext,
    17 => MenuItemRole.findPrevious,
    18 => MenuItemRole.useSelectionForFind,
    19 => MenuItemRole.spelling,
    20 => MenuItemRole.checkSpelling,
    21 => MenuItemRole.checkSpellingWhileTyping,
    22 => MenuItemRole.closeWindow,
    23 => MenuItemRole.minimize,
    24 => MenuItemRole.zoom,
    25 => MenuItemRole.toggleFullScreen,
    26 => MenuItemRole.bringAllToFront,
    27 => MenuItemRole.windows,
    28 => MenuItemRole.help,
    29 => MenuItemRole.findAndReplace,
    30 => MenuItemRole.jumpToSelection,
    31 => MenuItemRole.checkGrammarWithSpelling,
    32 => MenuItemRole.correctSpellingAutomatically,
    33 => MenuItemRole.showSubstitutions,
    34 => MenuItemRole.smartCopyPaste,
    35 => MenuItemRole.smartQuotes,
    36 => MenuItemRole.smartDashes,
    37 => MenuItemRole.smartLinks,
    38 => MenuItemRole.dataDetectors,
    39 => MenuItemRole.textReplacement,
    40 => MenuItemRole.uppercase,
    41 => MenuItemRole.lowercase,
    42 => MenuItemRole.capitalize,
    43 => MenuItemRole.startSpeaking,
    44 => MenuItemRole.stopSpeaking,
    _ => MenuItemRole.none,
  };
}

/// Presentation backend. WinUI3 is the Windows default when enabled at build time.
enum MenuBackend {
  native(0),
  winUi3(1);

  /// Creates a [MenuBackend] with its native integer [value].
  const MenuBackend(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [MenuBackend] matching [value], falling back to [MenuBackend.native].
  static MenuBackend fromValue(int value) => switch (value) {
    0 => MenuBackend.native,
    1 => MenuBackend.winUi3,
    _ => MenuBackend.native,
  };
}

/// Enumeration of different menu item types.
///
/// Defines the various types of menu items that can be created, each with different behavior and appearance characteristics.
enum MenuItemType {
  /// Normal clickable menu item with text and optional icon.
  normal(0),

  /// Checkable menu item that can be toggled on/off.
  checkbox(1),

  /// Radio button menu item, part of a mutually exclusive group.
  radio(2),

  /// Separator line between menu items.
  separator(3),

  /// Submenu item that expands to show child items.
  submenu(4);

  /// Creates a [MenuItemType] with its native integer [value].
  const MenuItemType(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [MenuItemType] matching [value], falling back to [MenuItemType.normal].
  static MenuItemType fromValue(int value) => switch (value) {
    0 => MenuItemType.normal,
    1 => MenuItemType.checkbox,
    2 => MenuItemType.radio,
    3 => MenuItemType.separator,
    4 => MenuItemType.submenu,
    _ => MenuItemType.normal,
  };
}

/// State of a menu item (for checkboxes and radio buttons).
///
/// Defines the possible states for checkable menu items. Mixed state is typically used for checkboxes to indicate a partially selected or indeterminate state.
enum MenuItemState {
  /// Item is not checked/selected.
  unchecked(0),

  /// Item is checked/selected.
  checked(1),

  /// Item is in mixed/indeterminate state (checkboxes only). Typically shown as a dash (-) or special symbol.
  mixed(2);

  /// Creates a [MenuItemState] with its native integer [value].
  const MenuItemState(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [MenuItemState] matching [value], falling back to [MenuItemState.unchecked].
  static MenuItemState fromValue(int value) => switch (value) {
    0 => MenuItemState.unchecked,
    1 => MenuItemState.checked,
    2 => MenuItemState.mixed,
    _ => MenuItemState.unchecked,
  };
}

typedef TrayIconId = int;

/// Defines how the context menu is triggered for a tray icon.
///
/// This enum specifies which mouse interactions should display the tray icon's context menu. The values align with tray icon event types for consistency.
enum ContextMenuTrigger {
  /// Context menu is not automatically triggered by mouse events.
  ///
  /// The application must call OpenContextMenu() explicitly to display the menu. Use this when you want full control over when the menu appears. On Linux this requires X11 and a host that reports right clicks (KDE); GNOME's AppIndicator extension never does. Native Wayland apps, and any app that wants its menu on GNOME, must use Clicked or RightClicked.
  none(0),

  /// Context menu is triggered on TrayIconClickedEvent.
  ///
  /// Automatically opens the context menu when the tray icon is left-clicked. This is common on some Linux desktop environments.
  clicked(1),

  /// Context menu is triggered on TrayIconRightClickedEvent.
  ///
  /// Automatically opens the context menu when the tray icon is right-clicked. This follows the convention on Windows and most desktop environments.
  rightClicked(2),

  /// Context menu is triggered on TrayIconDoubleClickedEvent.
  ///
  /// Automatically opens the context menu when the tray icon is double-clicked. Less common but useful for applications that use single-click for another action. On Linux this requires X11 and a host that delivers activation events.
  doubleClicked(3);

  /// Creates a [ContextMenuTrigger] with its native integer [value].
  const ContextMenuTrigger(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ContextMenuTrigger] matching [value], falling back to [ContextMenuTrigger.none].
  static ContextMenuTrigger fromValue(int value) => switch (value) {
    0 => ContextMenuTrigger.none,
    1 => ContextMenuTrigger.clicked,
    2 => ContextMenuTrigger.rightClicked,
    3 => ContextMenuTrigger.doubleClicked,
    _ => ContextMenuTrigger.none,
  };
}

/// Where a tray icon's image sits relative to its title.
///
/// Only meaningful where a tray icon can show an image and a title side by side, which today is the macOS menu bar.
enum TrayIconPosition {
  /// The image is drawn before (to the left of) the title. The default.
  left(0),

  /// The image is drawn after (to the right of) the title.
  right(1);

  /// Creates a [TrayIconPosition] with its native integer [value].
  const TrayIconPosition(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [TrayIconPosition] matching [value], falling back to [TrayIconPosition.left].
  static TrayIconPosition fromValue(int value) => switch (value) {
    0 => TrayIconPosition.left,
    1 => TrayIconPosition.right,
    _ => TrayIconPosition.left,
  };
}

typedef ShortcutId = int;

/// Defines the scope of a keyboard shortcut.
///
/// This enum specifies whether a shortcut is active globally (system-wide) or only when the application has focus (application-local).
enum ShortcutScope {
  /// Global shortcut that works system-wide.
  ///
  /// The shortcut will be triggered regardless of which application has focus. This requires appropriate system permissions on some platforms.
  global(0),

  /// Application-local shortcut.
  ///
  /// The shortcut will only be triggered when the application has focus. This is less intrusive and doesn't require special permissions.
  application(1);

  /// Creates a [ShortcutScope] with its native integer [value].
  const ShortcutScope(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ShortcutScope] matching [value], falling back to [ShortcutScope.global].
  static ShortcutScope fromValue(int value) => switch (value) {
    0 => ShortcutScope.global,
    1 => ShortcutScope.application,
    _ => ShortcutScope.global,
  };
}

/// Severity threshold for NativeAPI's internal diagnostic log.
///
/// Logging is disabled (`LogLevel::Off`) by default unless configured via Application::SetLogLevel() or the `NATIVEAPI_LOG` / `NATIVEAPI_LOG_FILE` environment variables.
enum LogLevel {
  /// Diagnostic logging disabled (default).
  off(0),

  /// Operation failures that produce a degraded result or caught exceptions.
  error(1),

  /// Recoverable runtime failures where the object remains usable.
  warning(2),

  /// Coarse lifecycle milestones.
  info(3),

  /// Diagnostic state changes and runtime capability fallbacks.
  debug(4),

  /// Verbose trace output.
  trace(5);

  /// Creates a [LogLevel] with its native integer [value].
  const LogLevel(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [LogLevel] matching [value], falling back to [LogLevel.off].
  static LogLevel fromValue(int value) => switch (value) {
    0 => LogLevel.off,
    1 => LogLevel.error,
    2 => LogLevel.warning,
    3 => LogLevel.info,
    4 => LogLevel.debug,
    5 => LogLevel.trace,
    _ => LogLevel.off,
  };
}

/// Reason the operating system is ending the user session or shutting down.
enum SystemShutdownReason {
  /// Unknown or unspecified reason.
  unknown(0),

  /// System shutdown or restart.
  shutdown(1),

  /// Current user is logging off.
  logoff(2);

  /// Creates a [SystemShutdownReason] with its native integer [value].
  const SystemShutdownReason(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [SystemShutdownReason] matching [value], falling back to [SystemShutdownReason.unknown].
  static SystemShutdownReason fromValue(int value) => switch (value) {
    0 => SystemShutdownReason.unknown,
    1 => SystemShutdownReason.shutdown,
    2 => SystemShutdownReason.logoff,
    _ => SystemShutdownReason.unknown,
  };
}

/// Reason a user session changed state, such as switching accounts or locking/unlocking.
enum SystemSessionChangeReason {
  /// Unknown or unrecognized session change.
  unknown(0),

  /// Session connected to the console terminal (e.g. switched back to this user account).
  consoleConnect(1),

  /// Session disconnected from the console terminal (e.g. switched away to another user).
  consoleDisconnect(2),

  /// Session connected to a remote terminal (e.g. RDP).
  remoteConnect(3),

  /// Session disconnected from a remote terminal.
  remoteDisconnect(4),

  /// A user logged on to the session.
  sessionLogon(5),

  /// A user logged off the session.
  sessionLogoff(6),

  /// The session was locked.
  sessionLock(7),

  /// The session was unlocked.
  sessionUnlock(8),

  /// The session changed its remote-controlled status.
  remoteControl(9);

  /// Creates a [SystemSessionChangeReason] with its native integer [value].
  const SystemSessionChangeReason(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [SystemSessionChangeReason] matching [value], falling back to [SystemSessionChangeReason.unknown].
  static SystemSessionChangeReason fromValue(int value) => switch (value) {
    0 => SystemSessionChangeReason.unknown,
    1 => SystemSessionChangeReason.consoleConnect,
    2 => SystemSessionChangeReason.consoleDisconnect,
    3 => SystemSessionChangeReason.remoteConnect,
    4 => SystemSessionChangeReason.remoteDisconnect,
    5 => SystemSessionChangeReason.sessionLogon,
    6 => SystemSessionChangeReason.sessionLogoff,
    7 => SystemSessionChangeReason.sessionLock,
    8 => SystemSessionChangeReason.sessionUnlock,
    9 => SystemSessionChangeReason.remoteControl,
    _ => SystemSessionChangeReason.unknown,
  };
}

/// Coarse three-state lifecycle phase of the application.
///
/// Mirrors mobile scene lifecycle transitions (`Active` -&gt; `Inactive` -&gt; `Background` -&gt; `Active`) while remaining meaningful on desktop platforms.
enum ApplicationLifecyclePhase {
  /// Application is in the foreground and actively receiving input.
  active(0),

  /// Application is in the foreground or transitioning, not actively receiving input.
  inactive(1),

  /// Application is in the background or hidden from the screen.
  background(2);

  /// Creates a [ApplicationLifecyclePhase] with its native integer [value].
  const ApplicationLifecyclePhase(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ApplicationLifecyclePhase] matching [value], falling back to [ApplicationLifecyclePhase.active].
  static ApplicationLifecyclePhase fromValue(int value) => switch (value) {
    0 => ApplicationLifecyclePhase.active,
    1 => ApplicationLifecyclePhase.inactive,
    2 => ApplicationLifecyclePhase.background,
    _ => ApplicationLifecyclePhase.active,
  };
}

/// Severity level of an operating system memory pressure warning.
enum MemoryPressureLevel {
  /// Moderate memory pressure; release expendable caches.
  moderate(0),

  /// Low available memory; release non-essential resources aggressively.
  low(1),

  /// Critical memory pressure; imminent termination unless memory is freed.
  critical(2);

  /// Creates a [MemoryPressureLevel] with its native integer [value].
  const MemoryPressureLevel(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [MemoryPressureLevel] matching [value], falling back to [MemoryPressureLevel.moderate].
  static MemoryPressureLevel fromValue(int value) => switch (value) {
    0 => MemoryPressureLevel.moderate,
    1 => MemoryPressureLevel.low,
    2 => MemoryPressureLevel.critical,
    _ => MemoryPressureLevel.moderate,
  };
}
