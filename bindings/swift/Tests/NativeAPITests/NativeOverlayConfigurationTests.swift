import XCTest

@testable import NativeAPI

#if !NATIVEAPI_EXCLUDE_WINDOW
  final class NativeOverlayConfigurationTests: XCTestCase {
    func testDefaultsAndPopupWindowOptionsMapping() {
      let frame = Rectangle(x: 12, y: 24, width: 180, height: 64)
      let config = NativeOverlayConfiguration(frame: frame)

      XCTAssertEqual(config.frame.x, 12)
      XCTAssertEqual(config.frame.y, 24)
      XCTAssertEqual(config.frame.width, 180)
      XCTAssertEqual(config.frame.height, 64)
      XCTAssertEqual(config.level, .floating)
      XCTAssertFalse(config.ignoresMouseEvents)
      XCTAssertFalse(config.forwardsMouseMoveWhenIgnoring)
      XCTAssertFalse(config.isFocusable)
      XCTAssertTrue(config.hasShadow)
      XCTAssertTrue(config.enablesInactiveHover)
      XCTAssertFalse(config.lightDismiss)
      XCTAssertEqual(config.backgroundColor.r, 0)
      XCTAssertEqual(config.backgroundColor.g, 0)
      XCTAssertEqual(config.backgroundColor.b, 0)
      XCTAssertEqual(config.backgroundColor.a, 0)

      let options = config.popupWindowOptions
      XCTAssertTrue(options.nonActivating)
      XCTAssertTrue(options.frameless)
      XCTAssertFalse(options.visibleInTaskbar)
      XCTAssertFalse(options.lightDismiss)
      XCTAssertTrue(options.hasShadow)
      XCTAssertEqual(options.level, .floating)
    }

    func testCustomPopupWindowOptionsAndEquality() {
      let base = NativeOverlayConfiguration(
        frame: Rectangle(x: 10, y: 20, width: 300, height: 200),
        level: .status,
        ignoresMouseEvents: true,
        forwardsMouseMoveWhenIgnoring: true,
        isFocusable: true,
        hasShadow: false,
        enablesInactiveHover: false,
        lightDismiss: true,
        backgroundColor: Color.fromRgba(10, green: 20, blue: 30, alpha: 200)
      )

      let options = base.popupWindowOptions
      XCTAssertFalse(options.nonActivating)
      XCTAssertTrue(options.frameless)
      XCTAssertFalse(options.visibleInTaskbar)
      XCTAssertTrue(options.lightDismiss)
      XCTAssertFalse(options.hasShadow)
      XCTAssertEqual(options.level, .status)

      let identical = NativeOverlayConfiguration(
        frame: Rectangle(x: 10, y: 20, width: 300, height: 200),
        level: .status,
        ignoresMouseEvents: true,
        forwardsMouseMoveWhenIgnoring: true,
        isFocusable: true,
        hasShadow: false,
        enablesInactiveHover: false,
        lightDismiss: true,
        backgroundColor: Color.fromRgba(10, green: 20, blue: 30, alpha: 200)
      )
      XCTAssertEqual(base, identical)

      var modified = base
      modified.isFocusable = false
      XCTAssertNotEqual(base, modified)
      XCTAssertTrue(modified.popupWindowOptions.nonActivating)

      var modifiedColor = base
      modifiedColor.backgroundColor = Color.fromRgba(10, green: 20, blue: 30, alpha: 255)
      XCTAssertNotEqual(base, modifiedColor)
    }
  }
#endif
