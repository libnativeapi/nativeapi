#if !NATIVEAPI_EXCLUDE_WINDOW

  /// A `@MainActor` registry that owns window-scoped overlay controllers keyed by
  /// `WindowId` and automatically cleans them up when their owning `Window` closes.
  ///
  /// - Avoids reference cycles by capturing only `[weak self]` and value-type
  ///   identifiers in native window listeners.
  /// - Always removes native listeners when an entry is removed, replaced, closed,
  ///   or when the registry is deallocated.
  /// - Handles replacement and reentrant dismissal safely without removing a newer
  ///   entry registered for the same `WindowId`.
  @MainActor
  public final class WindowOverlayRegistry<Entry: AnyObject> {
    private struct Record {
      let entry: Entry
      let window: Window
      let closeListenerId: ListenerId
    }

    private var records: [WindowId: Record] = [:]
    private let onRemove: ((Entry) -> Void)?

    /// Creates a new registry.
    ///
    /// - Parameter onRemove: Optional cleanup callback invoked after an entry is
    ///   detached from the registry (via `remove`, `removeAll`, replacement, or
    ///   automatic window close).
    public init(onRemove: ((Entry) -> Void)? = nil) {
      self.onRemove = onRemove
    }

    deinit {
      let remaining = records.values.map { ($0.window, $0.closeListenerId) }
      if !remaining.isEmpty {
        Task { @MainActor in
          for (window, listenerId) in remaining {
            _ = window.removeListener(listenerId)
          }
        }
      }
    }

    /// Whether the registry currently holds no entries.
    public var isEmpty: Bool {
      records.isEmpty
    }

    /// The number of currently registered entries.
    public var count: Int {
      records.count
    }

    /// Returns the existing entry for `windowId`, if any.
    public func entry(for windowId: WindowId) -> Entry? {
      records[windowId]?.entry
    }

    /// Returns the existing entry for `window`, or creates, registers, and returns
    /// a new one using `create`.
    public func entry(for window: Window, create: () -> Entry) -> Entry {
      let windowId = window.id
      if let existing = records[windowId] {
        return existing.entry
      }
      let created = create()
      register(created, for: window)
      return created
    }

    /// Registers `entry` for `window`, replacing and cleaning up any previous entry
    /// registered for the same `window.id`.
    public func set(_ entry: Entry, for window: Window) {
      let windowId = window.id
      let previous = records.removeValue(forKey: windowId)
      if let previous {
        _ = previous.window.removeListener(previous.closeListenerId)
      }
      register(entry, for: window)
      if let previous, previous.entry !== entry {
        onRemove?(previous.entry)
      }
    }

    /// Removes and returns the entry registered for `windowId`, if any, and invokes
    /// `onRemove` after detaching it and its native close listener.
    @discardableResult
    public func remove(for windowId: WindowId) -> Entry? {
      guard let record = records.removeValue(forKey: windowId) else {
        return nil
      }
      _ = record.window.removeListener(record.closeListenerId)
      onRemove?(record.entry)
      return record.entry
    }

    /// Removes `entry` for `windowId` only if it is still the currently registered
    /// instance for that window. Returns `true` if removed.
    ///
    /// Use this from entry-owned callbacks (such as empty-state or reentrant
    /// dismissal handlers) to avoid accidentally removing a newer replacement entry.
    @discardableResult
    public func remove(_ entry: Entry, for windowId: WindowId) -> Bool {
      guard let record = records[windowId], record.entry === entry else {
        return false
      }
      records.removeValue(forKey: windowId)
      _ = record.window.removeListener(record.closeListenerId)
      onRemove?(record.entry)
      return true
    }

    /// Removes all entries, detaching their native close listeners and invoking
    /// `onRemove` for each removed entry.
    @discardableResult
    public func removeAll() -> [Entry] {
      let all = Array(records.values)
      records.removeAll()
      for record in all {
        _ = record.window.removeListener(record.closeListenerId)
      }
      for record in all {
        onRemove?(record.entry)
      }
      return all.map(\.entry)
    }

    private func register(_ entry: Entry, for window: Window) {
      let windowId = window.id
      let entryId = ObjectIdentifier(entry)
      let listenerId = window.addListener { [weak self] event in
        guard case .closed = event else { return }
        self?.handleWindowClosed(windowId: windowId, expectedEntryId: entryId)
      }
      records[windowId] = Record(
        entry: entry,
        window: window,
        closeListenerId: listenerId
      )
    }

    private func handleWindowClosed(windowId: WindowId, expectedEntryId: ObjectIdentifier) {
      guard let record = records[windowId],
        ObjectIdentifier(record.entry) == expectedEntryId
      else {
        return
      }
      records.removeValue(forKey: windowId)
      _ = record.window.removeListener(record.closeListenerId)
      onRemove?(record.entry)
    }
  }

#endif
