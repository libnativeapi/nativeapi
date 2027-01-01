import Cocoa
import FlutterMacOS
import XCTest

@testable import nativeapi_example

class RunnerTests: XCTestCase {

  @MainActor
  func testShouldStartHidden() async {
    XCTAssertFalse(MainFlutterWindow.shouldStartHidden(arguments: []))
    XCTAssertFalse(
      MainFlutterWindow.shouldStartHidden(arguments: ["--verbose", "file.txt"])
    )
    XCTAssertTrue(
      MainFlutterWindow.shouldStartHidden(arguments: ["--start-hidden"])
    )
    XCTAssertTrue(
      MainFlutterWindow.shouldStartHidden(arguments: [
        "--profile", "--start-hidden", "--other",
      ])
    )
    XCTAssertFalse(
      MainFlutterWindow.shouldStartHidden(arguments: ["--start-hidden=true"])
    )
    XCTAssertFalse(
      MainFlutterWindow.shouldStartHidden(arguments: ["--start-hidden-extra"])
    )
    XCTAssertFalse(
      MainFlutterWindow.shouldStartHidden(arguments: ["start-hidden"])
    )
    XCTAssertFalse(
      MainFlutterWindow.shouldStartHidden(arguments: ["--START-HIDDEN"])
    )
    XCTAssertFalse(
      MainFlutterWindow.shouldStartHidden(arguments: ["--", "--start-hidden"])
    )
    XCTAssertTrue(
      MainFlutterWindow.shouldStartHidden(arguments: [
        "--start-hidden", "--", "--other",
      ])
    )
  }

}
