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
  /// The platform's own controls: AppKit on macOS, Win32 common controls on Windows, GTK 3 on Linux.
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
  hidden(1);

  /// Creates a [TitleBarStyle] with its native integer [value].
  const TitleBarStyle(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [TitleBarStyle] matching [value], falling back to [TitleBarStyle.normal].
  static TitleBarStyle fromValue(int value) => switch (value) {
    0 => TitleBarStyle.normal,
    1 => TitleBarStyle.hidden,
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
  help(28);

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
