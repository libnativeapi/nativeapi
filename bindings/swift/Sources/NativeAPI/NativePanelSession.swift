#if !NATIVEAPI_EXCLUDE_WINDOW && !NATIVEAPI_EXCLUDE_DISPLAY_MANAGER && !NATIVEAPI_EXCLUDE_POSITIONING_STRATEGY
  /// Toolkit-neutral floating panel presentation state machine.
  ///
  /// Manages anchored popup layout and work-area clamping, parent window event
  /// subscriptions, provisional zero-opacity sizing, optional modal shield and
  /// keyboard blocking, light-dismiss wiring, fallback on presentation failure,
  /// and deterministic reentrancy-safe teardown.
  @MainActor
  public final class NativePanelSession<Overlay: AnyObject, Content> {
    /// Platform- and UI-toolkit-specific operations required by `NativePanelSession`.
    public struct Adapter {
      public var presentShield: (Window, NativeOverlayConfiguration, @escaping () -> Void) -> Overlay?
      public var presentPanel: (Window, NativeOverlayConfiguration, Content, @escaping () -> Void) -> Overlay?
      public var updateContent: (Overlay, Content) -> Void
      public var configuration: (Overlay) -> NativeOverlayConfiguration
      public var updateConfiguration: (Overlay, NativeOverlayConfiguration) -> Void
      public var window: (Overlay) -> Window?
      public var isPresented: (Overlay) -> Bool
      public var close: (Overlay) -> Void
      public var startModalKeyBlocking: (Window) -> Void
      public var stopModalKeyBlocking: () -> Void

      public init(
        presentShield: @escaping (Window, NativeOverlayConfiguration, @escaping () -> Void) -> Overlay?,
        presentPanel: @escaping (Window, NativeOverlayConfiguration, Content, @escaping () -> Void) -> Overlay?,
        updateContent: @escaping (Overlay, Content) -> Void,
        configuration: @escaping (Overlay) -> NativeOverlayConfiguration,
        updateConfiguration: @escaping (Overlay, NativeOverlayConfiguration) -> Void,
        window: @escaping (Overlay) -> Window?,
        isPresented: @escaping (Overlay) -> Bool,
        close: @escaping (Overlay) -> Void,
        startModalKeyBlocking: @escaping (Window) -> Void = { _ in },
        stopModalKeyBlocking: @escaping () -> Void = {}
      ) {
        self.presentShield = presentShield
        self.presentPanel = presentPanel
        self.updateContent = updateContent
        self.configuration = configuration
        self.updateConfiguration = updateConfiguration
        self.window = window
        self.isPresented = isPresented
        self.close = close
        self.startModalKeyBlocking = startModalKeyBlocking
        self.stopModalKeyBlocking = stopModalKeyBlocking
      }
    }

    private let adapter: Adapter
    private var overlay: Overlay?
    private var shield: Overlay?
    private var parent: Window?
    private var listener: ListenerId?
    private var size: Size = Size(width: 0, height: 0)
    private var layout: ((Size) -> Rectangle)?
    private var dismiss: (() -> Void)?
    private var isClosing = false

    /// Whether the panel overlay is currently presented.
    public var isPresented: Bool {
      guard let overlay else { return false }
      return adapter.isPresented(overlay)
    }

    public init(adapter: Adapter) {
      self.adapter = adapter
    }

    /// Presents or updates the floating panel anchored to `anchor` in `parent`'s client coordinates.
    public func update(
      parent: Window,
      anchor: Rectangle,
      placement: Placement,
      gap: Double,
      inset: Double,
      tooltip: Bool,
      modal: Bool,
      dismiss: @escaping () -> Void,
      fallback: () -> Void,
      content: Content
    ) {
      if self.parent?.id != parent.id || modal != (shield != nil) {
        close()
      }
      self.dismiss = dismiss
      self.parent = parent
      layout = { size in
        let rect = parent.clientRectToScreen(anchor)
        let area = tooltip ? parent.contentBounds : Self.workArea(for: rect, parent: parent)
        let result = PositioningStrategy.computeAnchoredPopupLayout(
          rect,
          popupSize: size,
          preferredPlacement: placement,
          workArea: area,
          margin: 0,
          gap: gap
        )
        return Rectangle(
          x: result.bounds.x - inset,
          y: result.bounds.y - inset,
          width: size.width + 2 * inset,
          height: size.height + 2 * inset
        )
      }

      if let overlay {
        adapter.updateContent(overlay, content)
        place()
        return
      }

      // Modal panels intercept presses and scrolling over the underlying window.
      if modal {
        guard let shield = adapter.presentShield(
          parent,
          NativeOverlayConfiguration(frame: parent.contentBounds, hasShadow: false),
          dismiss
        ) else {
          close()
          fallback()
          return
        }
        self.shield = shield
        adapter.startModalKeyBlocking(parent)
      }

      let origin = parent.clientRectToScreen(anchor)
      let config = NativeOverlayConfiguration(
        frame: Rectangle(x: origin.x, y: origin.y, width: 1, height: 1),
        ignoresMouseEvents: tooltip,
        isFocusable: !tooltip && !modal,
        hasShadow: false,
        enablesInactiveHover: !tooltip,
        lightDismiss: !tooltip
      )
      let panelParent = shield.flatMap { adapter.window($0) } ?? parent
      overlay = adapter.presentPanel(
        panelParent,
        config,
        content
      ) { [weak self] in
        self?.didClose()
      }
      guard let overlay else {
        close()
        fallback()
        return
      }
      // Keep the provisional frame invisible until the hosted content is measured.
      adapter.window(overlay)?.setOpacity(0)
      listener = parent.addListener { [weak self] event in
        switch event {
        case .moved, .resized, .scaleFactorChanged:
          self?.place()
        case .closed:
          self?.didClose()
        default:
          break
        }
      }
      place()
    }

    /// Updates the measured content size and schedules repositioning.
    public func updateMeasuredSize(_ measured: Size) {
      let next = Size(
        width: measured.width.rounded(.up),
        height: measured.height.rounded(.up)
      )
      guard size.width != next.width || size.height != next.height else { return }
      size = next
      Task { @MainActor [weak self] in
        self?.place()
      }
    }

    /// Recomputes and applies shield and panel frames, revealing the panel once measured.
    public func place() {
      guard let overlay, let layout, size.width > 0, size.height > 0 else { return }
      if let shield, let parent {
        var config = adapter.configuration(shield)
        config.frame = parent.contentBounds
        if config != adapter.configuration(shield) {
          adapter.updateConfiguration(shield, config)
        }
      }
      var config = adapter.configuration(overlay)
      config.frame = layout(size)
      if config != adapter.configuration(overlay) {
        adapter.updateConfiguration(overlay, config)
      }
      if let window = adapter.window(overlay), window.opacity == 0 {
        window.setOpacity(1)
      }
    }

    /// Returns the display work area containing the center of `rect`, falling back to `parent.contentBounds`.
    public static func workArea(for rect: Rectangle, parent: Window) -> Rectangle {
      let x = rect.x + rect.width / 2
      let y = rect.y + rect.height / 2
      return DisplayManager.shared.getAll().first { display in
        let p = display.position
        let s = display.size
        return x >= p.x && x < p.x + s.width && y >= p.y && y < p.y + s.height
      }?.workArea ?? parent.contentBounds
    }

    private func didClose() {
      let notify = dismiss
      close()
      notify?()
    }

    /// Tears down overlays, parent event listeners, and modal key blocking.
    /// Safe to call multiple times or reentrantly during close callbacks.
    public func close() {
      guard !isClosing else { return }
      isClosing = true
      defer { isClosing = false }

      dismiss = nil
      adapter.stopModalKeyBlocking()
      if let listener { _ = parent?.removeListener(listener) }
      listener = nil
      parent = nil
      layout = nil
      size = Size(width: 0, height: 0)

      let panel = overlay
      overlay = nil
      if let panel { adapter.close(panel) }

      let currentShield = shield
      shield = nil
      if let currentShield { adapter.close(currentShield) }
    }
  }
#endif
