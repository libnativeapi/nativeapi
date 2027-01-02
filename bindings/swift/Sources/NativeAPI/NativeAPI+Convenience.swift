#if canImport(FoundationEssentials) && !canImport(Darwin)
  import FoundationEssentials
#else
  import Foundation
#endif

#if os(macOS) || os(iOS)
  import CoreGraphics
#endif

// Hand-written cross-platform Swift conveniences layered on top of the
// generated NativeAPI bindings. Kept in a separate file so `./codegen` does
// not overwrite them.

// MARK: - MessageDialog

#if !NATIVEAPI_EXCLUDE_MESSAGE_DIALOG && !NATIVEAPI_EXCLUDE_APPLICATION
protocol MessageDialogAsyncPresenting: AnyObject {
  var result: MessageDialogResult { get }
  @discardableResult func setParentWindow(_ window: Window?) -> Bool
  @discardableResult func setButtons(_ primary: String, secondary: String, close: String) -> Bool
  @discardableResult func setDefaultButton(_ button: MessageDialogResult) -> Bool
  func openAsync(_ callback: @escaping (Bool) -> Void)
  @discardableResult func close() -> Bool
  func dispose()
}

extension MessageDialog: MessageDialogAsyncPresenting {}

private final class MessageDialogAwaitState: @unchecked Sendable {
  #if !os(WASI)
    private let lock = Lock()
  #endif
  private var continuation: CheckedContinuation<Bool, Never>?
  private var finished = false
  private var cancelled = false
  private var closeAction: (@MainActor () -> Void)?

  init(closeAction: @escaping @MainActor () -> Void) {
    self.closeAction = closeAction
  }

  private func withStateLock<R>(_ body: () -> R) -> R {
    #if !os(WASI)
      return lock.withLock(body)
    #else
      return body()
    #endif
  }

  func begin(with continuation: CheckedContinuation<Bool, Never>) -> Bool {
    let shouldResumeImmediately: Bool = withStateLock {
      if finished || cancelled {
        finished = true
        closeAction = nil
        return true
      }
      self.continuation = continuation
      return false
    }
    if shouldResumeImmediately {
      continuation.resume(returning: false)
      return false
    }
    return true
  }

  func complete(presented: Bool) {
    let (cont, result): (CheckedContinuation<Bool, Never>?, Bool) = withStateLock {
      guard !finished else { return (nil, false) }
      finished = true
      closeAction = nil
      let taken = continuation
      continuation = nil
      return (taken, cancelled ? false : presented)
    }
    cont?.resume(returning: result)
  }

  func markCancelled() -> Bool {
    withStateLock {
      guard !finished else { return false }
      cancelled = true
      return true
    }
  }

  @MainActor
  func cancelOnMainActor() {
    let (action, cont): ((@MainActor () -> Void)?, CheckedContinuation<Bool, Never>?) =
      withStateLock {
        guard !finished else { return (nil, nil) }
        finished = true
        let action = closeAction
        closeAction = nil
        let taken = continuation
        continuation = nil
        return (action, taken)
      }
    action?()
    cont?.resume(returning: false)
  }
}

extension MessageDialog {
  @MainActor
  static func awaitDismissal(of dialog: any MessageDialogAsyncPresenting) async -> Bool {
    guard !Task.isCancelled else { return false }
    let state = MessageDialogAwaitState {
      _ = dialog.close()
    }
    return await withTaskCancellationHandler {
      await withCheckedContinuation { (continuation: CheckedContinuation<Bool, Never>) in
        guard state.begin(with: continuation) else { return }
        dialog.openAsync { presented in
          state.complete(presented: presented)
        }
      }
    } onCancel: {
      if state.markCancelled() {
        Task { @MainActor in
          state.cancelOnMainActor()
        }
      }
    }
  }

  @MainActor
  static func confirm(
    title: String,
    message: String,
    confirmLabel: String,
    cancelLabel: String,
    destructive: Bool = false,
    makeDialog: (String, String) -> (any MessageDialogAsyncPresenting)?,
    primaryWindow: () -> Window?
  ) async -> Bool {
    guard let dialog = makeDialog(title, message) else { return false }
    defer { dialog.dispose() }
    _ = dialog.setParentWindow(primaryWindow())
    _ = dialog.setButtons(confirmLabel, secondary: "", close: cancelLabel)
    _ = dialog.setDefaultButton(destructive ? .close : .primary)
    guard await awaitDismissal(of: dialog) else { return false }
    return dialog.result == .primary
  }

