import XCTest
#if os(macOS)
  import AppKit
  import SwiftUI
#endif

@testable import NativeAPI

#if os(macOS)
  final class HostedWindowTests: XCTestCase {
    @MainActor
    func testFullBleedHostingViewZeroSafeAreaAndAcceptsFirstMouse() {
      let defaultView = FullBleedHostingView(rootView: Text("Hello"))
      XCTAssertEqual(defaultView.safeAreaInsets.top, 0)
      XCTAssertEqual(defaultView.safeAreaInsets.left, 0)
      XCTAssertEqual(defaultView.safeAreaInsets.bottom, 0)
      XCTAssertEqual(defaultView.safeAreaInsets.right, 0)
      XCTAssertFalse(defaultView.acceptsFirstMouse(for: nil))

      let firstMouseView = FullBleedHostingView(rootView: Text("Panel"), acceptsFirstMouse: true)
      XCTAssertTrue(firstMouseView.acceptsFirstMouse(for: nil))
      firstMouseView.acceptsFirstMouse = false
      XCTAssertFalse(firstMouseView.acceptsFirstMouse(for: nil))
    }

    @MainActor
    func testHostedWindowChromeStylesAndLifecycle() throws {
      _ = NSApplication.shared

      // 1. Compact titlebar window
      var hideCount = 0
      var blurCount = 0
      var fullScreenStates: [Bool] = []
      let compact = try XCTUnwrap(
        HostedWindow(
          title: "Workbench",
          width: 480,
          height: 320,
          minimumWidth: 320,
          minimumHeight: 240,
          centered: false,
          chromeStyle: .compactTitlebar,
          root: Text("Initial"),
          onHide: { hideCount += 1 }
        )
      )
      defer { compact.close() }

      compact.onBlur = { blurCount += 1 }
      compact.onFullScreenChanged = { fullScreenStates.append($0) }

      XCTAssertEqual(compact.chromeStyle, .compactTitlebar)
      XCTAssertEqual(compact.nativeWindow.titleBarStyle, .compact)
      XCTAssertFalse(compact.isFullScreen)
      XCTAssertFalse(compact.hasAttachedSheet)
      XCTAssertTrue(compact.platformWindow.contentView is FullBleedHostingView<AnyView>)
      XCTAssertFalse(compact.acceptsFirstMouse)
      XCTAssertNotNil(compact.platformWindow.toolbar)
      XCTAssertEqual(compact.platformWindow.titleVisibility, .hidden)
      XCTAssertTrue(compact.platformWindow.titlebarAppearsTransparent)

      // Full-screen presentation options include .autoHideToolbar
      let delegate = try XCTUnwrap(compact.platformWindow.delegate)
      let opts = delegate.window?(
        compact.platformWindow,
        willUseFullScreenPresentationOptions: [.fullScreen]
      )
      XCTAssertTrue(opts?.contains(.autoHideToolbar) == true)

      // Delegate callbacks forward blur and fullscreen changes
      delegate.windowDidResignKey?(
        Notification(name: NSWindow.didResignKeyNotification, object: compact.platformWindow))
      XCTAssertEqual(blurCount, 1)

      delegate.windowWillEnterFullScreen?(
        Notification(name: NSWindow.willEnterFullScreenNotification, object: compact.platformWindow))
      delegate.windowDidExitFullScreen?(
        Notification(name: NSWindow.didExitFullScreenNotification, object: compact.platformWindow))
      XCTAssertEqual(fullScreenStates, [true, false])

      // Closing via system close hides instead of destroying
      let shouldClose = delegate.windowShouldClose?(compact.platformWindow)
      XCTAssertEqual(shouldClose, false)
      XCTAssertEqual(hideCount, 1)

      // replaceContent preserves the same contentView instance
      let originalContentView = compact.platformWindow.contentView
      compact.replaceContent(title: "Updated", root: Text("Replaced"))
      XCTAssertEqual(compact.nativeWindow.title, "Updated")
      XCTAssertTrue(compact.platformWindow.contentView === originalContentView)

      // Accessibility helpers & corner radius round-trip
      compact.setAccessibilityTitle("Workbench Window")
      XCTAssertEqual(compact.nativeWindow.accessibilityTitle, "Workbench Window")
      compact.setCloseButtonAccessibilityIdentifier("workbench.close")
      XCTAssertEqual(compact.nativeWindow.closeButtonAccessibilityIdentifier, "workbench.close")

      XCTAssertTrue(NativeAPI.Window.isCornerPreferenceSupported())
      XCTAssertTrue(compact.nativeWindow.setCornerRadius(12.0))
      XCTAssertEqual(compact.nativeWindow.cornerRadius, 12.0, accuracy: 0.01)

      // 2. Non-activating panel defaults to acceptsFirstMouse == true
      let panel = try XCTUnwrap(
        HostedWindow(
          title: "Mini",
          width: 300,
          height: 180,
          centered: false,
          nonActivating: true,
          chromeStyle: .hiddenTitlebar,
          root: Text("Mini")
        )
      )
      defer { panel.close() }

      XCTAssertTrue(panel.platformWindow is NSPanel)
      XCTAssertTrue(panel.nativeWindow.isNonActivating)
      XCTAssertTrue(panel.acceptsFirstMouse)
      let panelHost = try XCTUnwrap(panel.platformWindow.contentView as? FullBleedHostingView<AnyView>)
      XCTAssertTrue(panelHost.acceptsFirstMouse(for: nil))

      // 3. Frameless key window
      let frameless = try XCTUnwrap(
        HostedWindow(
          title: "Overlay",
          width: 240,
          height: 140,
          centered: false,
          chromeStyle: .frameless,
          root: Text("Overlay")
        )
      )
      defer { frameless.close() }

      XCTAssertTrue(frameless.platformWindow.canBecomeKey)
      XCTAssertTrue(frameless.platformWindow.canBecomeMain)
      XCTAssertTrue(frameless.acceptsFirstMouse)
      XCTAssertTrue(frameless.platformWindow.contentView is FullBleedHostingView<AnyView>)

      // 4. Standard window
      let standard = try XCTUnwrap(
        HostedWindow(
          title: "Standard",
          width: 320,
          height: 220,
          centered: false,
          chromeStyle: .standard,
          root: Text("Standard")
        )
      )
      defer { standard.close() }

      XCTAssertEqual(standard.chromeStyle, .standard)
      XCTAssertFalse(standard.platformWindow.contentView is FullBleedHostingView<AnyView>)
      standard.resize(width: 360, height: 260)
      standard.setPosition(x: 120, y: 140)
      standard.setAlwaysOnTop(true)
      XCTAssertTrue(standard.nativeWindow.isAlwaysOnTop)
      standard.setAlwaysOnTop(false)
      XCTAssertFalse(standard.nativeWindow.isAlwaysOnTop)
    }

    @MainActor
    func testWindowPasteRequestedAndViewMouseEnterExitEventsBindInSwift() throws {
      _ = NSApplication.shared
      let win = try XCTUnwrap(NativeAPI.Window.create())
      defer { win.dispose() }

      let winListener = win.addListener { event in
        if case .pasteRequested(let windowId) = event {
          _ = windowId
        }
      }
      _ = win.removeListener(winListener)

      let view = try XCTUnwrap(NativeAPI.View.create())
      defer { view.dispose() }
      view.setInactiveHoverEnabled(true)
      XCTAssertTrue(view.isInactiveHoverEnabled)

      let viewListener = view.addListener { event in
        switch event {
        case .mouseEntered(let viewId), .mouseExited(let viewId):
          _ = viewId
        default:
          break
        }
      }
      _ = view.removeListener(viewListener)
    }
  }
#endif
