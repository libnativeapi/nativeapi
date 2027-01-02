#if !NATIVEAPI_EXCLUDE_ACCESSIBILITY_MANAGER
  #if os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)
    import Darwin
  #endif

  /// Toolkit-neutral helper for posting announcements to the operating system's
  /// assistive technologies with duplicate-message suppression.
  ///
  /// Back-to-back identical announcements within the suppression window
  /// (default 350 ms) are suppressed so rapid state updates do not flood spoken
  /// output.
  @MainActor
  public final class AccessibilityAnnouncer {
    /// Default duplicate-announcement suppression window in milliseconds.
    public nonisolated static let defaultDuplicateSuppressionMilliseconds: Int = 350

    /// Shared announcer instance using the default 350 ms suppression window.
    public static let shared = AccessibilityAnnouncer()

    private let duplicateSuppressionMilliseconds: Int
    private var lastPost: (message: String, time: Any)?

    /// Creates an announcer with the given duplicate-suppression window in milliseconds.
    public init(duplicateSuppressionMilliseconds: Int = defaultDuplicateSuppressionMilliseconds) {
      self.duplicateSuppressionMilliseconds = max(0, duplicateSuppressionMilliseconds)
    }

    /// Posts `message` through `AccessibilityManager.shared` using the shared announcer.
    @discardableResult
    public static func post(
      _ message: String,
      priority: AccessibilityAnnouncementPriority = .normal
    ) -> Bool {
      shared.post(message, priority: priority)
    }

    /// Trims `message`, suppresses duplicates within the configured window, and
    /// posts to `AccessibilityManager.shared` if announcements are supported.
    ///
    /// Returns `true` when the announcement was posted to the native manager.
    @discardableResult
    public func post(
      _ message: String,
      priority: AccessibilityAnnouncementPriority = .normal
    ) -> Bool {
      guard let start = message.firstIndex(where: { !$0.isWhitespace }),
        let end = message.lastIndex(where: { !$0.isWhitespace })
      else { return false }
      let trimmed = String(message[start...end])
      let now = Self.currentTimestamp()
      if let lastPost,
        trimmed == lastPost.message,
        Self.isWithinSuppressionWindow(
          since: lastPost.time,
          now: now,
          milliseconds: duplicateSuppressionMilliseconds
        )
      {
        return false
      }
      let manager = AccessibilityManager.shared
      if manager.isAnnouncementSupported(),
        manager.announce(trimmed, priority: priority)
      {
        lastPost = (trimmed, now)
        return true
      }
      return false
    }

    /// Clears the last-posted announcement state.
    public func reset() {
      lastPost = nil
    }

    private static func currentTimestamp() -> Any {
      if #available(macOS 13.0, iOS 16.0, tvOS 16.0, watchOS 9.0, *) {
        return ContinuousClock.now
      }
      #if os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)
        return clock_gettime_nsec_np(CLOCK_UPTIME_RAW)
      #else
        return UInt64(0)
      #endif
    }

    private static func isWithinSuppressionWindow(
      since previous: Any,
      now: Any,
      milliseconds: Int
    ) -> Bool {
      if #available(macOS 13.0, iOS 16.0, tvOS 16.0, watchOS 9.0, *) {
        if let prev = previous as? ContinuousClock.Instant,
          let current = now as? ContinuousClock.Instant
        {
          return prev.duration(to: current) < .milliseconds(milliseconds)
        }
      }
      if let prev = previous as? UInt64, let current = now as? UInt64 {
        let threshold = UInt64(max(0, milliseconds)) * 1_000_000
        return current >= prev && (current - prev) < threshold
      }
      return false
    }
  }

#endif
