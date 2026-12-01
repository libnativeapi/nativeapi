import Foundation

#if os(macOS)
  import AppKit
#endif

// Hand-written cross-platform Swift conveniences layered on top of the
// generated NativeAPI bindings. Kept in a separate file so `./codegen` does
// not overwrite them.

// MARK: - MessageDialog

extension MessageDialog {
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
    guard let dialog = MessageDialog.create(title, message: message) else { return false }
    defer { dialog.dispose() }
    _ = dialog.setParentWindow(Application.shared.getPrimaryWindow())
    _ = dialog.setButtons(confirmLabel, secondary: "", close: cancelLabel)
    _ = dialog.setDefaultButton(destructive ? .close : .primary)
    guard dialog.open() else { return false }
    while dialog.result == .none {
      do {
        try await Task.sleep(nanoseconds: 50_000_000)
      } catch {
        _ = dialog.close()
        return false
      }
    }
    return dialog.result == .primary
  }

  /// Presents a single-button native alert dialog asynchronously.
  @MainActor
  public static func showAlert(title: String, message: String) {
    Task {
      guard let dialog = MessageDialog.create(title, message: message) else { return }
      defer { dialog.dispose() }
      _ = dialog.setParentWindow(Application.shared.getPrimaryWindow())
      guard dialog.open() else { return }
      while dialog.result == .none {
        do {
          try await Task.sleep(nanoseconds: 50_000_000)
        } catch {
          _ = dialog.close()
          return
        }
      }
    }
  }
}

// MARK: - UrlOpener

extension UrlOpener {
  /// Opens any URL, falling back to the OS workspace handler for non-HTTP(S)
  /// schemes such as system settings deep links.
  @discardableResult
  public func open(_ url: URL) -> Bool {
    let result = open(url.absoluteString)
    if result.success { return true }
    #if os(macOS)
      if result.errorCode == .invalidUrlUnsupportedScheme {
        return NSWorkspace.shared.open(url)
      }
    #endif
    return false
  }

  /// Reveals a file or folder in the platform file manager (Finder / Explorer /
  /// desktop file manager).
  @discardableResult
  public func revealInFileManager(_ url: URL) -> Bool {
    #if os(macOS)
      NSWorkspace.shared.activateFileViewerSelecting([url])
      return true
    #elseif os(Windows)
      let process = Process()
      process.executableURL = URL(fileURLWithPath: "C:\\Windows\\explorer.exe")
      let path = url.path.replacingOccurrences(of: "/", with: "\\")
      process.arguments = ["/select,\(path)"]
      do {
        try process.run()
        return true
      } catch {
        return open(url.deletingLastPathComponent())
      }
    #else
      let target = url.hasDirectoryPath ? url : url.deletingLastPathComponent()
      let process = Process()
      process.executableURL = URL(fileURLWithPath: "/usr/bin/env")
      process.arguments = ["xdg-open", target.path]
      do {
        try process.run()
        return true
      } catch {
        return open(target)
      }
    #endif
  }
}

// MARK: - AppInfo & DeviceInfo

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
    let fileManager = FileManager.default
    let base: URL
    let directoryName: String
    #if os(macOS)
      base =
        fileManager.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
        ?? fileManager.temporaryDirectory
      directoryName = macOSName + suffix
    #elseif os(Windows)
      base =
        ProcessInfo.processInfo.environment["LOCALAPPDATA"].map { URL(fileURLWithPath: $0) }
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

extension DeviceInfo {
  /// Human-readable desktop platform name (e.g. `"macOS"`, `"Windows"`, `"Linux"`).
  public var platformDisplayName: String {
    #if os(macOS)
      return "macOS"
    #elseif os(Windows)
      return "Windows"
    #elseif os(Linux)
      return "Linux"
    #else
      return getOsName() ?? "Desktop"
    #endif
  }
}

// MARK: - TrayIcon

extension TrayIcon {
  /// Applies platform-appropriate default icon sizing, template mode, and
  /// context menu trigger policy.
  public func configurePlatformDefaults() {
    #if os(macOS)
      setIconSize(Size(width: 18, height: 18))
      setIconTemplate(true)
    #else
      setIconSize(Size(width: 24, height: 24))
    #endif
    #if os(Linux)
      setContextMenuTrigger(.rightClicked)
    #else
      setContextMenuTrigger(.none)
    #endif
  }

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
}
