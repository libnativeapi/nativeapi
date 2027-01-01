#if !NATIVEAPI_EXCLUDE_WINDOW
  /// Saves and restores a `Window`'s focus across transient or modal presentations.
  @MainActor
  public final class WindowFocusRestorer {
    private var saved: (window: Window, id: WindowFocusId)?

    public init() {}

    /// Captures the current focus in `window` (discarding any previously saved token)
    /// and clears focus in `window`.
    ///
    /// Keeps the focus token paired with its owning window even if the active window changes.
    public func captureAndClearFocus(in window: Window?) {
      discardSavedFocus()
      guard let window else { return }
      let id = window.saveFocus()
      if id != 0 {
        saved = (window, id)
      }
      window.clearFocus()
    }

    /// Restores the previously captured focus in its owning window, if any.
    public func restoreFocus() {
      guard let saved else { return }
      self.saved = nil
      _ = saved.window.restoreFocus(saved.id)
    }

    /// Discards any previously captured focus token without restoring it.
    public func discardSavedFocus() {
      guard let saved else { return }
      self.saved = nil
      _ = saved.window.discardSavedFocus(saved.id)
    }

    deinit {
      if let saved {
        _ = saved.window.discardSavedFocus(saved.id)
      }
    }
  }
#endif
