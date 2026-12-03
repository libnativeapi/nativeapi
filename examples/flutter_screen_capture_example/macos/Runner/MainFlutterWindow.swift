import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  private var isRegionOverlay = false
  private var savedLevel: NSWindow.Level = .normal
  private var savedCollectionBehavior: NSWindow.CollectionBehavior = []
  private var savedStyleMask: NSWindow.StyleMask = []
  private var savedHasShadow = true
  private var savedFrame: NSRect = .zero
  private var savedAnimationBehavior: NSWindow.AnimationBehavior = .default

  override var canBecomeKey: Bool { true }
  override var canBecomeMain: Bool { true }

  override func constrainFrameRect(_ frameRect: NSRect, to screen: NSScreen?) -> NSRect {
    return isRegionOverlay ? frameRect : super.constrainFrameRect(frameRect, to: screen)
  }

  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    RegisterGeneratedPlugins(registry: flutterViewController)

    let channel = FlutterMethodChannel(
      name: "screen_capture_example/overlay",
      binaryMessenger: flutterViewController.engine.binaryMessenger
    )
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self else {
        result(nil)
        return
      }
      switch call.method {
      case "prepareOverlay":
        guard let args = call.arguments as? [String: Double],
              let x = args["x"],
              let y = args["y"],
              let width = args["width"],
              let height = args["height"] else {
          result(FlutterError(code: "INVALID_ARGS", message: "Missing bounds", details: nil))
          return
        }
        self.prepareRegionOverlay(x: x, y: y, width: width, height: height)
        result(nil)
      case "revealOverlay":
        self.revealRegionOverlay()
        result(nil)
      case "exitOverlay":
        self.exitRegionOverlay()
        result(nil)
      case "hideForCapture":
        self.hideForCapture()
        result(nil)
      case "revealWindow":
        self.revealWindow()
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    super.awakeFromNib()
  }

  private var animationSaved = false

  private func saveAnimationBehavior() {
    if animationSaved { return }
    savedAnimationBehavior = self.animationBehavior
    animationSaved = true
  }

  /// Hides the window instantly. A plain orderOut on a document window plays
  /// AppKit's fade-and-shrink animation, which is visible before the overlay.
  private func hideForCapture() {
    saveAnimationBehavior()
    self.animationBehavior = .none
    CATransaction.begin()
    CATransaction.setDisableActions(true)
    self.alphaValue = 0.0
    self.orderOut(nil)
    CATransaction.commit()
  }

  private func prepareRegionOverlay(x: Double, y: Double, width: Double, height: Double) {
    if !isRegionOverlay {
      savedLevel = self.level
      savedCollectionBehavior = self.collectionBehavior
      savedStyleMask = self.styleMask
      savedHasShadow = self.hasShadow
      savedFrame = self.frame
      saveAnimationBehavior()
    }
    isRegionOverlay = true

    // Convert top-left screen coordinates (origin at primary display top-left)
    // to AppKit bottom-left coordinates.
    let primaryHeight = Double(
      NSScreen.screens.first?.frame.height ?? self.screen?.frame.height ?? CGFloat(height)
    )
    let targetFrame = NSRect(x: x, y: primaryHeight - y - height, width: width, height: height)

    // Disable macOS's native window scale/fade animation and keep alpha at 0
    // until Flutter finishes rendering at the full-screen size.
    self.animationBehavior = .none
    self.alphaValue = 0.0
    self.styleMask = [.borderless]
    self.level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.screenSaverWindow)))
    self.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]
    self.hasShadow = false
    // Order in (still invisible) before resizing so the Flutter view's resize
    // synchronizer produces a frame at the new size.
    self.orderFrontRegardless()
    self.setFrame(targetFrame, display: true, animate: false)
    self.contentView?.layoutSubtreeIfNeeded()
  }

  private func revealRegionOverlay() {
    guard isRegionOverlay else { return }
    CATransaction.begin()
    CATransaction.setDisableActions(true)
    self.alphaValue = 1.0
    self.makeKeyAndOrderFront(nil)
    NSApp.activate(ignoringOtherApps: true)
    CATransaction.commit()
  }

  private func exitRegionOverlay() {
    guard isRegionOverlay else { return }
    isRegionOverlay = false
    // Stay invisible while shrinking back; Dart reveals with "revealWindow"
    // once the view has rendered at the restored size.
    self.alphaValue = 0.0
    self.level = savedLevel
    self.collectionBehavior = savedCollectionBehavior
    self.styleMask = savedStyleMask
    self.hasShadow = savedHasShadow
    self.setFrame(savedFrame, display: true, animate: false)
    self.contentView?.layoutSubtreeIfNeeded()
  }

  private func revealWindow() {
    CATransaction.begin()
    CATransaction.setDisableActions(true)
    self.alphaValue = 1.0
    self.makeKeyAndOrderFront(nil)
    CATransaction.commit()
    if animationSaved {
      self.animationBehavior = savedAnimationBehavior
      animationSaved = false
    }
  }
}
