import XCTest
@testable import NativeAPI

#if canImport(SwiftUI)
  import SwiftUI
#endif

final class ApplicationDisplayTests: XCTestCase {
  func testDisplayContainingAndAtCursor() throws {
    let displays = DisplayManager.shared.getAll()
    guard let primary = DisplayManager.shared.getPrimary() else {
      XCTAssertTrue(displays.isEmpty)
      return
    }
    let pos = primary.position
    let size = primary.size
    if size.width > 1, size.height > 1 {
      let center = Point(x: pos.x + size.width / 2.0, y: pos.y + size.height / 2.0)
      let found = try XCTUnwrap(DisplayManager.shared.getDisplayContaining(center))
      XCTAssertEqual(found.id, primary.id)
    }
    XCTAssertNil(DisplayManager.shared.getDisplayContaining(Point(x: -1e9, y: -1e9)))
    XCTAssertNotNil(DisplayManager.shared.getDisplayAtCursor())
  }

  #if os(macOS)
    @MainActor
    func testApplicationMetadataIconsRunningAppsAndCenterOnActiveDisplay() throws {
      let app = Application.shared

      let empty = app.resolveAppMetadata(identifierOrPath: "")
      XCTAssertTrue(empty.identifier?.isEmpty ?? true)
      XCTAssertNil(empty.icon)

      let finder = app.resolveAppMetadata(identifierOrPath: "com.apple.finder")
      XCTAssertEqual(finder.identifier, "com.apple.finder")
      XCTAssertFalse((finder.name ?? "").isEmpty)
      let finderIcon = try XCTUnwrap(finder.icon)
      XCTAssertNotNil(finderIcon.toPNGData())

      let running = app.getRunningApplications()
      for item in running {
        XCTAssertGreaterThan(item.processId, 0)
      }
      _ = AudioCapturer.getRunningApplications()

      XCTAssertTrue(app.setIcon(finderIcon))
      XCTAssertTrue(app.resetIcon())
      XCTAssertTrue(app.setIcon(nil as NativeAPI.Image?))

      let listenerId = app.addListener { event in
        switch event {
        case .runningApplicationLaunched(let launched):
          _ = launched?.processId
        case .runningApplicationTerminated(let terminated):
          _ = terminated?.processId
        default:
          break
        }
      }
      XCTAssertTrue(app.removeListener(listenerId))

      let window = try XCTUnwrap(Window.create())
      window.setSize(Size(width: 240, height: 160), animate: false)
      window.centerOnActiveDisplay()
      if let active = DisplayManager.shared.getDisplayAtCursor() {
        let area = active.workArea
        let actualPos = window.position
        let actualSize = window.size
        let expectedX = (area.x + (area.width - actualSize.width) / 2.0).rounded()
        let expectedY = (area.y + (area.height - actualSize.height) / 2.0).rounded()
        XCTAssertEqual(actualPos.x, expectedX, accuracy: 4.0)
        XCTAssertEqual(actualPos.y, expectedY, accuracy: 4.0)
      }
    }
  #endif
}
