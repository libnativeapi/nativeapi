#if canImport(Darwin) && canImport(SwiftUI) && !NATIVEAPI_EXCLUDE_WINDOW && !NATIVEAPI_EXCLUDE_VIEW && !NATIVEAPI_EXCLUDE_KEYBOARD
  import SwiftUI

  @MainActor
  private final class _EditorCommandObserverHolder: ObservableObject {
    let observer = WindowEditorCommandObserver()
  }

  private struct _EditorCommandListener: SwiftUI.View {
    let window: NativeAPI.Window?
    let composing: Binding<Bool>?
    let perform: (NativeEditorCommand) -> Bool
    @Environment(\.nativeWindow) private var environmentWindow
    @StateObject private var host = HostWindowAnchor()
    @StateObject private var recorder = WindowShortcutRecorder()
    @StateObject private var holder = _EditorCommandObserverHolder()

    var body: some SwiftUI.View {
      let target = host.window ?? window ?? environmentWindow
      let observer = holder.observer
      let _ = observer.onCommand = perform
      let _ = observer.onComposingChange = composing.map { binding in
        { value in
          if binding.wrappedValue != value {
            binding.wrappedValue = value
          }
        }
      }
      SwiftUI.Color.clear
        .nativeWindowAnchor(host)
        .onAppear {
          listen(in: target ?? host.window ?? WindowEditorCommandObserver.focusedWindow)
        }
        .onChange(of: target?.id) { _ in listen(in: target) }
        .onDisappear {
          recorder.stop()
          observer.stop()
          observer.onCommand = nil
          observer.onComposingChange = nil
        }
    }

    private func listen(in target: NativeAPI.Window?) {
      let observer = holder.observer
      guard let target else {
        recorder.stop()
        observer.stop()
        return
      }
      let tracksComposing = composing != nil
      observer.start(in: target, tracksComposing: tracksComposing)
      recorder.start(in: target, stopOnBlur: false) { [weak observer] action in
        guard let observer else { return .passThrough }
        return observer.handleShortcutAction(action, in: target, tracksComposing: tracksComposing)
      }
    }
  }

  extension SwiftUI.View {
    /// Intercepts high-level editor commands and IME composition state in the
    /// owning `NativeAPI.Window` while `active` is `true`.
    public func onEditorCommand(
      active: Bool = true,
      in window: NativeAPI.Window? = nil,
      composing: Binding<Bool>? = nil,
      perform action: @escaping (NativeEditorCommand) -> Bool
    ) -> some SwiftUI.View {
      background(
        Group {
          if active {
            _EditorCommandListener(window: window, composing: composing, perform: action)
          }
        }
      )
    }
  }
#endif