  @MainActor
  @discardableResult
  static func showAlertTask(
    title: String,
    message: String,
    makeDialog: @escaping (String, String) -> (any MessageDialogAsyncPresenting)?,
    primaryWindow: @escaping () -> Window?
  ) -> Task<Void, Never> {
    Task { @MainActor in
      guard let dialog = makeDialog(title, message) else { return }
      defer { dialog.dispose() }
      _ = dialog.setParentWindow(primaryWindow())
      _ = await awaitDismissal(of: dialog)
    }
  }

  /// Presents a native confirmation dialog and returns `true` if the user chose
  /// the confirm action.
  @MainActor
  public static func confirm(
    title: String,
    message: String,
    confirmLabel: String,
    cancelLabel: String,
    destructive: Bool = false
  ) async -> Bool {
    await confirm(
      title: title,
      message: message,
      confirmLabel: confirmLabel,
      cancelLabel: cancelLabel,
      destructive: destructive,
      makeDialog: { MessageDialog.create($0, message: $1) },
      primaryWindow: { Application.shared.getPrimaryWindow() }
    )
  }

  /// Presents a single-button native alert dialog asynchronously.
  @MainActor
  public static func showAlert(title: String, message: String) {
    _ = showAlertTask(
      title: title,
      message: message,
      makeDialog: { MessageDialog.create($0, message: $1) },
      primaryWindow: { Application.shared.getPrimaryWindow() }
    )
  }
}
#endif

// MARK: - UrlOpener

#if !NATIVEAPI_EXCLUDE_URL_OPENER
extension UrlOpener {
  /// Opens a URL using the platform's registered URL handler.
  @discardableResult
  public func open(_ url: URL) -> Bool {
    open(url.absoluteString).success
  }
}
#endif

// MARK: - FileDialog

#if !NATIVEAPI_EXCLUDE_FILE_DIALOG && !NATIVEAPI_EXCLUDE_APPLICATION
extension FileDialog {
  /// Awaits native picker completion using `openAsync`'s completion callback
  /// instead of busy-polling.
  @MainActor
  private func awaitOpen() async -> Bool {
    await withTaskCancellationHandler {
      await withCheckedContinuation { (continuation: CheckedContinuation<Bool, Never>) in
        self.openAsync { accepted in
          continuation.resume(returning: accepted)
        }
      }
    } onCancel: {
      Task { @MainActor [weak self] in
        _ = self?.close()
      }
    }
  }

  @MainActor
  private static func runFileDialog(
    mode: FileDialogMode,
    suggestedFileName: String? = nil,
    allowedTypes: [String],
    parentWindow: Window? = nil,
    prompt: String? = nil,
    message: String? = nil
  ) async -> [URL] {
    guard isSupported(), let dialog = FileDialog.create(mode) else { return [] }
    defer { dialog.dispose() }
    _ = dialog.setParentWindow(parentWindow ?? Application.shared.getPrimaryWindow())
    if let suggestedFileName, !suggestedFileName.isEmpty {
      _ = dialog.setSuggestedFileName(suggestedFileName)
    }
    if !allowedTypes.isEmpty {
      _ = dialog.setFileTypes(allowedTypes)
    }
    if let prompt, !prompt.isEmpty {
      _ = dialog.setPrompt(prompt)
    }
    if let message, !message.isEmpty {
      _ = dialog.setMessage(message)
    }
    guard await dialog.awaitOpen(), dialog.result == .accepted else {
      return []
    }
    return dialog.paths.map { URL(fileURLWithPath: $0) }
  }

  /// Presents a native single-file open dialog and returns the selected file URL,
  /// or `nil` if cancelled or unsupported.
  @MainActor
  public static func openFile(
    allowedTypes: [String] = [],
    parentWindow: Window? = nil,
    prompt: String? = nil,
    message: String? = nil
  ) async -> URL? {
    await runFileDialog(
      mode: .openFile,
      allowedTypes: allowedTypes,
      parentWindow: parentWindow,
      prompt: prompt,
      message: message
    ).first
  }

  /// Presents a native multi-file open dialog and returns the selected file URLs,
  /// or an empty array if cancelled or unsupported.
  @MainActor
  public static func openFiles(
    allowedTypes: [String] = [],
    parentWindow: Window? = nil,
    prompt: String? = nil,
    message: String? = nil
  ) async -> [URL] {
    await runFileDialog(
      mode: .openFiles,
      allowedTypes: allowedTypes,
      parentWindow: parentWindow,
      prompt: prompt,
      message: message
    )
  }

  /// Presents a native save-file dialog and returns the chosen destination URL,
  /// or `nil` if cancelled or unsupported.
  @MainActor
  public static func saveFile(
    suggestedFileName: String? = nil,
    allowedTypes: [String] = [],
    parentWindow: Window? = nil,
    prompt: String? = nil,
    message: String? = nil
  ) async -> URL? {
    await runFileDialog(
      mode: .saveFile,
      suggestedFileName: suggestedFileName,
      allowedTypes: allowedTypes,
      parentWindow: parentWindow,
      prompt: prompt,
      message: message
    ).first
  }
}
#endif

