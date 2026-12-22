#if canImport(Darwin) && canImport(SwiftUI) && !NATIVEAPI_EXCLUDE_WINDOW
  import SwiftUI
  #if canImport(AppKit)
    import AppKit
  #endif

  // MARK: - Window Coordinate Convenience

  extension NativeAPI.Window {
    /// Converts a client-space rectangle (top-left origin relative to the window's
    /// content area, in logical points) to screen coordinates using `clientToScreen(_:)`.
    public func clientToScreen(_ clientRect: Rectangle) -> Rectangle {
      let origin = clientToScreen(Point(x: clientRect.x, y: clientRect.y))
      return Rectangle(
        x: origin.x,
        y: origin.y,
        width: clientRect.width,
        height: clientRect.height
      )
    }
  }

  // MARK: - Environment Support

  private struct NativeWindowEnvironmentKey: EnvironmentKey {
    static let defaultValue: NativeAPI.Window? = nil
  }

  extension EnvironmentValues {
    /// The `NativeAPI.Window` that owns the current SwiftUI view hierarchy, or `nil`
    /// when unmounted, closed, or not resolved/injected. Never falls back to the
    /// primary or current application window.
    public var nativeWindow: NativeAPI.Window? {
      get { self[NativeWindowEnvironmentKey.self] }
      set { self[NativeWindowEnvironmentKey.self] = newValue }
    }
  }

  // MARK: - HostWindowAnchor

  /// Tracks the owning `NativeAPI.Window` for a mounted SwiftUI view and converts
  /// view-local anchor geometry into screen coordinates via `Window.clientToScreen`.
  ///
  /// When the view is unmounted or its owning window closes, `window` becomes `nil`
  /// and coordinate conversion returns `nil` — it never falls back to
  /// `WindowManager.shared.getCurrent()` or `Application.shared.getPrimaryWindow()`.
  @MainActor
  public final class HostWindowAnchor: ObservableObject {
    /// The owning `NativeAPI.Window`, or `nil` when unmounted or closed.
    public private(set) var window: NativeAPI.Window?

    /// Whether the anchored SwiftUI view currently belongs to a live, open window.
    public var isAvailable: Bool {
      window != nil
    }

    #if os(macOS) && canImport(AppKit)
      fileprivate weak var probeView: _HostWindowProbeNSView?
      private weak var trackedNSWindow: NSWindow?
      private weak var closedNSWindow: NSWindow?
      private var windowCloseObserver: NSObjectProtocol?
    #endif

    private var onChangeHandlers: [UUID: (NativeAPI.Window?) -> Void] = [:]

    public init() {}

    deinit {
      #if os(macOS) && canImport(AppKit)
        if let observer = windowCloseObserver {
          NotificationCenter.default.removeObserver(observer)
        }
      #endif
    }

    @discardableResult
    fileprivate func addChangeHandler(_ handler: @escaping (NativeAPI.Window?) -> Void) -> UUID {
      let id = UUID()
      onChangeHandlers[id] = handler
      return id
    }

    fileprivate func removeChangeHandler(_ id: UUID) {
      onChangeHandlers.removeValue(forKey: id)
    }

    /// Converts a view-local rectangle (top-left origin, in logical points) into
    /// window client coordinates (top-left origin relative to the window's content area).
    /// Pass `nil` to use the anchored view's own bounds.
    public func clientRect(for localRect: Rectangle? = nil) -> Rectangle? {
      #if os(macOS) && canImport(AppKit)
        guard
          let probe = probeView,
          let nsWindow = probe.window,
          nsWindow === trackedNSWindow,
          window != nil,
          let contentView = nsWindow.contentView
        else {
          return nil
        }
        let targetRect: CGRect
        if let localRect {
          targetRect = CGRect(
            x: localRect.x,
            y: localRect.y,
            width: localRect.width,
            height: localRect.height
          )
        } else {
          targetRect = CGRect(origin: .zero, size: probe.bounds.size)
        }
        let rectInContent = probe.convert(targetRect, to: contentView)
        let clientX = Double(rectInContent.minX)
        let clientY: Double
        if contentView.isFlipped {
          clientY = Double(rectInContent.minY)
        } else {
          clientY = Double(contentView.bounds.height - rectInContent.maxY)
        }
        return Rectangle(
          x: clientX,
          y: clientY,
          width: Double(rectInContent.width),
          height: Double(rectInContent.height)
        )
      #else
        return nil
      #endif
    }

    /// Converts a view-local rectangle (top-left origin, in logical points) into
    /// screen coordinates via `Window.clientToScreen(_:)`.
    /// Pass `nil` to convert the anchored view's own bounds.
    /// Returns `nil` when the view is unmounted or its owning window has closed.
    public func screenRect(for localRect: Rectangle? = nil) -> Rectangle? {
      guard let window, let client = clientRect(for: localRect) else {
        return nil
      }
      return window.clientToScreen(client)
    }

    /// Converts a view-local `CGRect` (top-left origin, in logical points) into
    /// screen coordinates via `Window.clientToScreen(_:)`.
    public func screenRect(for localRect: CGRect) -> Rectangle? {
      screenRect(
        for: Rectangle(
          x: Double(localRect.origin.x),
          y: Double(localRect.origin.y),
          width: Double(localRect.size.width),
          height: Double(localRect.size.height)
        )
      )
    }

    /// Converts a view-local point (top-left origin, in logical points) into
    /// screen coordinates via `Window.clientToScreen(_:)`.
    /// Returns `nil` when the view is unmounted or its owning window has closed.
    public func screenPoint(for localPoint: Point) -> Point? {
      guard let rect = screenRect(for: Rectangle(x: localPoint.x, y: localPoint.y, width: 0, height: 0)) else {
        return nil
      }
      return Point(x: rect.x, y: rect.y)
    }

    /// Converts a view-local `CGPoint` (top-left origin, in logical points) into
    /// screen coordinates via `Window.clientToScreen(_:)`.
    public func screenPoint(for localPoint: CGPoint) -> Point? {
      screenPoint(for: Point(x: Double(localPoint.x), y: Double(localPoint.y)))
    }

    #if os(macOS) && canImport(AppKit)
      fileprivate func attach(probe: _HostWindowProbeNSView) {
        probeView = probe
        updateOwningNSWindow(probe.window)
      }

      fileprivate func detach(probe: _HostWindowProbeNSView) {
        guard probeView === probe else { return }
        probeView = nil
        updateOwningNSWindow(nil)
      }

      fileprivate func updateOwningNSWindow(_ nsWindow: NSWindow?) {
        // A retained NSHostingView can receive updates after willClose, while
        // probe.window still points to the closed NSWindow.
        if let nsWindow, nsWindow === closedNSWindow { return }
        if nsWindow === trackedNSWindow && (nsWindow != nil || window == nil) { return }

        if let observer = windowCloseObserver {
          NotificationCenter.default.removeObserver(observer)
          windowCloseObserver = nil
        }

        trackedNSWindow = nsWindow

        if let nsWindow {
          let pointer = Unmanaged.passUnretained(nsWindow).toOpaque()
          let wrapped = NativeAPI.Window.createWithNativeWindow(pointer)
          window = wrapped
          windowCloseObserver = NotificationCenter.default.addObserver(
            forName: NSWindow.willCloseNotification,
            object: nsWindow,
            queue: nil
          ) { [weak self, weak nsWindow] _ in
            guard let self else { return }
            let handleClose = { @MainActor [weak self, weak nsWindow] in
              guard let self, self.trackedNSWindow === nsWindow else { return }
              self.closedNSWindow = nsWindow
              self.updateOwningNSWindow(nil)
            }
            if Thread.isMainThread {
              MainActor.assumeIsolated {
                handleClose()
              }
            } else {
              DispatchQueue.main.async {
                handleClose()
              }
            }
          }
        } else {
          window = nil
        }

        // Listeners may still need the previous wrapper to unsubscribe during
        // teardown. Let its last owner release it.
        let current = window
        DispatchQueue.main.async { [weak self] in
          self?.objectWillChange.send()
        }
        for handler in onChangeHandlers.values {
          handler(current)
        }
      }
    #endif
  }

  // MARK: - macOS Probe View

  #if os(macOS) && canImport(AppKit)
    @MainActor
    final class _HostWindowProbeNSView: NSView {
      weak var anchor: HostWindowAnchor?

      override var isFlipped: Bool { true }

      override func hitTest(_ point: NSPoint) -> NSView? {
        nil
      }

      override func viewDidMoveToWindow() {
        super.viewDidMoveToWindow()
        anchor?.attach(probe: self)
      }

    }

    private struct _HostWindowProbeRepresentable: NSViewRepresentable {
      let anchor: HostWindowAnchor

      func makeNSView(context: Context) -> _HostWindowProbeNSView {
        let view = _HostWindowProbeNSView(frame: .zero)
        view.anchor = anchor
        return view
      }

      func updateNSView(_ nsView: _HostWindowProbeNSView, context: Context) {
        if nsView.anchor !== anchor {
          nsView.anchor?.detach(probe: nsView)
          nsView.anchor = anchor
        }
        anchor.attach(probe: nsView)
      }

      static func dismantleNSView(_ nsView: _HostWindowProbeNSView, coordinator: ()) {
        nsView.anchor?.detach(probe: nsView)
        nsView.anchor = nil
      }
    }
  #endif

  // MARK: - SwiftUI Modifiers

  private struct _NativeWindowAnchorModifier: ViewModifier {
    @ObservedObject var anchor: HostWindowAnchor

    func body(content: Content) -> some SwiftUI.View {
      #if os(macOS) && canImport(AppKit)
        content.background(
          _HostWindowProbeRepresentable(anchor: anchor)
            .allowsHitTesting(false)
        )
      #else
        content
      #endif
    }
  }

  private struct _OnNativeWindowChangeModifier: ViewModifier {
    @StateObject private var anchor = HostWindowAnchor()
    @State private var handlerId: UUID?
    let onChange: (NativeAPI.Window?) -> Void

    func body(content: Content) -> some SwiftUI.View {
      content
        .modifier(_NativeWindowAnchorModifier(anchor: anchor))
        .onAppear {
          if handlerId == nil {
            handlerId = anchor.addChangeHandler(onChange)
          }
          onChange(anchor.window)
        }
        .onDisappear {
          if let id = handlerId {
            anchor.removeChangeHandler(id)
            handlerId = nil
          }
          onChange(nil)
        }
    }
  }

  private struct _ResolveNativeWindowModifier: ViewModifier {
    @StateObject private var anchor = HostWindowAnchor()

    func body(content: Content) -> some SwiftUI.View {
      content
        .modifier(_NativeWindowAnchorModifier(anchor: anchor))
        .environment(\.nativeWindow, anchor.window)
    }
  }

  extension SwiftUI.View {
    /// Injects an explicit `NativeAPI.Window` into the SwiftUI environment
    /// (for scene-level window injection).
    public func nativeWindow(_ window: NativeAPI.Window?) -> some SwiftUI.View {
      environment(\.nativeWindow, window)
    }

    /// Attaches a `HostWindowAnchor` to this view so callers can query the owning
    /// `NativeAPI.Window` and convert view-local rects via `Window.clientToScreen`.
    public func nativeWindowAnchor(_ anchor: HostWindowAnchor) -> some SwiftUI.View {
      modifier(_NativeWindowAnchorModifier(anchor: anchor))
    }

    /// Observes the owning `NativeAPI.Window` of this view across mount, window
    /// moves, and window close. Reports `nil` when unmounted or closed without
    /// falling back to the primary or current window.
    public func onNativeWindowChange(
      _ onChange: @escaping (NativeAPI.Window?) -> Void
    ) -> some SwiftUI.View {
      modifier(_OnNativeWindowChangeModifier(onChange: onChange))
    }

    /// Automatically resolves this view's owning `NativeAPI.Window` and publishes
    /// it into `EnvironmentValues.nativeWindow` for descendant views.
    public func resolveNativeWindow() -> some SwiftUI.View {
      modifier(_ResolveNativeWindowModifier())
    }
  }
#endif
