import CNativeAPI

/// A repeating timer driven directly by the platform's native UI message loop.
///
/// Unlike `DispatchQueue.main.asyncAfter`, `RunLoopTimer` continues firing
/// while a synchronous popup menu or modal tracking loop is active.
@MainActor
public final class RunLoopTimer {
  private final class Box {
    let action: @MainActor () -> Void
    init(_ action: @escaping @MainActor () -> Void) {
      self.action = action
    }
  }

  #if !NATIVEAPI_EXCLUDE_TIMER && (os(macOS) || os(iOS) || os(Linux))
  private struct UncheckedTimerBox: @unchecked Sendable {
    let timer: Timer
    let listenerId: ListenerId
  }

  private var nativeTimer: Timer?
  private var nativeTimerListenerId: ListenerId = 0
  private var action: (@MainActor () -> Void)?
  private var isInvalidated = false
  private var callbackDepth = 0
  #endif

  private var identifier: UInt = 0

  #if SWIFT_PACKAGE && os(Linux) && !NATIVEAPI_EXCLUDE_VIEW
  private var usesFrameClock = false

  /// Runs once per GTK frame while the view is mapped. Unmapping pauses the
  /// callback. Call invalidate() as soon as animation work is complete.
  public init?(frameOf view: View, action: @escaping @MainActor () -> Void) {
    guard let widget = view.nativeObject else { return nil }
    usesFrameClock = true
    identifier = native_swift_frame_start(
      widget,
      { userData in
        guard let userData else { return }
        let box = Unmanaged<Box>.fromOpaque(userData).takeUnretainedValue()
        MainActor.assumeIsolated { box.action() }
      },
      Unmanaged.passRetained(Box(action)).toOpaque(),
      nativeapiReleaseUserData
    )
    guard identifier != 0 else { return nil }
  }
  #endif

  public init(milliseconds: UInt32, action: @escaping @MainActor () -> Void) {
    #if !NATIVEAPI_EXCLUDE_TIMER && (os(macOS) || os(iOS) || os(Linux))
    if Timer.isSupported(), let timer = Timer.create() {
      self.action = action
      timer.setInterval(Double(max(milliseconds, 1)))
      _ = timer.setRepeating(true)
      let listenerId = timer.addListener { [weak self] event in
        guard case .tick = event else { return }
        MainActor.assumeIsolated {
          guard let self, !self.isInvalidated, let action = self.action else { return }
          self.callbackDepth += 1
          defer { self.callbackDepth -= 1 }
          action()
        }
      }
      if listenerId != 0 && timer.start() {
        self.nativeTimer = timer
        self.nativeTimerListenerId = listenerId
        return
      }
      self.action = nil
      if listenerId != 0 {
        _ = timer.removeListener(listenerId)
      }
      timer.dispose()
    }
    #endif

    let context = Unmanaged.passRetained(Box(action)).toOpaque()
    identifier = native_swift_timer_start(
      milliseconds,
      { userData in
        guard let userData else { return }
        let box = Unmanaged<Box>.fromOpaque(userData).takeUnretainedValue()
        MainActor.assumeIsolated {
          box.action()
        }
      },
      context,
      nativeapiReleaseUserData
    )
  }

  public func invalidate() {
    #if !NATIVEAPI_EXCLUDE_TIMER && (os(macOS) || os(iOS) || os(Linux))
    isInvalidated = true
    action = nil
    if let timer = nativeTimer {
      let listenerId = nativeTimerListenerId
      nativeTimer = nil
      nativeTimerListenerId = 0
      if listenerId != 0 {
        _ = timer.removeListener(listenerId)
      }
      _ = timer.stop()
      if callbackDepth > 0 {
        let box = UncheckedTimerBox(timer: timer, listenerId: 0)
        Task { @MainActor in
          box.timer.dispose()
        }
      } else {
        timer.dispose()
      }
    }
    #endif

    guard identifier != 0 else { return }
    let current = identifier
    identifier = 0
    #if SWIFT_PACKAGE && os(Linux) && !NATIVEAPI_EXCLUDE_VIEW
    if usesFrameClock {
      native_swift_frame_stop(current)
      return
    }
    #endif
    native_swift_timer_stop(current)
  }

  deinit {
    #if !NATIVEAPI_EXCLUDE_TIMER && (os(macOS) || os(iOS) || os(Linux))
    if let timer = nativeTimer {
      let box = UncheckedTimerBox(timer: timer, listenerId: nativeTimerListenerId)
      Task { @MainActor in
        if box.listenerId != 0 {
          _ = box.timer.removeListener(box.listenerId)
        }
        _ = box.timer.stop()
        box.timer.dispose()
      }
    }
    #endif

    guard identifier != 0 else { return }
    #if SWIFT_PACKAGE && os(Linux) && !NATIVEAPI_EXCLUDE_VIEW
    if usesFrameClock {
      native_swift_frame_stop(identifier)
      return
    }
    #endif
    native_swift_timer_stop(identifier)
  }
}

#if !NATIVEAPI_EXCLUDE_APPLICATION
extension Application {
  /// Connects Swift's `DispatchQueue.main` / `@MainActor` executor to the
  /// calling UI thread's native event loop. Called automatically by `run()`
  /// and `runWithWindow(_:)`; exposed for hosts that drive the loop externally.
  public func installMainQueue() {
    native_swift_install_main_queue()
  }
}
#endif
