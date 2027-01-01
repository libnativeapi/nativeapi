#if !NATIVEAPI_EXCLUDE_WINDOW

/// Scoped coordinator that applies brightness, background color, and title bar
/// colors to a ``Window`` and restores prior state on explicit ``release()`` or
/// when switching to another window.
@MainActor
public final class WindowAppearanceSession {
  private var window: Window?
  private var brightnessState: (original: Brightness, applied: Brightness)?
  private var backgroundState: (original: NativeAPI.Color, applied: NativeAPI.Color)?
  private var titleBarApplied = false

  nonisolated public init() {}

  /// Applies background and title bar colors to `window` in a single shot
  /// without tracking restoration state. Skips status bar windows.
  ///
  /// - Returns: `true` if `window.setTitleBarColors(_:foreground:)` succeeded.
  @discardableResult
  public static func applyChrome(
    to window: Window,
    background: NativeAPI.Color,
    titleBarBackground: NativeAPI.Color,
    titleBarForeground: NativeAPI.Color
  ) -> Bool {
    guard !window.isStatusBarWindow else { return false }
    window.setBackgroundColor(background)
    return window.setTitleBarColors(titleBarBackground, foreground: titleBarForeground)
  }

  /// Applies appearance properties to `target`, releasing any previously
  /// managed window first when the target changes. Status bar windows are
  /// ignored.
  public func apply(
    to target: Window?,
    brightness: Brightness? = nil,
    background: NativeAPI.Color,
    titleBarBackground: NativeAPI.Color,
    titleBarForeground: NativeAPI.Color
  ) {
    if window?.id != target?.id {
      release()
    }
    guard let target, !target.isStatusBarWindow else { return }
    window = target

    if let brightness {
      let original = brightnessState?.original ?? target.brightness
      if target.brightness != brightness, target.setBrightness(brightness) {
        brightnessState = (original: original, applied: brightness)
      }
    }

    let originalBackground = backgroundState?.original ?? target.backgroundColor
    if !Self.colorsEqual(target.backgroundColor, background) {
      target.setBackgroundColor(background)
      backgroundState = (original: originalBackground, applied: background)
    }

    if target.setTitleBarColors(titleBarBackground, foreground: titleBarForeground) {
      titleBarApplied = true
    }
  }

  /// Restores any brightness and background color overrides that have not been
  /// overwritten by later third-party changes, and resets title bar colors if
  /// this session previously applied them successfully.
  public func release() {
    guard let window else { return }
    let brightnessState = self.brightnessState
    let backgroundState = self.backgroundState
    let titleBarApplied = self.titleBarApplied

    self.window = nil
    self.brightnessState = nil
    self.backgroundState = nil
    self.titleBarApplied = false

    if let brightnessState, window.brightness == brightnessState.applied {
      _ = window.setBrightness(brightnessState.original)
    }

    if let backgroundState, Self.colorsEqual(window.backgroundColor, backgroundState.applied) {
      window.setBackgroundColor(backgroundState.original)
    }

    if titleBarApplied {
      // NativeAPI core does not expose title bar color readback, so reset
      // unconditionally whenever this session set title bar colors.
      _ = window.resetTitleBarColors()
    }
  }

  private static func colorsEqual(_ lhs: NativeAPI.Color, _ rhs: NativeAPI.Color) -> Bool {
    lhs.r == rhs.r && lhs.g == rhs.g && lhs.b == rhs.b && lhs.a == rhs.a
  }
}

#endif
