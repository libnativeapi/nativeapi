#if canImport(Darwin) && canImport(SwiftUI) && !NATIVEAPI_EXCLUDE_WINDOW && !NATIVEAPI_EXCLUDE_VIEW && !NATIVEAPI_EXCLUDE_KEYBOARD
  import SwiftUI
  #if canImport(AppKit)
    import AppKit
  #endif

  // MARK: - WindowShortcutRecorder

  /// Records keyboard shortcuts inside a single `NativeAPI.Window` using
  /// `window.contentView` `ViewKeyEvent` + `EventRequest.cancel()`.
  ///
  /// - Requires no global keyboard monitor or accessibility permissions.
  /// - Synchronously consumes keys when the handler returns `.consume`.
  /// - Leaves other windows and applications completely unaffected.
  /// - Automatically stops and unsubscribes on window blur, window close, or `stop()`.
  @MainActor
  public final class WindowShortcutRecorder: ObservableObject {
    /// Whether this recorder is currently listening for key events.
    @Published public private(set) var isRecording: Bool = false

    private let session = WindowShortcutSession()

    fileprivate var observedWindow: NativeAPI.Window? {
      session.observedWindow
    }

    #if os(macOS) && canImport(AppKit)
      private var resignKeyObserver: NSObjectProtocol?
      private var closeObserver: NSObjectProtocol?
    #endif

    public init() {}

    deinit {
      #if os(macOS) && canImport(AppKit)
        if let observer = resignKeyObserver {
          NotificationCenter.default.removeObserver(observer)
        }
        if let observer = closeObserver {
          NotificationCenter.default.removeObserver(observer)
        }
      #endif
    }

    /// Begins recording key events in `window`.
    ///
    /// Returns `false` if `window.contentView` is unavailable.
    /// Any prior recording session on this recorder is stopped first.
    @discardableResult
    public func start(
      in window: NativeAPI.Window,
      stopOnBlur: Bool = true,
      onModifiersChange: ((ModifierKey) -> Void)? = nil,
      onStop: (() -> Void)? = nil,
      handler: @escaping (RecordedShortcutAction) -> ShortcutKeyDisposition
    ) -> Bool {
      stop()

      let started = session.start(
        in: window,
        stopOnBlur: stopOnBlur,
        onModifiersChange: onModifiersChange,
        onStop: { [weak self] in
          self?.handleSessionStopped(onStop: onStop)
        },
        handler: handler
      )
      guard started else {
        return false
      }

      isRecording = true

      #if os(macOS) && canImport(AppKit)
        if let raw = window.nativeObject {
          let nsWindow = Unmanaged<NSWindow>.fromOpaque(raw).takeUnretainedValue()
          if stopOnBlur {
            self.resignKeyObserver = NotificationCenter.default.addObserver(
              forName: NSWindow.didResignKeyNotification,
              object: nsWindow,
              queue: nil
            ) { [weak self] _ in
              self?.stopFromNotification()
            }
          }
          self.closeObserver = NotificationCenter.default.addObserver(
            forName: NSWindow.willCloseNotification,
            object: nsWindow,
            queue: nil
          ) { [weak self] _ in
            self?.stopFromNotification()
          }
        }
      #endif

      return true
    }

    /// Begins listening for an unmodified cancel key (`Escape`) in `window`,
    /// ignoring presses while IME text composition is active.
    @discardableResult
    public func startCancel(
      in window: NativeAPI.Window,
      stopOnBlur: Bool = false,
      onStop: (() -> Void)? = nil,
      onCancel: @escaping () -> Bool
    ) -> Bool {
      start(in: window, stopOnBlur: stopOnBlur, onStop: onStop) { action in
        guard WindowShortcutSession.shouldHandleCancel(action, in: window) else {
          return .passThrough
        }
        return onCancel() ? .consume : .passThrough
      }
    }

    /// Stops recording and unsubscribes all view and window listeners, restoring
    /// the window's normal keyboard and menu shortcut behavior.
    public func stop() {
      removeWindowObservers()
      session.stop()
      if isRecording {
        isRecording = false
      }
    }

    /// Maps a raw `ViewEvent.key` payload into a `RecordedShortcutAction`.
    public static func interpretKeyEvent(
      keyCode: Int32,
      keyDown: Bool,
      modifiers: ModifierKey,
      characters: String?
    ) -> RecordedShortcutAction {
      WindowShortcutSession.interpretKeyEvent(
        keyCode: keyCode,
        keyDown: keyDown,
        modifiers: modifiers,
        characters: characters
      )
    }

    private func handleSessionStopped(onStop: (() -> Void)?) {
      removeWindowObservers()
      if isRecording {
        isRecording = false
      }
      onStop?()
    }

    private func removeWindowObservers() {
      #if os(macOS) && canImport(AppKit)
        if let observer = resignKeyObserver {
          NotificationCenter.default.removeObserver(observer)
          resignKeyObserver = nil
        }
        if let observer = closeObserver {
          NotificationCenter.default.removeObserver(observer)
          closeObserver = nil
        }
      #endif
    }

    private nonisolated func stopFromNotification() {
      if Thread.isMainThread {
        MainActor.assumeIsolated {
          self.stop()
        }
      } else {
        DispatchQueue.main.async {
          self.stop()
        }
      }
    }
  }

  // MARK: - SwiftUI Modifier

  private struct _NativeShortcutRecorderModifier: ViewModifier {
    @Binding var isRecording: Bool
    let stopOnBlur: Bool
    let handler: (RecordedShortcutAction) -> ShortcutKeyDisposition

    @StateObject private var anchor = HostWindowAnchor()
    @StateObject private var recorder = WindowShortcutRecorder()

    func body(content: Content) -> some SwiftUI.View {
      content
        .nativeWindowAnchor(anchor)
        .onAppear { syncRecording() }
        .onChange(of: isRecording) { _ in syncRecording() }
        .onReceive(anchor.objectWillChange) { _ in syncRecording() }
        .onDisappear {
          recorder.stop()
        }
    }

    private func syncRecording() {
      guard isRecording, let window = anchor.window else {
        recorder.stop()
        return
      }
      if recorder.isRecording && recorder.observedWindow !== window {
        recorder.stop()
        return
      }
      if !recorder.isRecording {
        let started = recorder.start(
          in: window,
          stopOnBlur: stopOnBlur,
          onStop: { [binding = $isRecording] in
            if binding.wrappedValue { binding.wrappedValue = false }
          },
          handler: handler
        )
        if !started {
          isRecording = false
        }
      }
    }
  }

  extension SwiftUI.View {
    /// Temporarily intercepts key events in this view's owning `NativeAPI.Window`
    /// while `isRecording` is `true`, allowing the handler to consume shortcut
    /// keys synchronously and automatically restoring normal behavior on blur,
    /// close, disappear, or when `isRecording` becomes `false`.
    public func nativeShortcutRecorder(
      isRecording: Binding<Bool>,
      stopOnBlur: Bool = true,
      handler: @escaping (RecordedShortcutAction) -> ShortcutKeyDisposition
    ) -> some SwiftUI.View {
      modifier(
        _NativeShortcutRecorderModifier(
          isRecording: isRecording,
          stopOnBlur: stopOnBlur,
          handler: handler
        )
      )
    }
  }
#endif
