#if !NATIVEAPI_EXCLUDE_WINDOW && !NATIVEAPI_EXCLUDE_VIEW && !NATIVEAPI_EXCLUDE_KEYBOARD

  /// High-level editor command mapped from a `RecordedShortcutAction`.
  ///
  /// Lets the active input method handle candidate selection before editing
  /// commands by returning `nil` when `composing` is `true`.
  public enum NativeEditorCommand: Equatable, Sendable {
    case submit, metaSubmit, cancel, erase, up, down, tab, backtab, insertTab, paste, copy, selectAll

    public init?(_ action: RecordedShortcutAction, composing: Bool) {
      guard !composing else { return nil }
      switch action {
      case .cancel:
        self = .cancel
      case .clear:
        self = .erase
      case .recorded(let key):
        let mods = key.modifiers.intersection([.meta, .alt, .shift, .ctrl])
        switch key.key {
        case "return", "enter":
          if mods.isEmpty {
            self = .submit
          } else if mods == .meta || mods == .ctrl {
            self = .metaSubmit
          } else {
            return nil
          }
        case "up" where mods.isEmpty:
          self = .up
        case "down" where mods.isEmpty:
          self = .down
        case "tab":
          if mods.isEmpty {
            self = .tab
          } else if mods == .shift {
            self = .backtab
          } else if mods == .alt {
            self = .insertTab
          } else {
            return nil
          }
        case "backtab" where mods.isEmpty || mods == .shift:
          self = .backtab
        case "v" where mods == .meta || mods == .ctrl
          || mods == [.meta, .shift] || mods == [.ctrl, .shift]
          || mods == [.meta, .alt, .shift]:
          self = .paste
        case "c" where mods == .meta || mods == .ctrl:
          self = .copy
        case "a" where mods == .meta || mods == .ctrl:
          self = .selectAll
        default:
          return nil
        }
      case .other(_, let keyDown, let modifiers, let characters):
        guard keyDown else { return nil }
        let mods = modifiers.intersection([.meta, .alt, .shift, .ctrl])
        if characters == "\u{19}", mods.isEmpty || mods == .shift {
          self = .backtab
        } else if characters == "\u{16}", mods == .ctrl || mods == [.ctrl, .shift] {
          self = .paste
        } else if characters == "\u{03}", mods == .ctrl {
          self = .copy
        } else if characters == "\u{01}", mods == .ctrl {
          self = .selectAll
        } else {
          return nil
        }
      }
    }
  }

  /// Observes IME text-composition state and text-view paste interception on a
  /// `NativeAPI.Window`, dispatching `NativeEditorCommand` values to `onCommand`.
  @MainActor
  public final class WindowEditorCommandObserver {
    public var onCommand: ((NativeEditorCommand) -> Bool)?
    public var onComposingChange: ((Bool) -> Void)?

    private var observedWindow: Window?
    private var observedView: View?
    private var viewListenerId: ListenerId?
    private var windowListenerId: ListenerId?
    private var compositionTimer: RunLoopTimer?
    private var syncPending = false
    private var lastComposing = false

    public init() {}

    /// Returns the currently focused `Window`, if any.
    public static var focusedWindow: Window? {
      let manager = WindowManager.shared
      if let current = manager.getCurrent(), current.isFocused { return current }
      return manager.getAll().first(where: \.isFocused)
    }

    public func start(in target: Window?, tracksComposing: Bool) {
      stop(resetComposing: false)
      guard let target else {
        publishComposing(false)
        return
      }
      observedWindow = target
      if let contentView = target.contentView {
        observedView = contentView
        viewListenerId = contentView.addListener { [weak self] event in
          guard let self else { return }
          switch event {
          case .textViewPasteRequested(_, let request):
            guard !target.isTextComposing, self.onCommand?(.paste) == true else { return }
            _ = request?.cancel()
          case .key, .textFieldChanged, .textViewChanged, .focused, .blurred:
            if tracksComposing {
              self.scheduleComposingSync()
            }
          default:
            break
          }
        }
      }
      windowListenerId = target.addListener { [weak self] event in
        guard let self else { return }
        switch event {
        case .blurred, .resignedKey, .closed:
          self.publishComposing(false)
        default:
          break
        }
      }
      if tracksComposing {
        publishComposing(target.isTextComposing)
      }
    }

    public func stop(resetComposing: Bool = true) {
      compositionTimer?.invalidate()
      compositionTimer = nil
      syncPending = false
      if let id = viewListenerId {
        _ = observedView?.removeListener(id)
        viewListenerId = nil
      }
      if let view = observedView {
        observedView = nil
        view.dispose()
      }
      if let id = windowListenerId {
        _ = observedWindow?.removeListener(id)
        windowListenerId = nil
      }
      observedWindow = nil
      if resetComposing {
        publishComposing(false)
      }
    }

    public func scheduleComposingSync() {
      guard onComposingChange != nil, let target = observedWindow else { return }
      publishComposing(target.isTextComposing)
      guard !syncPending else { return }
      syncPending = true
      Task { @MainActor [weak self] in
        guard let self else { return }
        self.syncPending = false
        guard let window = self.observedWindow else { return }
        self.publishComposing(window.isTextComposing)
      }
    }

    public func handleShortcutAction(
      _ action: RecordedShortcutAction,
      in target: Window,
      tracksComposing: Bool
    ) -> ShortcutKeyDisposition {
      let isComposing = target.isTextComposing
      if tracksComposing {
        scheduleComposingSync()
      }
      guard let command = NativeEditorCommand(action, composing: isComposing),
        onCommand?(command) == true
      else { return .passThrough }
      return .consume
    }

    private func publishComposing(_ composing: Bool) {
      if composing != lastComposing {
        lastComposing = composing
        onComposingChange?(composing)
      }
      if composing {
        if compositionTimer == nil, onComposingChange != nil {
          compositionTimer = RunLoopTimer(milliseconds: 100) { [weak self] in
            guard let self, let window = self.observedWindow else { return }
            self.publishComposing(window.isTextComposing)
          }
        }
      } else if let timer = compositionTimer {
        timer.invalidate()
        compositionTimer = nil
      }
    }

    deinit {
      let view = observedView
      let viewID = viewListenerId
      let window = observedWindow
      let windowID = windowListenerId
      if view != nil || windowID != nil {
        Task { @MainActor in
          if let viewID {
            _ = view?.removeListener(viewID)
          }
          view?.dispose()
          if let windowID {
            _ = window?.removeListener(windowID)
          }
        }
      }
    }
  }
#endif
