import XCTest
import NativeAPI
#if canImport(SwiftUI)
  import SwiftUI
#endif

final class LockAndColorTests: XCTestCase {
  #if !os(WASI)
    func testLockSerializesAndUnlocksAfterThrow() {
      final class Counter: @unchecked Sendable {
        let mutex = NativeAPI.Lock()
        var value = 0
      }
      enum Failure: Error { case expected }
      let counter = Counter()
      XCTAssertThrowsError(try counter.mutex.withLock { throw Failure.expected })
      DispatchQueue.concurrentPerform(iterations: 10000) { _ in
        counter.mutex.withLock { counter.value += 1 }
      }
      XCTAssertEqual(counter.mutex.withLock { counter.value }, 10000)
    }
  #endif

  #if canImport(SwiftUI) && (os(iOS) || os(macOS)) && !NATIVEAPI_EXCLUDE_COLOR
    @MainActor
    func testResolveColorForExplicitAppearance() async throws {
      let light = try XCTUnwrap(SwiftUI.Color.primary.nativeResolvedRGBA(dark: false))
      let dark = try XCTUnwrap(SwiftUI.Color.primary.nativeResolvedRGBA(dark: true))
      XCTAssertGreaterThan(dark.red, light.red)
      let color = SwiftUI.Color(.sRGB, red: 1, green: 0.5, blue: 0, opacity: 0.25)
      let bytes = try XCTUnwrap(color.nativeResolvedRGBA(dark: false)).nativeColor
      XCTAssertEqual([bytes.r, bytes.g, bytes.b, bytes.a], [255, 128, 0, 64])
    }
  #endif
}
