#if canImport(Darwin) && canImport(SwiftUI) && !NATIVEAPI_EXCLUDE_WINDOW
  import SwiftUI
  #if canImport(AppKit)
    import AppKit
  #endif

  // MARK: - NativeOverlayConfiguration

  /// Configuration for a non-activating floating `NativeOverlay` hosting SwiftUI content.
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

  // MARK: - NativeOverlay

  /// Hosts SwiftUI content inside a non-activating floating `NativeAPI.Window`
  /// attached to a parent window or another `NativeOverlay`.
  ///
  /// - Preserves focus on the parent/editor window when shown (`showInactive()`).
  /// - Supports both mouse-passthrough tooltips (`ignoresMouseEvents: true`) and
  ///   interactive popovers/lists (`ignoresMouseEvents: false`).
  /// - Supports nested overlays (`presentChild`) with per-layer closing and
  ///   automatic cascading teardown when a parent overlay or parent window closes.
  /// - Coordinates inactive-window hover tracking with `View.setInactiveHoverEnabled`.
  @MainActor
  public final class NativeOverlay {
    /// The underlying floating `NativeAPI.Window`, or `nil` once closed.
    public private(set) var window: NativeAPI.Window?

    /// Whether the overlay is currently open.
    public private(set) var isPresented: Bool = false

    /// The current configuration applied to the overlay window.
    public private(set) var configuration: NativeOverlayConfiguration

    /// Parent overlay if this overlay was presented via `presentChild`.
    public private(set) weak var parentOverlay: NativeOverlay?

    /// Active nested child overlays attached to this overlay.
    public private(set) var childOverlays: [NativeOverlay] = []

    fileprivate var parentWindow: NativeAPI.Window?
    private var parentWindowListenerId: ListenerId?
    private var overlayWindowListenerId: ListenerId?
    private var onClose: (() -> Void)?

    #if os(macOS) && canImport(AppKit)
      private var hostingView: NSHostingView<AnyView>?
      private var parentCloseObserver: NSObjectProtocol?
      private var overlayCloseObserver: NSObjectProtocol?
    #endif

    private init(configuration: NativeOverlayConfiguration, onClose: (() -> Void)?) {
      self.configuration = configuration
      self.onClose = onClose
    }

    deinit {
      if let window {
        let parent = parentWindow
        let parentID = parentWindowListenerId
        let windowID = overlayWindowListenerId
        let children = childOverlays
        Task { @MainActor in
          for child in children.reversed() { child.close() }
          if let parentID { _ = parent?.removeListener(parentID) }
          if let windowID { _ = window.removeListener(windowID) }
          NativeOverlay.releaseWindow(window)
        }
      }
      #if os(macOS) && canImport(AppKit)
        if let observer = parentCloseObserver {
          NotificationCenter.default.removeObserver(observer)
        }
        if let observer = overlayCloseObserver {
          NotificationCenter.default.removeObserver(observer)
        }
      #endif
    }

    /// Presents a non-activating floating overlay attached to `parent`.
    /// Retain the result while the overlay is visible and call `close()` to dismiss it.
    /// Returns `nil` if the platform cannot create or host the overlay window.
    public static func present<Content: SwiftUI.View>(
      parent: NativeAPI.Window,
      configuration: NativeOverlayConfiguration,
      onClose: (() -> Void)? = nil,
      @SwiftUI.ViewBuilder content: () -> Content
    ) -> NativeOverlay? {
      #if os(macOS) && canImport(AppKit)
        guard let parentRaw = parent.nativeObject else { return nil }
        let nsParent = Unmanaged<NSWindow>.fromOpaque(parentRaw).takeUnretainedValue()

        guard let overlayWindow = NativeAPI.Window.create(),
              let overlayRaw = overlayWindow.nativeObject
        else {
          return nil
        }

        let nsOverlay = Unmanaged<NSWindow>.fromOpaque(overlayRaw).takeUnretainedValue()
        nsOverlay.isReleasedWhenClosed = false

        let overlay = NativeOverlay(configuration: configuration, onClose: onClose)
        overlay.window = overlayWindow
        overlay.parentWindow = parent

        // Configure window geometry and non-activating overlay properties.
        _ = overlayWindow.setFrameless(true)
        overlayWindow.setNonActivating(true)
        overlay.applyConfiguration(configuration, to: overlayWindow)
        guard overlayWindow.setParentWindow(parent) else {
          overlay.window = nil
          releaseWindow(overlayWindow)
          return nil
        }

        // Attach SwiftUI content via NSHostingView.
        let rootView = AnyView(content().nativeWindow(overlayWindow))
        let hostingView = NSHostingView(rootView: rootView)
        hostingView.frame = NSRect(origin: .zero, size: nsOverlay.contentLayoutRect.size)
        hostingView.autoresizingMask = [.width, .height]
        nsOverlay.contentView = hostingView
        overlay.hostingView = hostingView

        #if !NATIVEAPI_EXCLUDE_VIEW
          if let contentView = overlayWindow.contentView {
            contentView.setInactiveHoverEnabled(configuration.enablesInactiveHover)
            contentView.dispose()
          }
        #endif

        // Observe parent window closure (both NativeAPI listener and AppKit notification).
        overlay.parentWindowListenerId = parent.addListener { [weak overlay] event in
          if case .closed = event {
            overlay?.closeFromNotification()
          }
        }
        overlay.parentCloseObserver = NotificationCenter.default.addObserver(
          forName: NSWindow.willCloseNotification,
          object: nsParent,
          queue: nil
        ) { [weak overlay] _ in
          overlay?.closeFromNotification()
        }

        // Observe overlay dismiss / close events.
        overlay.overlayWindowListenerId = overlayWindow.addListener { [weak overlay] event in
          switch event {
          case .dismissRequested:
            overlay?.closeFromNotification()
          case .closed:
            overlay?.closeFromNotification(alreadyClosing: true)
          default:
            break
          }
        }
        overlay.overlayCloseObserver = NotificationCenter.default.addObserver(
          forName: NSWindow.willCloseNotification,
          object: nsOverlay,
          queue: nil
        ) { [weak overlay] _ in
          overlay?.closeFromNotification(alreadyClosing: true)
        }

        overlay.isPresented = true
        overlayWindow.showInactive()
        return overlay
      #else
        return nil
      #endif
    }

    /// Presents a nested floating overlay attached to this overlay.
    /// Closing the child closes only the child; closing this overlay automatically
    /// closes all nested child overlays first.
    @discardableResult
    public func presentChild<Content: SwiftUI.View>(
      configuration: NativeOverlayConfiguration,
      onClose: (() -> Void)? = nil,
      @SwiftUI.ViewBuilder content: () -> Content
    ) -> NativeOverlay? {
      guard isPresented, let selfWindow = window else { return nil }
      guard let child = NativeOverlay.present(
        parent: selfWindow,
        configuration: configuration,
        onClose: onClose,
        content: content
      ) else {
        return nil
      }
      child.parentOverlay = self
      childOverlays.append(child)
      return child
    }

    /// Replaces the hosted SwiftUI content in place without recreating the overlay window.
    public func updateContent<Content: SwiftUI.View>(@SwiftUI.ViewBuilder _ content: () -> Content) {
      #if os(macOS) && canImport(AppKit)
        guard isPresented, let overlayWindow = window, let hostingView else { return }
        hostingView.rootView = AnyView(content().nativeWindow(overlayWindow))
      #endif
    }

    /// Updates the overlay's geometry, level, mouse-passthrough, shadow, or hover configuration.
    public func update(configuration: NativeOverlayConfiguration) {
      guard isPresented, let overlayWindow = window else { return }
      self.configuration = configuration
      applyConfiguration(configuration, to: overlayWindow)
      #if !NATIVEAPI_EXCLUDE_VIEW
        if let contentView = overlayWindow.contentView {
          contentView.setInactiveHoverEnabled(configuration.enablesInactiveHover)
          contentView.dispose()
        }
      #endif
    }

    /// Closes this overlay and all nested child overlays, releasing the hosting view,
    /// native window handle, and all registered listeners. Safe to call multiple times.
    public func close() {
      close(alreadyClosing: false)
    }

    private func close(alreadyClosing: Bool) {
      guard isPresented else { return }
      isPresented = false

      // Close nested child overlays first (inner-to-outer).
      let children = childOverlays
      childOverlays.removeAll()
      for child in children.reversed() {
        child.parentOverlay = nil
        child.close()
      }

      // Detach from parent overlay if nested.
      if let parentOverlay {
        parentOverlay.childOverlays.removeAll { $0 === self }
        self.parentOverlay = nil
      }

      // Remove native listeners.
      if let listenerId = parentWindowListenerId {
        _ = parentWindow?.removeListener(listenerId)
        parentWindowListenerId = nil
      }
      if let listenerId = overlayWindowListenerId {
        _ = window?.removeListener(listenerId)
        overlayWindowListenerId = nil
      }
      parentWindow = nil

      #if os(macOS) && canImport(AppKit)
        if let observer = parentCloseObserver {
          NotificationCenter.default.removeObserver(observer)
          parentCloseObserver = nil
        }
        if let observer = overlayCloseObserver {
          NotificationCenter.default.removeObserver(observer)
          overlayCloseObserver = nil
        }

        hostingView = nil
      #endif

      if let overlayWindow = window {
        window = nil
        Self.releaseWindow(overlayWindow, alreadyClosing: alreadyClosing)
      }

      let callback = onClose
      onClose = nil
      callback?()
    }

    private static func releaseWindow(_ window: NativeAPI.Window, alreadyClosing: Bool = false) {
      _ = window.setParentWindow(nil)
      #if os(macOS) && canImport(AppKit)
        if let raw = window.nativeObject {
          let panel = Unmanaged<NSWindow>.fromOpaque(raw).takeUnretainedValue()
          panel.contentView = nil
          // The overlay owns a borderless panel. performClose: requires a close
          // button and can leave the panel visible after its parent detaches.
          if !alreadyClosing { panel.close() }
        }
      #endif
      window.dispose()
    }

    private func applyConfiguration(
      _ config: NativeOverlayConfiguration,
      to overlayWindow: NativeAPI.Window
    ) {
      overlayWindow.setFocusable(config.isFocusable)
      _ = overlayWindow.setLevel(config.level)
      overlayWindow.setHasShadow(config.hasShadow)
      overlayWindow.setBackgroundColor(config.backgroundColor)
      overlayWindow.setBounds(config.frame)
      _ = overlayWindow.setIgnoreMouseEvents(
        config.ignoresMouseEvents,
        forward: config.forwardsMouseMoveWhenIgnoring
      )
      _ = overlayWindow.setLightDismiss(config.lightDismiss)
    }

    private nonisolated func closeFromNotification(alreadyClosing: Bool = false) {
      if Thread.isMainThread {
        MainActor.assumeIsolated {
          self.close(alreadyClosing: alreadyClosing)
        }
      } else {
        DispatchQueue.main.async {
          self.close(alreadyClosing: alreadyClosing)
        }
      }
    }
  }

  // MARK: - SwiftUI Modifier

  @MainActor
  private final class _NativeOverlayHolder: ObservableObject {
    var overlay: NativeOverlay?

    func sync<Content: SwiftUI.View>(
      isPresented: Bool,
      parent: NativeAPI.Window?,
      configuration: NativeOverlayConfiguration,
      onDismiss: @escaping () -> Void,
      content: () -> Content
    ) {
      guard isPresented, let parent else {
        teardown()
        return
      }
      if let existing = overlay, existing.isPresented {
        guard existing.parentWindow === parent else {
          teardown()
          return
        }
        existing.update(configuration: configuration)
        existing.updateContent(content)
      } else {
        overlay = NativeOverlay.present(
          parent: parent,
          configuration: configuration,
          onClose: onDismiss,
          content: content
        )
      }
    }

    func teardown() {
      overlay?.close()
      overlay = nil
    }
  }

  private struct _NativeOverlayModifier<OverlayContent: SwiftUI.View>: ViewModifier {
    @Binding var isPresented: Bool
    let configuration: NativeOverlayConfiguration
    let onClose: (() -> Void)?
    let overlayContent: () -> OverlayContent

    @StateObject private var anchor = HostWindowAnchor()
    @StateObject private var holder = _NativeOverlayHolder()

    func body(content: Content) -> some SwiftUI.View {
      content
        .nativeWindowAnchor(anchor)
        .onAppear { syncOverlay() }
        .onChange(of: isPresented) { _ in syncOverlay() }
        .onChange(of: configuration) { _ in syncOverlay() }
        .onReceive(anchor.objectWillChange) { _ in syncOverlay() }
        .onDisappear {
          holder.teardown()
        }
    }

    private func syncOverlay() {
      holder.sync(
        isPresented: isPresented,
        parent: anchor.window,
        configuration: configuration,
        onDismiss: { [binding = $isPresented, onClose] in
          if binding.wrappedValue { binding.wrappedValue = false }
          onClose?()
        },
        content: overlayContent
      )
    }
  }

  extension SwiftUI.View {
    /// Presents a non-activating floating overlay attached to this view's owning
    /// `NativeAPI.Window`. Automatically closes and releases resources when
    /// `isPresented` becomes `false`, this anchor view disappears, or the owning
    /// window closes.
    public func nativeOverlay<OverlayContent: SwiftUI.View>(
      isPresented: Binding<Bool>,
      configuration: NativeOverlayConfiguration,
      onClose: (() -> Void)? = nil,
      @SwiftUI.ViewBuilder content: @escaping () -> OverlayContent
    ) -> some SwiftUI.View {
      modifier(
        _NativeOverlayModifier(
          isPresented: isPresented,
          configuration: configuration,
          onClose: onClose,
          overlayContent: content
        )
      )
    }
  }
#endif
