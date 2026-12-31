#if canImport(Darwin) && canImport(SwiftUI) && !NATIVEAPI_EXCLUDE_WINDOW
  import SwiftUI
  #if os(macOS) && canImport(AppKit)
    import AppKit
  #endif

  // MARK: - FullBleedHostingView

  #if os(macOS) && canImport(AppKit)
    /// An `NSHostingView` that reports zero safe-area insets and optionally
    /// accepts the first mouse-down without requiring a prior activation click.
    ///
    /// Windows using `.fullSizeContentView` with a hidden or compact transparent
    /// titlebar draw their own top chrome in SwiftUI. Zeroing `safeAreaInsets`
    /// prevents AppKit from insetting content below the titlebar band or
    /// intercepting clicks on top-edge toolbar controls. Enabling
    /// `acceptsFirstMouse` allows non-activating floating panels and frameless
    /// overlays to respond immediately to the first click.
    @MainActor
    public final class FullBleedHostingView<Content: SwiftUI.View>: NSHostingView<Content> {
      /// Whether a mouse-down delivered while the owning window is inactive
      /// triggers SwiftUI controls directly instead of only activating the window.
      public var acceptsFirstMouse: Bool = false

      public required init(rootView: Content) {
        super.init(rootView: rootView)
      }

      public convenience init(rootView: Content, acceptsFirstMouse: Bool) {
        self.init(rootView: rootView)
        self.acceptsFirstMouse = acceptsFirstMouse
      }

      @available(*, unavailable)
      public required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
      }

      public override var safeAreaInsets: NSEdgeInsets {
        NSEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
      }

      public override func acceptsFirstMouse(for event: NSEvent?) -> Bool {
        acceptsFirstMouse
      }
    }

    @MainActor
    private final class _FirstMouseHostingView<Content: SwiftUI.View>: NSHostingView<Content> {
      var acceptsFirstMouseValue: Bool = false

      required init(rootView: Content) {
        super.init(rootView: rootView)
      }

      convenience init(rootView: Content, acceptsFirstMouse: Bool) {
        self.init(rootView: rootView)
        self.acceptsFirstMouseValue = acceptsFirstMouse
      }

      @available(*, unavailable)
      required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
      }

      override func acceptsFirstMouse(for event: NSEvent?) -> Bool {
        acceptsFirstMouseValue
      }
    }

    /// Borderless `NSWindow` that can become key and main so frameless overlays
    /// receive keyboard shortcuts (Esc, Return, Arrows) consistently across platforms.
    private final class _HostedFramelessKeyWindow: NSWindow {
      override var canBecomeKey: Bool { true }
      override var canBecomeMain: Bool { true }
    }

    /// Non-activating `NSPanel` that can become key for keyboard shortcuts without
    /// activating the application or taking main-window status.
    private final class _HostedNonActivatingPanel: NSPanel {
      override var canBecomeKey: Bool { true }
      override var canBecomeMain: Bool { false }
    }

    @MainActor
    private final class _HostedWindowDelegate: NSObject, NSWindowDelegate {
      weak var owner: HostedWindow?

      init(owner: HostedWindow) {
        self.owner = owner
      }

      func windowShouldClose(_ sender: NSWindow) -> Bool {
        owner?.hide()
        return false
      }

      func windowDidResignKey(_ notification: Notification) {
        owner?.onBlur?()
      }

      func window(
        _ window: NSWindow,
        willUseFullScreenPresentationOptions proposedOptions: NSApplication.PresentationOptions
      ) -> NSApplication.PresentationOptions {
        guard owner?.chromeStyle == .compactTitlebar else {
          return proposedOptions
        }
        return [.fullScreen, .autoHideMenuBar, .autoHideDock, .autoHideToolbar]
      }

      func windowWillEnterFullScreen(_ notification: Notification) {
        owner?.onFullScreenChanged?(true)
      }

      func windowDidFailToEnterFullScreen(_ window: NSWindow) {
        owner?.onFullScreenChanged?(false)
      }

      func windowDidExitFullScreen(_ notification: Notification) {
        owner?.onFullScreenChanged?(false)
      }
    }
  #endif

  // MARK: - HostedWindow

  /// Hosts SwiftUI content in a native desktop window driven by `NativeAPI.Window`.
  ///
  /// Closing via the system close button hides the window instead of destroying it,
  /// preserving SwiftUI view state across reopenings until the instance is explicitly
  /// closed or deallocated.
  @MainActor
  public final class HostedWindow {
    /// Window chrome and titlebar presentation style.
    public enum ChromeStyle: Sendable, Equatable {
      /// Standard titled window with system frame.
      case standard
      /// Borderless key-capable window with full-bleed hosting (e.g. overlays).
      case frameless
      /// Titled full-size content window with hidden transparent titlebar (no toolbar).
      case hiddenTitlebar
      /// Full-size content window with unified compact transparent toolbar and
      /// auto-hiding full-screen toolbar behavior.
      case compactTitlebar
    }

    /// The underlying `NativeAPI.Window` wrapper.
    public let nativeWindow: NativeAPI.Window

    /// The chrome style configured for this hosted window.
    public let chromeStyle: ChromeStyle

    /// Whether the hosted view accepts the first mouse-down when inactive.
    public let acceptsFirstMouse: Bool

    /// Called when the window resigns key focus.
    public var onBlur: (@MainActor () -> Void)?

    /// Called when native full-screen transitions enter, fail, or exit.
    public var onFullScreenChanged: (@MainActor (Bool) -> Void)?

    private let onHideCallback: @MainActor () -> Void
    private var isClosed: Bool = false

    #if os(macOS) && canImport(AppKit)
      private let window: NSWindow
      private var hostingView: NSHostingView<AnyView>
      private var delegateBridge: _HostedWindowDelegate?

      /// Underlying `NSWindow` for macOS host integrations (sheets, drag/drop, etc.).
      public var platformWindow: NSWindow { window }
    #endif

    /// Whether the window is currently visible on screen.
    public var isVisible: Bool { nativeWindow.isVisible }

    /// Whether the window is currently in native full-screen mode.
    public var isFullScreen: Bool { nativeWindow.isFullScreen }

    /// Whether the window currently has an attached modal sheet.
    public var hasAttachedSheet: Bool { nativeWindow.hasAttachedSheet }

    /// Creates a hosted desktop window containing `root`.
    ///
    /// Returns `nil` on platforms without desktop AppKit window hosting (such as iOS)
    /// or if the underlying `NativeAPI.Window` handle could not be created.
    public init?<Content: SwiftUI.View>(
      title: String,
      width: Double,
      height: Double,
      minimumWidth: Double = 0,
      minimumHeight: Double = 0,
      resizable: Bool = true,
      minimizable: Bool = true,
      maximizable: Bool = true,
      centered: Bool = true,
      frameless: Bool = false,
      nonActivating: Bool = false,
      acceptsFirstMouse: Bool? = nil,
      chromeStyle: ChromeStyle? = nil,
      root: Content,
      onHide: @escaping @MainActor () -> Void = {}
    ) {
      #if os(macOS) && canImport(AppKit)
        let style = chromeStyle ?? (frameless ? .frameless : .standard)
        let firstMouse = acceptsFirstMouse ?? (style == .frameless || nonActivating)

        var styleMask: NSWindow.StyleMask
        switch style {
        case .standard:
          styleMask = [.titled, .closable]
        case .frameless:
          styleMask = [.borderless]
        case .hiddenTitlebar, .compactTitlebar:
          styleMask = [.titled, .closable, .fullSizeContentView]
        }
        if resizable { styleMask.insert(.resizable) }
        if minimizable { styleMask.insert(.miniaturizable) }
        if nonActivating { styleMask.insert(.nonactivatingPanel) }

        let size = NSSize(width: max(1, width), height: max(1, height))
        let nsWindow: NSWindow
        if nonActivating {
          let panel = _HostedNonActivatingPanel(
            contentRect: NSRect(origin: .zero, size: size),
            styleMask: styleMask,
            backing: .buffered,
            defer: false
          )
          panel.hidesOnDeactivate = false
          panel.becomesKeyOnlyIfNeeded = false
          nsWindow = panel
        } else if style == .frameless {
          nsWindow = _HostedFramelessKeyWindow(
            contentRect: NSRect(origin: .zero, size: size),
            styleMask: styleMask,
            backing: .buffered,
            defer: false
          )
        } else {
          nsWindow = NSWindow(
            contentRect: NSRect(origin: .zero, size: size),
            styleMask: styleMask,
            backing: .buffered,
            defer: false
          )
        }

        guard
          let nativeWindow = NativeAPI.Window.createWithNativeWindow(
            Unmanaged.passUnretained(nsWindow).toOpaque()
          )
        else {
          return nil
        }

        nativeWindow.setTitle(title)
        nativeWindow.setMovable(style == .standard)
        if nonActivating {
          nativeWindow.setNonActivating(true)
        }
        if minimumWidth > 0 || minimumHeight > 0 {
          nativeWindow.setMinimumSize(
            NativeAPI.Size(width: max(0, minimumWidth), height: max(0, minimumHeight))
          )
        }

        nsWindow.isMovableByWindowBackground = false
        nsWindow.isReleasedWhenClosed = false
        nsWindow.isRestorable = false

        switch style {
        case .standard, .frameless:
          break
        case .hiddenTitlebar:
          nsWindow.titleVisibility = .hidden
          nsWindow.titlebarAppearsTransparent = true
        case .compactTitlebar:
          nativeWindow.setTitleBarStyle(.compact)
        }

        if !minimizable {
          nsWindow.standardWindowButton(.miniaturizeButton)?.isHidden = true
        }
        if !maximizable {
          nsWindow.standardWindowButton(.zoomButton)?.isHidden = true
        }

        let anyRoot = AnyView(root.nativeWindow(nativeWindow))
        let hostingView = Self.makeHostingView(
          root: anyRoot,
          size: size,
          style: style,
          acceptsFirstMouse: firstMouse
        )
        nsWindow.contentView = hostingView
        nsWindow.setFrame(NSRect(origin: .zero, size: size), display: false)
        if centered {
          nativeWindow.center()
        }

        self.window = nsWindow
        self.hostingView = hostingView
        self.nativeWindow = nativeWindow
        self.chromeStyle = style
        self.acceptsFirstMouse = firstMouse
        self.onHideCallback = onHide

        let bridge = _HostedWindowDelegate(owner: self)
        self.delegateBridge = bridge
        nsWindow.delegate = bridge
      #else
        return nil
      #endif
    }

    deinit {
      let native = nativeWindow
      let alreadyClosed = isClosed
      #if os(macOS) && canImport(AppKit)
        let nsWindow = window
        let delegate = delegateBridge
        if !alreadyClosed {
          if Thread.isMainThread {
            MainActor.assumeIsolated {
              if nsWindow.delegate === delegate {
                nsWindow.delegate = nil
              }
              nsWindow.contentView = nil
              nsWindow.close()
              native.dispose()
            }
          } else {
            Task { @MainActor in
              if nsWindow.delegate === delegate {
                nsWindow.delegate = nil
              }
              nsWindow.contentView = nil
              nsWindow.close()
              native.dispose()
            }
          }
        }
      #else
        if !alreadyClosed {
          native.dispose()
        }
      #endif
    }

    /// Shows the hosted window (respecting `nonActivating` policy).
    public func show() {
      guard !isClosed else { return }
      nativeWindow.show()
    }

    /// Hides the hosted window without destroying it and invokes `onHide`.
    public func hide() {
      guard !isClosed else { return }
      nativeWindow.hide()
      onHideCallback()
    }

    /// Closes the underlying native window and disposes its `NativeAPI.Window` handle.
    /// Safe to call multiple times.
    public func close() {
      guard !isClosed else { return }
      isClosed = true
      #if os(macOS) && canImport(AppKit)
        if window.delegate === delegateBridge {
          window.delegate = nil
        }
        delegateBridge = nil
        window.contentView = nil
        window.close()
      #endif
      nativeWindow.dispose()
    }

    /// Resizes the window's content area in logical points.
    public func resize(width: Double, height: Double) {
      guard !isClosed else { return }
      nativeWindow.setContentSize(NativeAPI.Size(width: max(1, width), height: max(1, height)))
    }

    /// Moves the window's top-left corner in screen logical points.
    public func setPosition(x: Double, y: Double) {
      guard !isClosed else { return }
      nativeWindow.setPosition(NativeAPI.Point(x: x, y: y))
    }

    /// Sets whether this window floats above normal windows.
    public func setAlwaysOnTop(_ enabled: Bool) {
      guard !isClosed else { return }
      nativeWindow.setAlwaysOnTop(enabled)
    }

    /// Sets the accessibility title exposed for this window.
    public func setAccessibilityTitle(_ title: String) {
      guard !isClosed else { return }
      nativeWindow.setAccessibilityTitle(title)
    }

    /// Sets the accessibility identifier on the standard close button.
    public func setCloseButtonAccessibilityIdentifier(_ identifier: String) {
      guard !isClosed else { return }
      nativeWindow.setCloseButtonAccessibilityIdentifier(identifier)
    }

    /// Updates the window title and replaces the hosted SwiftUI root view in place,
    /// preserving the underlying `contentView` and any attached `NativeAPI.View` listeners.
    public func replaceContent<Content: SwiftUI.View>(title: String, root: Content) {
      guard !isClosed else { return }
      nativeWindow.setTitle(title)
      #if os(macOS) && canImport(AppKit)
        hostingView.rootView = AnyView(root.nativeWindow(nativeWindow))
      #endif
    }

    #if os(macOS) && canImport(AppKit)
      private static func makeHostingView(
        root: AnyView,
        size: NSSize,
        style: ChromeStyle,
        acceptsFirstMouse: Bool
      ) -> NSHostingView<AnyView> {
        switch style {
        case .standard:
          let hosting: NSHostingView<AnyView>
          if acceptsFirstMouse {
            hosting = _FirstMouseHostingView(rootView: root, acceptsFirstMouse: true)
          } else {
            hosting = NSHostingView(rootView: root)
          }
          hosting.frame = NSRect(origin: .zero, size: size)
          hosting.autoresizingMask = [.width, .height]
          return hosting
        case .frameless, .hiddenTitlebar, .compactTitlebar:
          let hosting = FullBleedHostingView(rootView: root, acceptsFirstMouse: acceptsFirstMouse)
          if #available(macOS 13.0, *) {
            hosting.sizingOptions = []
          }
          hosting.frame = NSRect(origin: .zero, size: size)
          hosting.autoresizingMask = [.width, .height]
          return hosting
        }
      }
    #endif
  }
#endif