// MARK: - Window

#if !NATIVEAPI_EXCLUDE_WINDOW
extension Window {
  /// Whether a non-activating panel can still receive keyboard input.
  /// Use this to choose a window policy for quick-entry panels. Passive
  /// overlays can remain non-activating regardless of this capability.
  public static var supportsNonActivatingKeyboardInput: Bool {
    #if os(macOS)
      return true
    #else
      return false
    #endif
  }
}
#endif

// MARK: - FileManager

#if !NATIVEAPI_EXCLUDE_FILE_MANAGER
extension NativeAPI.FileManager {
  /// Desktop application used by reveal. Callers can supply localized action
  /// labels without having to infer the file manager from an OS name.
  public enum RevealTarget: Sendable {
    case finder
    case fileExplorer
    case fileManager
  }

  public static var revealTarget: RevealTarget {
    #if os(macOS)
      return .finder
    #elseif os(Windows)
      return .fileExplorer
    #else
      return .fileManager
    #endif
  }

  /// Reveals a file or directory URL in the platform file manager.
  @discardableResult
  public func reveal(_ url: URL) -> Bool {
    reveal(url.path)
  }

  /// Opens a local file or directory URL with the system's default application.
  @discardableResult
  public func openPath(_ url: URL) -> Bool {
    openPath(url.path)
  }
}
#endif

// MARK: - AppInfo & DeviceInfo

#if !NATIVEAPI_EXCLUDE_APP_INFO
extension AppInfo {
  /// Returns the canonical per-user application data directory path, creating
  /// it if needed. Preserves each OS's local data directory convention
  /// (`Application Support` on macOS, `LOCALAPPDATA` on Windows, `XDG_DATA_HOME`
  /// on Linux) and returns a native filesystem path string.
  public func dataDirectoryPath(
    macOSName: String,
    windowsName: String,
    linuxName: String,
    suffix: String = ""
  ) -> String {
    #if canImport(FoundationEssentials) && !canImport(Darwin)
      let fileManager = FoundationEssentials.FileManager.default
    #else
      let fileManager = Foundation.FileManager.default
    #endif
    #if !NATIVEAPI_EXCLUDE_FILE_MANAGER && (os(macOS) || os(Windows))
      let nativeBase = NativeAPI.FileManager.shared.getUserStateDirectory().flatMap {
        $0.isEmpty ? nil : URL(fileURLWithPath: $0, isDirectory: true)
      }
    #else
      let nativeBase: URL? = nil
    #endif
    let base: URL
    let directoryName: String
    #if os(macOS)
      base =
        nativeBase
        ?? fileManager.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
        ?? fileManager.temporaryDirectory
      directoryName = macOSName + suffix
    #elseif os(iOS)
      base =
        fileManager.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
        ?? fileManager.temporaryDirectory
      directoryName = macOSName + suffix
    #elseif os(Windows)
      base =
        nativeBase
        ?? ProcessInfo.processInfo.environment["LOCALAPPDATA"].map { URL(fileURLWithPath: $0) }
        ?? fileManager.homeDirectoryForCurrentUser.appendingPathComponent("AppData/Local")
      directoryName = windowsName + suffix
    #else
      let xdgData = ProcessInfo.processInfo.environment["XDG_DATA_HOME"].flatMap {
        $0.hasPrefix("/") ? URL(fileURLWithPath: $0) : nil
      }
      base =
        xdgData
        ?? fileManager.homeDirectoryForCurrentUser.appendingPathComponent(".local/share")
      directoryName = linuxName + suffix
    #endif

    let directory = base.appendingPathComponent(directoryName, isDirectory: true)
    try? fileManager.createDirectory(at: directory, withIntermediateDirectories: true)

    #if os(Windows)
      return directory.withUnsafeFileSystemRepresentation { pointer in
        guard let pointer else { return directory.path }
        return String(cString: pointer)
      }
    #else
      return directory.path
    #endif
  }
}
#endif

#if !NATIVEAPI_EXCLUDE_DEVICE_INFO
extension DeviceInfo {
  /// Human-readable desktop platform name (e.g. `"macOS"`, `"Windows"`, `"Linux"`).
  public var platformDisplayName: String {
    #if os(macOS)
      return "macOS"
    #elseif os(iOS)
      return "iOS"
    #elseif os(Android)
      return "Android"
    #elseif os(Windows)
      return "Windows"
    #elseif os(Linux)
      return "Linux"
    #else
      return getOsName() ?? "Desktop"
    #endif
  }
}
#endif

// MARK: - TrayIcon

