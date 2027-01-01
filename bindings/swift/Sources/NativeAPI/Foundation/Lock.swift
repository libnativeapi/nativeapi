#if os(Windows)
  import WinSDK
#elseif canImport(Darwin)
  import Darwin
#elseif canImport(Android)
  import Android
#elseif canImport(Glibc)
  import Glibc
#elseif canImport(Musl)
  import Musl
#endif

#if !os(WASI)
/// A non-recursive mutex. Release it on the acquiring thread and never hold
/// it across a suspension point. Prefer `withLock` for scoped critical sections.
public final class Lock: @unchecked Sendable {
  #if os(Windows)
    private typealias Mutex = SRWLOCK
  #else
    private typealias Mutex = pthread_mutex_t
  #endif

  // The OS needs a stable address, even during concurrent calls from Swift.
  private let mutex = UnsafeMutablePointer<Mutex>.allocate(capacity: 1)

  public init() {
    #if os(Windows)
      InitializeSRWLock(mutex)
    #else
      let result = pthread_mutex_init(mutex, nil)
      precondition(result == 0, "pthread_mutex_init failed")
    #endif
  }

  deinit {
    #if !os(Windows)
      let result = pthread_mutex_destroy(mutex)
      precondition(result == 0, "Lock destroyed while held")
    #endif
    mutex.deallocate()
  }

  public func lock() {
    #if os(Windows)
      AcquireSRWLockExclusive(mutex)
    #else
      let result = pthread_mutex_lock(mutex)
      precondition(result == 0, "pthread_mutex_lock failed")
    #endif
  }

  public func unlock() {
    #if os(Windows)
      ReleaseSRWLockExclusive(mutex)
    #else
      let result = pthread_mutex_unlock(mutex)
      precondition(result == 0, "pthread_mutex_unlock failed")
    #endif
  }

  public func withLock<R>(_ body: () throws -> R) rethrows -> R {
    lock()
    defer { unlock() }
    return try body()
  }
}
#endif
