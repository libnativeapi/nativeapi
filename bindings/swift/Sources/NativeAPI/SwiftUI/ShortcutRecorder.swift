#if canImport(Darwin) && canImport(SwiftUI) && !NATIVEAPI_EXCLUDE_WINDOW && !NATIVEAPI_EXCLUDE_VIEW && !NATIVEAPI_EXCLUDE_KEYBOARD
  import SwiftUI
  #if canImport(AppKit)
    import AppKit
  #endif

  // MARK: - Types

  /// Decision returned by a shortcut recording handler for each key event.
  public enum ShortcutKeyDisposition: Equatable, Sendable {
    /// Synchronously consumes the key event via `EventRequest.cancel()` so window
    /// menus, default buttons, and other responders do not handle it.
    case consume
    /// Leaves the key event unconsumed so normal window / responder handling continues.
    case passThrough
  }

  /// High-level interpretation of a key event observed during shortcut recording.
  public enum RecordedShortcutAction: Equatable {
    /// Escape was pressed without modifiers: cancel recording.
    case cancel
    /// Backspace or forward-delete was pressed without modifiers: clear shortcut.
    case clear
    /// A key combination was pressed.
    case recorded(KeyboardAccelerator)
    /// A key-up event or modifier-only / unrecognized key event.
    case other(keyCode: Int32, keyDown: Bool, modifiers: ModifierKey, characters: String?)

    public static func == (lhs: RecordedShortcutAction, rhs: RecordedShortcutAction) -> Bool {
      switch (lhs, rhs) {
      case (.cancel, .cancel), (.clear, .clear):
        return true
      case let (.recorded(a), .recorded(b)):
        return a.modifiers == b.modifiers && a.key == b.key
      case let (.other(k1, d1, m1, c1), .other(k2, d2, m2, c2)):
        return k1 == k2 && d1 == d2 && m1 == m2 && c1 == c2
      default:
        return false
      }
    }
  }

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

    private var observedView: NativeAPI.View?
    private var viewListenerId: ListenerId?
    fileprivate var observedWindow: NativeAPI.Window?
    private var windowListenerId: ListenerId?
    private var onStop: (() -> Void)?

    #if os(macOS) && canImport(AppKit)
      private var resignKeyObserver: NSObjectProtocol?
      private var closeObserver: NSObjectProtocol?
    #endif

    public init() {}

    deinit {
      // The event sources can outlive this recorder. Removing the observers
      // alone would leave the native callbacks and their captures installed.
      if let view = observedView, let viewID = viewListenerId {
        let window = observedWindow
        let windowID = windowListenerId
        Task { @MainActor in
          _ = view.removeListener(viewID)
          if let windowID { _ = window?.removeListener(windowID) }
          view.dispose()
        }
      }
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
      onStop: (() -> Void)? = nil,
      handler: @escaping (RecordedShortcutAction) -> ShortcutKeyDisposition
    ) -> Bool {
      stop()

      guard let contentView = window.contentView else {
        return false
      }

      self.observedView = contentView
      self.observedWindow = window
      self.viewListenerId = contentView.addListener { [weak self] event in
        guard let self, self.isRecording else { return }
        guard case let .key(_, keyCode, keyDown, rawModifiers, characters, request) = event else {
          return
        }
        let modifiers = ModifierKey(rawValue: UInt32(bitPattern: Int32(rawModifiers)))
        let action = Self.interpretKeyEvent(
          keyCode: Int32(keyCode),
          keyDown: keyDown,
          modifiers: modifiers,
          characters: characters
        )
        let disposition = handler(action)
        if disposition == .consume {
          _ = request?.cancel()
        }
      }

      self.windowListenerId = window.addListener { [weak self] event in
        guard let self else { return }
        switch event {
        case .blurred where stopOnBlur:
          self.stopFromNotification()
        case .closed:
          self.stopFromNotification()
        default:
          break
        }
      }

      guard viewListenerId != 0, windowListenerId != 0 else {
        stop()
        return false
      }
      self.onStop = onStop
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

    /// Stops recording and unsubscribes all view and window listeners, restoring
    /// the window's normal keyboard and menu shortcut behavior.
    public func stop() {
      let wasRecording = isRecording
      isRecording = false

      if let listenerId = viewListenerId {
        _ = observedView?.removeListener(listenerId)
        viewListenerId = nil
      }
      if let view = observedView {
        observedView = nil
        view.dispose()
      }

      if let listenerId = windowListenerId {
        _ = observedWindow?.removeListener(listenerId)
        windowListenerId = nil
      }
      observedWindow = nil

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

      if wasRecording {
        let callback = onStop
        onStop = nil
        callback?()
      } else {
        onStop = nil
      }
    }

    /// Maps a raw `ViewEvent.key` payload into a `RecordedShortcutAction`.
    public static func interpretKeyEvent(
      keyCode: Int32,
      keyDown: Bool,
      modifiers: ModifierKey,
      characters: String?
    ) -> RecordedShortcutAction {
      // Mask out lock keys so CapsLock/NumLock/ScrollLock don't pollute shortcuts.
      let significantModifiers = modifiers.intersection([.shift, .ctrl, .alt, .meta, .fn])

      guard keyDown else {
        return .other(
          keyCode: keyCode,
          keyDown: false,
          modifiers: significantModifiers,
          characters: characters
        )
      }

      #if os(macOS)
        // Ignore pure modifier key presses.
        if Self.macModifierOnlyKeyCodes.contains(keyCode) {
          return .other(
            keyCode: keyCode,
            keyDown: true,
            modifiers: significantModifiers,
            characters: characters
          )
        }

        // Unmodified Escape cancels recording.
        if keyCode == 53 && significantModifiers.isEmpty {
          return .cancel
        }

        // Unmodified Backspace (51) or Forward Delete (117) clears the shortcut.
        if (keyCode == 51 || keyCode == 117) && significantModifiers.isEmpty {
          return .clear
        }

        if let keyName = Self.macKeyName(for: keyCode) ?? Self.normalizedCharacterKey(characters) {
          return .recorded(KeyboardAccelerator(modifiers: significantModifiers, key: keyName))
        }
      #else
        if let keyName = Self.normalizedCharacterKey(characters) {
          if keyName == "escape" && significantModifiers.isEmpty {
            return .cancel
          }
          if (keyName == "backspace" || keyName == "delete") && significantModifiers.isEmpty {
            return .clear
          }
          return .recorded(KeyboardAccelerator(modifiers: significantModifiers, key: keyName))
        }
      #endif

      return .other(
        keyCode: keyCode,
        keyDown: true,
        modifiers: significantModifiers,
        characters: characters
      )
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

    private static func normalizedCharacterKey(_ characters: String?) -> String? {
      guard let characters, !characters.isEmpty else { return nil }
      if characters == "\u{1B}" { return "escape" }
      if characters == "\u{7F}" || characters == "\u{08}" { return "backspace" }
      if characters == "\u{F728}" { return "delete" }
      if characters == " " { return "space" }
      if characters == "\t" { return "tab" }
      if characters == "\r" || characters == "\n" { return "return" }
      let trimmed = characters.lowercased()
      guard trimmed.unicodeScalars.allSatisfy({ $0.value >= 0x21 && $0.value <= 0x7E }) else {
        return nil
      }
      return trimmed
    }

    #if os(macOS)
      private static let macModifierOnlyKeyCodes: Set<Int32> = [
        54, 55,  // Right / Left Command
        56, 60,  // Left / Right Shift
        57,      // Caps Lock
        58, 61,  // Left / Right Option
        59, 62,  // Left / Right Control
        63,      // Fn
      ]

      private static func macKeyName(for keyCode: Int32) -> String? {
        switch keyCode {
        // Letters (ANSI)
        case 0: return "a"
        case 11: return "b"
        case 8: return "c"
        case 2: return "d"
        case 14: return "e"
        case 3: return "f"
        case 5: return "g"
        case 4: return "h"
        case 34: return "i"
        case 38: return "j"
        case 40: return "k"
        case 37: return "l"
        case 46: return "m"
        case 45: return "n"
        case 31: return "o"
        case 35: return "p"
        case 12: return "q"
        case 15: return "r"
        case 1: return "s"
        case 17: return "t"
        case 32: return "u"
        case 9: return "v"
        case 13: return "w"
        case 7: return "x"
        case 16: return "y"
        case 6: return "z"
        // Digits
        case 29: return "0"
        case 18: return "1"
        case 19: return "2"
        case 20: return "3"
        case 21: return "4"
        case 23: return "5"
        case 22: return "6"
        case 26: return "7"
        case 28: return "8"
        case 25: return "9"
        // Function keys
        case 122: return "f1"
        case 120: return "f2"
        case 99: return "f3"
        case 118: return "f4"
        case 96: return "f5"
        case 97: return "f6"
        case 98: return "f7"
        case 100: return "f8"
        case 101: return "f9"
        case 109: return "f10"
        case 103: return "f11"
        case 111: return "f12"
        // Editing & navigation
        case 49: return "space"
        case 48: return "tab"
        case 36, 76: return "return"
        case 53: return "escape"
        case 51: return "backspace"
        case 117: return "delete"
        case 115: return "home"
        case 119: return "end"
        case 116: return "pageup"
        case 121: return "pagedown"
        case 126: return "up"
        case 125: return "down"
        case 123: return "left"
        case 124: return "right"
        // Punctuation
        case 24: return "="
        case 27: return "-"
        case 43: return ","
        case 47: return "."
        case 44: return "/"
        case 42: return "\\"
        case 41: return ";"
        case 39: return "'"
        case 33: return "["
        case 30: return "]"
        case 50: return "`"
        default: return nil
        }
      }
    #endif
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
