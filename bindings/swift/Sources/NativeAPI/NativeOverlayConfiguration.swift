#if !NATIVEAPI_EXCLUDE_WINDOW
  /// Configuration for a floating overlay window.
  public struct NativeOverlayConfiguration: Equatable {
    /// Screen-space bounds (top-left origin, logical points) of the overlay window.
    public var frame: Rectangle
    /// Native window level (defaults to `.floating`).
    public var level: WindowLevel
    /// When `true`, pointer events pass through the overlay (suitable for tooltips).
    public var ignoresMouseEvents: Bool
    /// When `ignoresMouseEvents` is `true`, forwards mouse-move events for hover tracking.
    public var forwardsMouseMoveWhenIgnoring: Bool
    /// Whether the overlay can take keyboard focus (defaults to `false` to preserve editor focus).
    public var isFocusable: Bool
    /// Whether the overlay displays a native window shadow.
    public var hasShadow: Bool
    /// Enables inactive-window hover tracking on the overlay's content view (#95).
    public var enablesInactiveHover: Bool
    /// When `true`, clicking outside or pressing Escape emits `dismissRequested` and closes the overlay.
    public var lightDismiss: Bool
    /// Background color of the overlay window (defaults to transparent).
    public var backgroundColor: NativeAPI.Color

    public init(
      frame: Rectangle,
      level: WindowLevel = .floating,
      ignoresMouseEvents: Bool = false,
      forwardsMouseMoveWhenIgnoring: Bool = false,
      isFocusable: Bool = false,
      hasShadow: Bool = true,
      enablesInactiveHover: Bool = true,
      lightDismiss: Bool = false,
      backgroundColor: NativeAPI.Color = NativeAPI.Color.fromRgba(0, green: 0, blue: 0, alpha: 0)
    ) {
      self.frame = frame
      self.level = level
      self.ignoresMouseEvents = ignoresMouseEvents
      self.forwardsMouseMoveWhenIgnoring = forwardsMouseMoveWhenIgnoring
      self.isFocusable = isFocusable
      self.hasShadow = hasShadow
      self.enablesInactiveHover = enablesInactiveHover
      self.lightDismiss = lightDismiss
      self.backgroundColor = backgroundColor
    }

    /// The core `PopupWindowOptions` corresponding to this overlay configuration.
    public var popupWindowOptions: PopupWindowOptions {
      PopupWindowOptions(
        nonActivating: !isFocusable,
        frameless: true,
        visibleInTaskbar: false,
        lightDismiss: lightDismiss,
        hasShadow: hasShadow,
        level: level
      )
    }

    /// Configures `window` as a popup owned by `parent` via `Window.setPopupWindow(_:options:)`
    /// and applies the remaining toolkit-independent overlay settings.
    ///
    /// Returns the result of `Window.setPopupWindow(_:options:)` so callers can decide
    /// whether unsupported parenting should fail presentation or continue.
    @discardableResult
    public func configurePopupWindow(_ window: Window, parent: Window?) -> Bool {
      let attached = window.setPopupWindow(parent, options: popupWindowOptions)
      applyWindowSettings(to: window, includePopupProperties: false)
      return attached
    }

    /// Applies mutable overlay settings to an already-presented `window` without
    /// reattaching its owner or reapplying frameless/taskbar popup chrome.
    public func apply(to window: Window) {
      applyWindowSettings(to: window, includePopupProperties: true)
    }

    /// Applies content-view settings (such as inactive hover tracking) to `window.contentView`.
    public func applyContentViewSettings(to window: Window) {
      #if !NATIVEAPI_EXCLUDE_VIEW
        if let contentView = window.contentView {
          contentView.setInactiveHoverEnabled(enablesInactiveHover)
          contentView.dispose()
        }
      #endif
    }

    private func applyWindowSettings(to window: Window, includePopupProperties: Bool) {
      window.setFocusable(isFocusable)
      if includePopupProperties {
        window.setNonActivating(!isFocusable)
        _ = window.setLevel(level)
        window.setHasShadow(hasShadow)
      }
      window.setBackgroundColor(backgroundColor)
      window.setBounds(frame)
      _ = window.setIgnoreMouseEvents(
        ignoresMouseEvents,
        forward: forwardsMouseMoveWhenIgnoring
      )
      if includePopupProperties {
        _ = window.setLightDismiss(lightDismiss)
      }
    }

    public static func == (lhs: NativeOverlayConfiguration, rhs: NativeOverlayConfiguration) -> Bool {
      lhs.frame.x == rhs.frame.x
        && lhs.frame.y == rhs.frame.y
        && lhs.frame.width == rhs.frame.width
        && lhs.frame.height == rhs.frame.height
        && lhs.level == rhs.level
        && lhs.ignoresMouseEvents == rhs.ignoresMouseEvents
        && lhs.forwardsMouseMoveWhenIgnoring == rhs.forwardsMouseMoveWhenIgnoring
        && lhs.isFocusable == rhs.isFocusable
        && lhs.hasShadow == rhs.hasShadow
        && lhs.enablesInactiveHover == rhs.enablesInactiveHover
        && lhs.lightDismiss == rhs.lightDismiss
        && lhs.backgroundColor.r == rhs.backgroundColor.r
        && lhs.backgroundColor.g == rhs.backgroundColor.g
        && lhs.backgroundColor.b == rhs.backgroundColor.b
        && lhs.backgroundColor.a == rhs.backgroundColor.a
    }
  }
#endif
