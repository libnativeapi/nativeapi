#if !NATIVEAPI_EXCLUDE_MENU

/// Owns a single popup menu lifecycle, including item listeners, retained
/// images, deferred open, tracking timer, cancellation, keepalive, one-shot
/// selection, and global active tracking count.
///
/// NativeAPI opens menus synchronously on Windows and asynchronously on
/// macOS/Linux.
@MainActor
public final class NativeMenuTrackingSession {
  /// Render artwork only when the native popup backend displays item icons.
  /// GTK 4 builds a text-only GMenuModel. GTK 3 uses image widgets.
  public static var supportsItemIcons: Bool {
    #if canImport(CGTK4)
      return false
    #else
      return true
    #endif
  }

  public let menu: Menu?
  private static var trackingCount = 0
  public static var isTracking: Bool { trackingCount > 0 }

  private var listeners: [(MenuItem, ListenerId)] = []
  private var images: [Image] = []
  private var menuListener: ListenerId?
  private var keepAlive: NativeMenuTrackingSession?
  public private(set) var opened = false
  private var finished = false
  private var timer: RunLoopTimer?
  private var requestedOpen = false
  public private(set) var cancelled = false
  public private(set) var selected = false
  public private(set) var tracking = false
  public var didClose: () -> Void = {}
  public var whileTracking: (() -> Void)?

  public init(menu: Menu? = Menu.create()) {
    self.menu = menu
    guard let menu else { return }
    menuListener = menu.addListener { [weak self] event in
      guard let self else { return }
      switch event {
      case .opened:
        self.opened = true
        // A synchronous backend can still be inside the opening timer's
        // callback. Use a separate timer for its nested tracking loop.
        if self.whileTracking != nil {
          self.timer = RunLoopTimer(milliseconds: 16) { [weak self] in
            guard let self, !self.cancelled, !self.finished else { return }
            self.whileTracking?()
          }
        }
      case .closed:
        self.finish()
      default:
        break
      }
    }
  }

  /// Sets an icon on `item` and retains the image for the lifetime of this session.
  public func setIcon(_ image: Image?, on item: MenuItem) {
    if let image {
      images.append(image)
    }
    item.setIcon(image)
  }

  /// Registers a one-shot `.itemClicked` listener on `item` that ignores
  /// clicks after cancellation, prior selection, or session completion.
  public func addSelectionListener(to item: MenuItem, action: @escaping () -> Void) {
    addItemListener(to: item) { [weak self] event in
      guard case .itemClicked = event, let self,
        !self.cancelled, !self.selected, !self.finished
      else { return }
      self.selected = true
      action()
    }
  }

  private func addItemListener(
    to item: MenuItem,
    _ callback: @escaping (MenuEvent) -> Void
  ) {
    let listener = item.addListener(callback)
    listeners.append((item, listener))
  }

  #if !NATIVEAPI_EXCLUDE_WINDOW
  /// Computes the window-relative positioning strategy and placement for a popup
  /// anchored to `anchorRect` (in client coordinates) or an optional click `point`
  /// relative to `anchorRect`'s origin.
  public static func anchorPosition(
    in window: Window,
    anchorRect: Rectangle,
    placement: Placement = .bottomStart,
    gap: Double = 0,
    point: Point? = nil
  ) -> (strategy: PositioningStrategy?, placement: Placement) {
    // GTK needs an owning window and client coordinates.
    let location: Point
    let resolvedPlacement: Placement
    if let point {
      location = Point(x: anchorRect.x + point.x, y: anchorRect.y + point.y)
      resolvedPlacement = .bottomStart
    } else {
      let minX = anchorRect.x
      let midX = anchorRect.x + anchorRect.width / 2
      let maxX = anchorRect.x + anchorRect.width
      let minY = anchorRect.y
      let midY = anchorRect.y + anchorRect.height / 2
      let maxY = anchorRect.y + anchorRect.height
      switch placement {
      case .bottomStart: location = Point(x: minX, y: maxY)
      case .bottom: location = Point(x: midX, y: maxY)
      case .bottomEnd: location = Point(x: maxX, y: maxY)
      case .topStart: location = Point(x: minX, y: minY - gap)
      case .top: location = Point(x: midX, y: minY - gap)
      case .topEnd: location = Point(x: maxX, y: minY - gap)
      case .leftStart: location = Point(x: minX - gap, y: minY)
      case .left: location = Point(x: minX - gap, y: midY)
      case .leftEnd: location = Point(x: minX - gap, y: maxY)
      case .rightStart: location = Point(x: maxX + gap, y: minY)
      case .right: location = Point(x: maxX + gap, y: midY)
      case .rightEnd: location = Point(x: maxX + gap, y: maxY)
      }
      resolvedPlacement = placement
    }
    return (.relativeWithWindowAndOffset(window, offset: location), resolvedPlacement)
  }
  #endif

  public func present(strategy: PositioningStrategy?, placement: Placement) {
    guard !cancelled, !finished, !tracking else { return }
    guard let menu, menu.itemCount > 0, let strategy else {
      finish()
      return
    }
    tracking = true
    Self.trackingCount += 1
    keepAlive = self
    #if canImport(CGTK4)
    // GtkPopover is non-blocking. Request its map in the current input
    // event, before other queued layout work or a low-priority timer.
    requestedOpen = true
    if !menu.open(strategy, placement: placement) { finish() }
    return
    #else
    // Leave the caller's layout/update pass before entering a backend's native tracking loop.
    timer = RunLoopTimer(milliseconds: 1) { [weak self] in
      guard let self, !self.finished, !self.cancelled else { return }
      self.timer?.invalidate()
      self.timer = nil
      self.requestedOpen = true
      if !menu.open(strategy, placement: placement) { self.finish() }
    }
    #endif
  }

  public func cancel() {
    guard !finished else { return }
    cancelled = true
    if requestedOpen { _ = menu?.close() }
    if !opened { finish() }
  }

  private func finish() {
    guard !finished else { return }
    finished = true
    if tracking { Self.trackingCount -= 1 }
    tracking = false
    timer?.invalidate()
    timer = nil
    whileTracking = nil
    let onClose = didClose
    didClose = {}
    onClose()
    keepAlive = nil
  }

  deinit {
    if let menuListener { _ = menu?.removeListener(menuListener) }
    for (item, listener) in listeners { _ = item.removeListener(listener) }
  }
}

#endif