#if !NATIVEAPI_EXCLUDE_TRAY_ICON
extension TrayIcon {
  #if !NATIVEAPI_EXCLUDE_DISPLAY_MANAGER && (os(macOS) || os(iOS) || !canImport(FoundationEssentials))
  /// Screen-space frame of the tray icon button in bottom-left origin coordinates
  /// (suitable for anchoring a popover below the macOS menu bar), or `nil` when
  /// unavailable.
  public var screenButtonFrame: CGRect? {
    guard let primary = DisplayManager.shared.getPrimary() else { return nil }
    let bounds = getBounds()
    guard bounds.width > 0, bounds.height > 0 else { return nil }
    return CGRect(
      x: bounds.x,
      y: primary.size.height - bounds.y - bounds.height,
      width: bounds.width,
      height: bounds.height
    )
  }
  #endif
}
#endif

// MARK: - Image

#if !NATIVEAPI_EXCLUDE_IMAGE
extension Image {
  /// Encodes the image directly to raw PNG bytes without Base64 overhead,
  /// returning `nil` if encoding fails.
  public func toPNGData() -> Data? {
    let data = toPngData()
    return data.isEmpty ? nil : data
  }

  /// Generates an aspect-preserving, EXIF-orientation-corrected thumbnail whose
  /// longest edge is at most `maxPixelSize` pixels without upscaling smaller
  /// images.
  public func makeThumbnail(maxPixelSize: Int) -> Image? {
    guard maxPixelSize > 0, let clamped = CInt(exactly: maxPixelSize) else {
      return nil
    }
    return makeThumbnail(clamped)
  }

  /// Decodes the image into orientation-normalized RGBA8888 pixel bytes,
  /// optionally downsampling so the longest edge is at most `maxDimension`
  /// pixels (`0` preserves original pixel dimensions).
  ///
  /// Returns `nil` when `maxDimension` is negative or decoding fails.
  public func decodeOrientedRGBA(maxDimension: Int = 0) -> ImageRGBABuffer? {
    guard maxDimension >= 0, let clamped = CInt(exactly: maxDimension) else {
      return nil
    }
    let buffer = decodeOrientedRgba(clamped)
    guard buffer.width > 0, buffer.height > 0, !buffer.pixels.isEmpty else {
      return nil
    }
    return buffer
  }
}
#endif

// MARK: - Application

#if !NATIVEAPI_EXCLUDE_APPLICATION
extension Application {
  /// Reads a process environment variable. An unset name or a name containing
  /// an embedded NUL byte returns `nil`.
  public func getEnvironmentVariable(_ name: String) -> String? {
    guard !name.utf8.contains(0) else { return nil }
    return getEnvironmentValue(name)
  }

  #if !NATIVEAPI_EXCLUDE_IMAGE
  /// Sets the application icon from an in-memory `Image`, or resets to the
  /// default platform icon when `image` is `nil`.
  @discardableResult
  public func setIcon(_ image: Image?) -> Bool {
    setIconImage(image)
  }
  #endif

  /// Resolves canonical identifier, display name, and icon for an installed or
  /// running application by identifier or filesystem path.
  public func resolveAppMetadata(identifierOrPath: String) -> ApplicationMetadata {
    resolveAppMetadata(identifierOrPath)
  }
}
#endif

// MARK: - DropTarget

#if !NATIVEAPI_EXCLUDE_DROP_TARGET
extension DropTarget {
  /// Registers a synchronous validating predicate invoked when a supported drag
  /// enters the target. Returning `false` refuses the drag before highlighting
  /// the window; returning `true` enables acceptance.
  @discardableResult
  public func setValidatingHandler(_ predicate: @escaping (Point) -> Bool) -> ListenerId {
    addListener { [weak self] event in
      guard case .validating(_, let position) = event else { return }
      self?.setEnabled(predicate(position))
    }
  }
}
#endif

// MARK: - AudioCapturer

#if !NATIVEAPI_EXCLUDE_AUDIO_CAPTURER
extension AudioCaptureOptions {
  /// Creates capture options with defaults (system audio, 48 kHz stereo Int16LE PCM,
  /// UI-thread delivery).
  public init(
    processId: UInt = 0,
    applicationIdentifier: String? = nil,
    excludeOwnAudio: Bool = false,
    sampleRate: Int = 48_000,
    channelCount: Int = 2,
    deliverOnAudioThread: Bool = false
  ) {
    self.init(
      processId: CUnsignedLong(processId),
      applicationIdentifier: applicationIdentifier,
      excludeOwnAudio: excludeOwnAudio,
      sampleRate: CInt(clamping: sampleRate),
      channelCount: CInt(clamping: channelCount),
      deliverOnAudioThread: deliverOnAudioThread
    )
  }
}
#endif
