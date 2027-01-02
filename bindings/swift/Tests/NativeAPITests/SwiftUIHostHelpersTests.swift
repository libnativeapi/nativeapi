import XCTest
#if os(macOS)
  import AppKit
  import SwiftUI
#endif

@testable import NativeAPI

#if os(macOS)
  final class SwiftUIHostHelpersTests: XCTestCase {
    private final class KeyCapableWindow: NSWindow {
      var dispatchedKeyCodes: [UInt16] = []
      override var canBecomeKey: Bool { true }
      override var canBecomeMain: Bool { true }
      override func sendEvent(_ event: NSEvent) {
        if event.type == .keyDown {
          dispatchedKeyCodes.append(event.keyCode)
        }
        super.sendEvent(event)
      }
    }

    private final class KeyRecordingView: NSView {
      var receivedKeyCodes: [UInt16] = []
      override var acceptsFirstResponder: Bool { true }
      override func keyDown(with event: NSEvent) {
        receivedKeyCodes.append(event.keyCode)
      }
    }

    @MainActor
    private func pumpRunLoop(_ seconds: TimeInterval = 0.03) {
      RunLoop.main.run(until: Date().addingTimeInterval(seconds))
    }

    // MARK: - #111: HostWindowAnchor & Coordinate Conversion

    @MainActor
    func testHostWindowAnchorTracksMountMoveCloseAndNeverFallsBackToPrimary() throws {
      _ = NSApplication.shared

      // Open an unrelated primary window first to prove an unmounted anchor
      // never falls back to primary/current window.
      let primaryNS = KeyCapableWindow(
        contentRect: NSRect(x: 80, y: 120, width: 320, height: 220),
        styleMask: [.titled, .closable],
        backing: .buffered,
        defer: false
      )
      primaryNS.isReleasedWhenClosed = false
      primaryNS.orderFront(nil)
      defer { primaryNS.close() }

      let anchor = HostWindowAnchor()
      XCTAssertNil(anchor.window)
      XCTAssertFalse(anchor.isAvailable)
      XCTAssertNil(anchor.clientRect())
      XCTAssertNil(anchor.screenRect())
      XCTAssertNil(anchor.screenPoint(for: Point(x: 4, y: 4)))

      // Create two top-level windows and one child window with distinct frames.
      let windowA = KeyCapableWindow(
        contentRect: NSRect(x: 120, y: 200, width: 300, height: 200),
        styleMask: [.titled, .closable],
        backing: .buffered,
        defer: false
      )
      windowA.isReleasedWhenClosed = false
      let windowB = KeyCapableWindow(
        contentRect: NSRect(x: 500, y: 260, width: 320, height: 240),
        styleMask: [.titled, .closable],
        backing: .buffered,
        defer: false
      )
      windowB.isReleasedWhenClosed = false
      let childNS = KeyCapableWindow(
        contentRect: NSRect(x: 180, y: 240, width: 180, height: 120),
        styleMask: [.borderless],
        backing: .buffered,
        defer: false
      )
      childNS.isReleasedWhenClosed = false

      let nativeA = try XCTUnwrap(
        NativeAPI.Window.createWithNativeWindow(Unmanaged.passUnretained(windowA).toOpaque()))
      let nativeB = try XCTUnwrap(
        NativeAPI.Window.createWithNativeWindow(Unmanaged.passUnretained(windowB).toOpaque()))
      let nativeChild = try XCTUnwrap(
        NativeAPI.Window.createWithNativeWindow(Unmanaged.passUnretained(childNS).toOpaque()))
      defer {
        nativeChild.dispose()
        nativeB.dispose()
        nativeA.dispose()
        childNS.close()
        windowB.close()
        windowA.close()
      }

      XCTAssertTrue(nativeChild.setParentWindow(nativeA))

      let anchorA = HostWindowAnchor()
      let anchorB = HostWindowAnchor()
      let anchorChild = HostWindowAnchor()

      let hostingA = NSHostingView(
        rootView: SwiftUI.Color.clear
          .environment(\.displayScale, 1)
          .frame(width: 80, height: 30)
          .nativeWindowAnchor(anchorA)
      )
      let hostingB = NSHostingView(
        rootView: SwiftUI.Color.clear
          .environment(\.displayScale, 2)
          .frame(width: 90, height: 32)
          .nativeWindowAnchor(anchorB)
      )
      let hostingChild = NSHostingView(
        rootView: SwiftUI.Color.clear
          .frame(width: 60, height: 24)
          .nativeWindowAnchor(anchorChild)
      )

      let containerA = NSView(frame: NSRect(x: 0, y: 0, width: 300, height: 200))
      hostingA.frame = NSRect(x: 24, y: 120, width: 80, height: 30)
      containerA.addSubview(hostingA)
      windowA.contentView = containerA

      let containerB = NSView(frame: NSRect(x: 0, y: 0, width: 320, height: 240))
      hostingB.frame = NSRect(x: 40, y: 150, width: 90, height: 32)
      containerB.addSubview(hostingB)
      windowB.contentView = containerB

      let containerChild = NSView(frame: NSRect(x: 0, y: 0, width: 180, height: 120))
      hostingChild.frame = NSRect(x: 16, y: 60, width: 60, height: 24)
      containerChild.addSubview(hostingChild)
      childNS.contentView = containerChild

      windowA.orderFront(nil)
      windowB.orderFront(nil)
      childNS.orderFront(nil)
      containerA.layoutSubtreeIfNeeded()
      containerB.layoutSubtreeIfNeeded()
      containerChild.layoutSubtreeIfNeeded()
      pumpRunLoop()

      // Each anchor resolves to its own owning window.
      XCTAssertEqual(anchorA.window?.id, nativeA.id)
      XCTAssertEqual(anchorB.window?.id, nativeB.id)
      XCTAssertEqual(anchorChild.window?.id, nativeChild.id)
      XCTAssertNotEqual(anchorA.window?.id, anchorB.window?.id)
      XCTAssertNotEqual(anchorA.window?.id, anchorChild.window?.id)

      // Verify screen rects match Window.clientToScreen for all three windows.
      // Note: containerA is non-flipped (height 200), hostingA is at y=120..150 -> top-left client y = 200 - 150 = 50.
      let expectedA = nativeA.clientToScreen(Rectangle(x: 24, y: 50, width: 80, height: 30))
      let actualA = try XCTUnwrap(anchorA.screenRect())
      XCTAssertEqual(actualA.x, expectedA.x, accuracy: 1.5)
      XCTAssertEqual(actualA.y, expectedA.y, accuracy: 1.5)
      XCTAssertEqual(actualA.width, 80, accuracy: 1.5)
      XCTAssertEqual(actualA.height, 30, accuracy: 1.5)

      let expectedB = nativeB.clientToScreen(Rectangle(x: 40, y: 58, width: 90, height: 32))
      let actualB = try XCTUnwrap(anchorB.screenRect())
      XCTAssertEqual(actualB.x, expectedB.x, accuracy: 1.5)
      XCTAssertEqual(actualB.y, expectedB.y, accuracy: 1.5)

      let expectedChild = nativeChild.clientToScreen(Rectangle(x: 16, y: 36, width: 60, height: 24))
      let actualChild = try XCTUnwrap(anchorChild.screenRect())
      XCTAssertEqual(actualChild.x, expectedChild.x, accuracy: 1.5)
      XCTAssertEqual(actualChild.y, expectedChild.y, accuracy: 1.5)

      // Sub-rect and point conversion relative to anchorA.
      let subPoint = try XCTUnwrap(anchorA.screenPoint(for: Point(x: 10, y: 5)))
      XCTAssertEqual(subPoint.x, expectedA.x + 10, accuracy: 1.5)
      XCTAssertEqual(subPoint.y, expectedA.y + 5, accuracy: 1.5)

      // Move hostingA from windowA to windowB -> anchorA updates to windowB.
      hostingA.removeFromSuperview()
      XCTAssertNil(anchorA.window)
      XCTAssertNil(anchorA.screenRect())

      hostingA.frame = NSRect(x: 10, y: 170, width: 80, height: 30)
      containerB.addSubview(hostingA)
      containerB.layoutSubtreeIfNeeded()
      pumpRunLoop()
      XCTAssertEqual(anchorA.window?.id, nativeB.id)
      let movedExpected = nativeB.clientToScreen(Rectangle(x: 10, y: 40, width: 80, height: 30))
      let movedActual = try XCTUnwrap(anchorA.screenRect())
      XCTAssertEqual(movedActual.x, movedExpected.x, accuracy: 1.5)
      XCTAssertEqual(movedActual.y, movedExpected.y, accuracy: 1.5)

      // Closing windowB clears anchorA and anchorB without falling back to primaryNS/windowA.
      windowB.close()
      pumpRunLoop()
      XCTAssertNil(anchorA.window)
      XCTAssertFalse(anchorA.isAvailable)
      XCTAssertNil(anchorA.screenRect())
      XCTAssertNil(anchorB.window)
    }

    // MARK: - #112: NativeOverlay Lifecycle, Passthrough & Nesting

    @MainActor
    func testNativeOverlayPresentUpdateNestedAndParentCloseTeardown() throws {
      _ = NSApplication.shared

      let parentNS = KeyCapableWindow(
        contentRect: NSRect(x: 140, y: 180, width: 420, height: 300),
        styleMask: [.titled, .closable],
        backing: .buffered,
        defer: false
      )
      parentNS.isReleasedWhenClosed = false
      let editor = NSTextView(frame: NSRect(x: 0, y: 0, width: 220, height: 80))
      parentNS.contentView = editor
      parentNS.orderFront(nil)
      XCTAssertTrue(parentNS.makeFirstResponder(editor))
      let parent = try XCTUnwrap(
        NativeAPI.Window.createWithNativeWindow(Unmanaged.passUnretained(parentNS).toOpaque()))
      defer {
        parent.dispose()
        parentNS.close()
      }

      // 1. Mouse-passthrough tooltip overlay.
      var tooltipClosed = false
      let tooltipConfig = NativeOverlayConfiguration(
        frame: Rectangle(x: 180, y: 200, width: 160, height: 40),
        ignoresMouseEvents: true,
        isFocusable: false,
        enablesInactiveHover: true
      )
      let tooltip = try XCTUnwrap(
        NativeOverlay.present(
          parent: parent,
          configuration: tooltipConfig,
          onClose: { tooltipClosed = true }
        ) {
          Text("Tooltip v1")
        }
      )

      XCTAssertTrue(parentNS.firstResponder === editor)
      XCTAssertTrue(tooltip.isPresented)
      let tooltipWindow = try XCTUnwrap(tooltip.window)
      let tooltipWindowId = tooltipWindow.id
      XCTAssertTrue(tooltipWindow.isNonActivating)
      XCTAssertTrue(tooltipWindow.isIgnoreMouseEvents)
      XCTAssertFalse(tooltipWindow.isFocusable)
      XCTAssertEqual(tooltipWindow.parentWindow?.id, parent.id)
      let tooltipContentView = try XCTUnwrap(tooltipWindow.contentView)
      XCTAssertTrue(tooltipContentView.isInactiveHoverEnabled)
      tooltipContentView.dispose()

      pumpRunLoop()
      XCTAssertEqual(tooltipWindow.bounds.width, 160, accuracy: 2.0)
      XCTAssertEqual(tooltipWindow.bounds.height, 40, accuracy: 2.0)

      // Update content and configuration in place without recreating the overlay window.
      tooltip.updateContent { Text("Tooltip v2") }
      var updatedConfig = tooltipConfig
      updatedConfig.frame = Rectangle(x: 210, y: 230, width: 200, height: 52)
      updatedConfig.ignoresMouseEvents = false
      tooltip.update(configuration: updatedConfig)
      pumpRunLoop()
      XCTAssertEqual(tooltip.window?.id, tooltipWindowId)
      XCTAssertFalse(tooltipWindow.isIgnoreMouseEvents)
      XCTAssertEqual(tooltipWindow.bounds.width, 200, accuracy: 2.0)
      XCTAssertEqual(tooltipWindow.bounds.height, 52, accuracy: 2.0)

      tooltip.close()
      XCTAssertFalse(tooltip.isPresented)
      XCTAssertNil(tooltip.window)
      XCTAssertTrue(tooltipClosed)

      // 2. Interactive list overlay with nested child overlays (per-layer close + cascade).
      var listClosed = false
      var submenu1Closed = false
      var submenu2Closed = false

      let listOverlay = try XCTUnwrap(
        NativeOverlay.present(
          parent: parent,
          configuration: NativeOverlayConfiguration(
            frame: Rectangle(x: 200, y: 220, width: 180, height: 140),
            ignoresMouseEvents: false,
            isFocusable: false
          ),
          onClose: { listClosed = true }
        ) {
          VStack { Text("Item 1"); Text("Item 2") }
        }
      )

      XCTAssertTrue(parentNS.firstResponder === editor)
      XCTAssertFalse(try XCTUnwrap(listOverlay.window).isIgnoreMouseEvents)
      let submenu1 = try XCTUnwrap(
        listOverlay.presentChild(
          configuration: NativeOverlayConfiguration(
            frame: Rectangle(x: 380, y: 220, width: 140, height: 90)
          ),
          onClose: { submenu1Closed = true }
        ) {
          Text("Submenu 1")
        }
      )

      XCTAssertTrue(parentNS.firstResponder === editor)
      XCTAssertTrue(submenu1.parentOverlay === listOverlay)
      XCTAssertEqual(listOverlay.childOverlays.count, 1)
      XCTAssertEqual(submenu1.window?.parentWindow?.id, listOverlay.window?.id)

      // Closing only the nested child keeps the parent overlay alive.
      submenu1.close()
      XCTAssertFalse(submenu1.isPresented)
      XCTAssertTrue(submenu1Closed)
      XCTAssertTrue(listOverlay.isPresented)
      XCTAssertTrue(listOverlay.childOverlays.isEmpty)

      // Presenting a second child and closing the parent window cascades teardown to both.
      let submenu2 = try XCTUnwrap(
        listOverlay.presentChild(
          configuration: NativeOverlayConfiguration(
            frame: Rectangle(x: 380, y: 250, width: 140, height: 90)
          ),
          onClose: { submenu2Closed = true }
        ) {
          Text("Submenu 2")
        }
      )
      XCTAssertTrue(submenu2.isPresented)

      parentNS.close()
      pumpRunLoop()

      XCTAssertFalse(submenu2.isPresented)
      XCTAssertNil(submenu2.window)
      XCTAssertTrue(submenu2Closed)
      XCTAssertFalse(listOverlay.isPresented)
      XCTAssertNil(listOverlay.window)
      XCTAssertTrue(listClosed)
    }

    @MainActor
    func testRemovingSwiftUIAnchorClosesOverlayOnce() throws {
      _ = NSApplication.shared
      let parent = KeyCapableWindow(
        contentRect: NSRect(x: 100, y: 120, width: 300, height: 200),
        styleMask: [.titled, .closable], backing: .buffered, defer: false
      )
      parent.isReleasedWhenClosed = false
      defer { parent.close() }
      var showing = true
      var closes = 0
      let host = NSHostingView(rootView: SwiftUI.Color.clear.nativeOverlay(
        isPresented: Binding(get: { showing }, set: { showing = $0 }),
        configuration: NativeOverlayConfiguration(
          frame: NativeAPI.Rectangle(x: 80, y: 80, width: 120, height: 40)
        ),
        onClose: { closes += 1 }
      ) { Text("Anchored") })
      let container = NSView(frame: parent.contentLayoutRect)
      parent.contentView = container
      host.frame = container.bounds
      container.addSubview(host)
      parent.orderFront(nil)
      container.layoutSubtreeIfNeeded()
      pumpRunLoop()
      let child = try XCTUnwrap(parent.childWindows?.first)
      XCTAssertTrue(child.isVisible)
      host.removeFromSuperview()
      pumpRunLoop()
      XCTAssertFalse(child.isVisible)
      XCTAssertFalse(showing)
      XCTAssertEqual(closes, 1)
      XCTAssertTrue(parent.childWindows?.isEmpty ?? true)
    }

    // MARK: - #114: WindowShortcutRecorder

    @MainActor
    func testShortcutRecorderKeyInterpretation() {
      // Escape cancels
      XCTAssertEqual(
        WindowShortcutRecorder.interpretKeyEvent(
          keyCode: 53,
          keyDown: true,
          modifiers: [],
          characters: "\u{1B}"
        ),
        .cancel
      )

      // Backspace and Forward Delete clear
      XCTAssertEqual(
        WindowShortcutRecorder.interpretKeyEvent(
          keyCode: 51,
          keyDown: true,
          modifiers: [],
          characters: "\u{7F}"
        ),
        .clear
      )
      XCTAssertEqual(
        WindowShortcutRecorder.interpretKeyEvent(
          keyCode: 117,
          keyDown: true,
          modifiers: [],
          characters: "\u{F728}"
        ),
        .clear
      )

      // Cmd+K and Ctrl+Shift+P record accelerators
      XCTAssertEqual(
        WindowShortcutRecorder.interpretKeyEvent(
          keyCode: 40,
          keyDown: true,
          modifiers: .meta,
          characters: "k"
        ),
        .recorded(KeyboardAccelerator(modifiers: .meta, key: "k"))
      )
      XCTAssertEqual(
        WindowShortcutRecorder.interpretKeyEvent(
          keyCode: 35,
          keyDown: true,
          modifiers: [.ctrl, .shift],
          characters: "P"
        ),
        .recorded(KeyboardAccelerator(modifiers: [.ctrl, .shift], key: "p"))
      )

      // Pure modifier key and key-up yield .other
      XCTAssertEqual(
        WindowShortcutRecorder.interpretKeyEvent(
          keyCode: 55,
          keyDown: true,
          modifiers: .meta,
          characters: ""
        ),
        .other(keyCode: 55, keyDown: true, modifiers: .meta, characters: "")
      )
      XCTAssertEqual(
        WindowShortcutRecorder.interpretKeyEvent(
          keyCode: 40,
          keyDown: false,
          modifiers: .meta,
          characters: "k"
        ),
        .other(keyCode: 40, keyDown: false, modifiers: .meta, characters: "k")
      )
    }

    @MainActor
    func testShortcutRecorderConsumesWindowKeysAndAutoStopsOnBlurAndClose() throws {
      _ = NSApplication.shared

      let windowA = KeyCapableWindow(
        contentRect: NSRect(x: 100, y: 100, width: 300, height: 200),
        styleMask: [.titled, .closable],
        backing: .buffered,
        defer: false
      )
      windowA.isReleasedWhenClosed = false
      let responderA = KeyRecordingView(frame: NSRect(x: 0, y: 0, width: 300, height: 200))
      windowA.contentView = responderA
      windowA.makeFirstResponder(responderA)
      windowA.orderFront(nil)

      let windowB = KeyCapableWindow(
        contentRect: NSRect(x: 450, y: 100, width: 300, height: 200),
        styleMask: [.titled, .closable],
        backing: .buffered,
        defer: false
      )
      windowB.isReleasedWhenClosed = false
      let responderB = KeyRecordingView(frame: NSRect(x: 0, y: 0, width: 300, height: 200))
      windowB.contentView = responderB
      windowB.makeFirstResponder(responderB)
      windowB.orderFront(nil)

      let nativeA = try XCTUnwrap(
        NativeAPI.Window.createWithNativeWindow(Unmanaged.passUnretained(windowA).toOpaque()))
      let nativeB = try XCTUnwrap(
        NativeAPI.Window.createWithNativeWindow(Unmanaged.passUnretained(windowB).toOpaque()))
      defer {
        nativeB.dispose()
        nativeA.dispose()
        windowB.close()
        windowA.close()
      }

      let recorder = WindowShortcutRecorder()
      var observedActions: [RecordedShortcutAction] = []
      var stopCount = 0

      let started = recorder.start(
        in: nativeA,
        stopOnBlur: true,
        onStop: { stopCount += 1 }
      ) { action in
        observedActions.append(action)
        switch action {
        case .cancel, .clear:
          return .consume
        case let .recorded(accel) where !accel.modifiers.isEmpty:
          return .consume
        default:
          return .passThrough
        }
      }
      XCTAssertTrue(started)
      XCTAssertTrue(recorder.isRecording)

      // View listeners run in deterministic registration order and share the same
      // EventRequest, so registering probes AFTER recorder.start() directly observes
      // whether each key event was synchronously consumed via request.cancel().
      let contentViewA = try XCTUnwrap(nativeA.contentView)
      let contentViewB = try XCTUnwrap(nativeB.contentView)
      var probeEventsA: [(keyCode: Int32, cancelled: Bool)] = []
      var probeEventsB: [(keyCode: Int32, cancelled: Bool)] = []
      let probeIdA = contentViewA.addListener { event in
        if case let .key(_, keyCode, true, _, _, request) = event {
          probeEventsA.append((Int32(keyCode), request?.isCancelled ?? false))
        }
      }
      let probeIdB = contentViewB.addListener { event in
        if case let .key(_, keyCode, true, _, _, request) = event {
          probeEventsB.append((Int32(keyCode), request?.isCancelled ?? false))
        }
      }
      defer {
        _ = contentViewA.removeListener(probeIdA)
        _ = contentViewB.removeListener(probeIdB)
        contentViewA.dispose()
        contentViewB.dispose()
      }

      func dispatchKey(
        to window: NSWindow,
        keyCode: UInt16,
        characters: String,
        modifiers: NSEvent.ModifierFlags = []
      ) throws {
        let event = try XCTUnwrap(
          NSEvent.keyEvent(
            with: .keyDown,
            location: .zero,
            modifierFlags: modifiers,
            timestamp: ProcessInfo.processInfo.systemUptime,
            windowNumber: window.windowNumber,
            context: nil,
            characters: characters,
            charactersIgnoringModifiers: characters,
            isARepeat: false,
            keyCode: keyCode
          )
        )
        NSApplication.shared.sendEvent(event)
      }

      // Set the in-process key window without activating the test app.
      windowA.makeKey()
      pumpRunLoop()

      // 1. Cmd+K in windowA is recorded and synchronously consumed (request.isCancelled == true).
      try dispatchKey(to: windowA, keyCode: 40, characters: "k", modifiers: [.command])
      XCTAssertEqual(
        observedActions.last,
        .recorded(KeyboardAccelerator(modifiers: .meta, key: "k"))
      )
      XCTAssertEqual(probeEventsA.last?.keyCode, 40)
      XCTAssertEqual(probeEventsA.last?.cancelled, true)

      // 2. Unmodified "a" returns .passThrough -> request is NOT cancelled.
      try dispatchKey(to: windowA, keyCode: 0, characters: "a")
      XCTAssertEqual(
        observedActions.last,
        .recorded(KeyboardAccelerator(modifiers: [], key: "a"))
      )
      XCTAssertEqual(probeEventsA.last?.keyCode, 0)
      XCTAssertEqual(probeEventsA.last?.cancelled, false)

      // 3. Backspace clears and is consumed.
      try dispatchKey(to: windowA, keyCode: 51, characters: "\u{7F}")
      XCTAssertEqual(observedActions.last, .clear)
      XCTAssertEqual(probeEventsA.last?.keyCode, 51)
      XCTAssertEqual(probeEventsA.last?.cancelled, true)

      // 4. Escape cancels and is consumed.
      try dispatchKey(to: windowA, keyCode: 53, characters: "\u{1B}")
      XCTAssertEqual(observedActions.last, .cancel)
      XCTAssertEqual(probeEventsA.last?.keyCode, 53)
      XCTAssertEqual(probeEventsA.last?.cancelled, true)

      XCTAssertEqual(windowA.dispatchedKeyCodes, [0])
      XCTAssertEqual(responderA.receivedKeyCodes, [0])

      // 5. Key event in windowB is NOT intercepted by windowA's recorder.
      let countBeforeB = observedActions.count
      try dispatchKey(to: windowB, keyCode: 40, characters: "k", modifiers: [.command])
      XCTAssertEqual(observedActions.count, countBeforeB)
      XCTAssertEqual(probeEventsB.last?.keyCode, 40)
      XCTAssertEqual(probeEventsB.last?.cancelled, false)

      // 6. Blurring windowA automatically stops recording and restores normal key delivery.
      NotificationCenter.default.post(name: NSWindow.didResignKeyNotification, object: windowA)
      pumpRunLoop()
      XCTAssertFalse(recorder.isRecording)
      XCTAssertEqual(stopCount, 1)

      let countAfterStop = observedActions.count
      try dispatchKey(to: windowA, keyCode: 40, characters: "k", modifiers: [.command])
      XCTAssertEqual(observedActions.count, countAfterStop)
      XCTAssertEqual(probeEventsA.last?.keyCode, 40)
      XCTAssertEqual(probeEventsA.last?.cancelled, false)

      // A stopped recorder can be reused. Only the active session should fire onStop.
      XCTAssertTrue(recorder.start(in: nativeA, onStop: { stopCount += 1 }) { _ in .consume })
      recorder.stop()
      recorder.stop()
      XCTAssertEqual(stopCount, 2)
      XCTAssertTrue(recorder.start(in: nativeA, onStop: { stopCount += 1 }) { _ in .consume })
      windowA.close()
      pumpRunLoop()
      XCTAssertFalse(recorder.isRecording)
      XCTAssertEqual(stopCount, 3)
    }

    @MainActor
    func testDroppingRecorderReleasesHandlerWhileWindowIsAlive() throws {
      _ = NSApplication.shared
      let window = KeyCapableWindow(
        contentRect: NSRect(x: 80, y: 100, width: 220, height: 120),
        styleMask: [.titled, .closable], backing: .buffered, defer: false
      )
      window.isReleasedWhenClosed = false
      let owner = try XCTUnwrap(
        NativeAPI.Window.createWithNativeWindow(Unmanaged.passUnretained(window).toOpaque()))
      let retainedView = try XCTUnwrap(owner.contentView)
      defer {
        retainedView.dispose()
        owner.dispose()
        window.close()
      }
      // WindowShortcutSession schedules listener removal on the main actor.
      // Wait for the captured token to deinitialize, even on a busy runner.
      final class ReleaseProbe {
        let released: XCTestExpectation
        init(_ released: XCTestExpectation) { self.released = released }
        deinit { released.fulfill() }
      }
      let released = expectation(description: "Shortcut handler released")
      weak var captured: ReleaseProbe?
      do {
        let token = ReleaseProbe(released)
        captured = token
        let recorder = WindowShortcutRecorder()
        XCTAssertTrue(recorder.start(in: owner) { [token] _ in
          withExtendedLifetime(token) { .consume }
        })
      }
      wait(for: [released], timeout: 5)
      XCTAssertNil(captured)
    }

    // MARK: - #129: SwiftUI View -> NativeAPI.Image

    @MainActor
    func testSwiftUIViewToNativeImageRespectsSizeScaleAlphaColorSchemeAndMenuUsage() throws {
      _ = NSApplication.shared

      // 1. Invalid inputs return nil cleanly (fallback for text-only menu items).
      XCTAssertNil(NativeAPI.Image.fromSwiftUIView(size: .zero) { SwiftUI.Color.red })
      XCTAssertNil(
        NativeAPI.Image.fromSwiftUIView(size: Size(width: -10, height: 16)) { SwiftUI.Color.red }
      )
      XCTAssertNil(
        NativeAPI.Image.fromSwiftUIView(size: Size(width: 16, height: 16), scale: 0) {
          SwiftUI.Color.red
        }
      )

      XCTAssertNil(NativeAPI.Image.fromSwiftUIView(
        size: NativeAPI.Size(width: .greatestFiniteMagnitude, height: 16), scale: 2
      ) { SwiftUI.Color.red })

      // 2. Render a circle with transparent corners at 16x16 @2x (32x32 px).
      let circleImage2x = try XCTUnwrap(
        NativeAPI.Image.fromSwiftUIView(
          size: Size(width: 16, height: 16),
          scale: 2.0,
          colorScheme: .light
        ) {
          Circle().fill(SwiftUI.Color.blue).padding(2)
        }
      )
      defer { circleImage2x.dispose() }

      XCTAssertEqual(circleImage2x.size.width, 16, accuracy: 0.5)
      XCTAssertEqual(circleImage2x.size.height, 16, accuracy: 0.5)

      func decodeBitmap(_ image: NativeAPI.Image) throws -> NSBitmapImageRep {
        let base64 = try XCTUnwrap(image.toBase64())
        let payload = base64.split(separator: ",", maxSplits: 1).last.map(String.init) ?? base64
        let pngData = try XCTUnwrap(Data(base64Encoded: payload))
        return try XCTUnwrap(NSBitmapImageRep(data: pngData))
      }

      let rep2x = try decodeBitmap(circleImage2x)
      XCTAssertEqual(rep2x.pixelsWide, 32)
      XCTAssertEqual(rep2x.pixelsHigh, 32)
      XCTAssertTrue(rep2x.hasAlpha)
      // Corner pixel (0, 0) should be transparent; center pixel (16, 16) should be opaque.
      let cornerAlpha = try XCTUnwrap(rep2x.colorAt(x: 0, y: 0)).alphaComponent
      let centerAlpha = try XCTUnwrap(rep2x.colorAt(x: 16, y: 16)).alphaComponent
      XCTAssertLessThan(cornerAlpha, 0.05)
      XCTAssertGreaterThan(centerAlpha, 0.9)

      // 3. Scale 1x produces 16x16 pixels.
      let circleImage1x = try XCTUnwrap(
        NativeAPI.Image.fromSwiftUIView(
          size: Size(width: 16, height: 16),
          scale: 1.0,
          colorScheme: .light
        ) {
          Circle().fill(SwiftUI.Color.blue).padding(2)
        }
      )
      defer { circleImage1x.dispose() }
      let rep1x = try decodeBitmap(circleImage1x)
      XCTAssertEqual(rep1x.pixelsWide, 16)
      XCTAssertEqual(rep1x.pixelsHigh, 16)

      // 4. Light vs Dark colorScheme produces distinct pixels for adaptive foreground.
      struct AdaptiveSquare: SwiftUI.View {
        @Environment(\.colorScheme) private var colorScheme
        var body: some SwiftUI.View {
          Rectangle().fill(colorScheme == .dark ? SwiftUI.Color.white : SwiftUI.Color.black)
        }
      }
      let lightIcon = try XCTUnwrap(
        NativeAPI.Image.fromSwiftUIView(
          size: Size(width: 12, height: 12),
          scale: 1.0,
          colorScheme: .light
        ) {
          AdaptiveSquare()
        }
      )
      let darkIcon = try XCTUnwrap(
        NativeAPI.Image.fromSwiftUIView(
          size: Size(width: 12, height: 12),
          scale: 1.0,
          colorScheme: .dark
        ) {
          AdaptiveSquare()
        }
      )
      defer {
        lightIcon.dispose()
        darkIcon.dispose()
      }
      let lightRep = try decodeBitmap(lightIcon)
      let darkRep = try decodeBitmap(darkIcon)
      let lightCenter = try XCTUnwrap(lightRep.colorAt(x: 6, y: 6)?.usingColorSpace(.deviceRGB))
      let darkCenter = try XCTUnwrap(darkRep.colorAt(x: 6, y: 6)?.usingColorSpace(.deviceRGB))
      XCTAssertLessThan(lightCenter.redComponent, 0.2)
      XCTAssertGreaterThan(darkCenter.redComponent, 0.8)

      // 5. Same NativeAPI.Image can be applied to a native MenuItem and a submenu MenuItem,
      //    and a nil icon leaves the MenuItem functional as text-only.
      let rootMenu = try XCTUnwrap(NativeAPI.Menu.create())
      let submenu = try XCTUnwrap(NativeAPI.Menu.create())
      let rootItem = try XCTUnwrap(NativeAPI.MenuItem.createWithLabelAndType("Favorite", type: .normal))
      let subItem = try XCTUnwrap(NativeAPI.MenuItem.createWithLabelAndType("Nested Favorite", type: .normal))
      let fallbackItem = try XCTUnwrap(NativeAPI.MenuItem.createWithLabelAndType("Text Only", type: .normal))
      defer {
        fallbackItem.dispose()
        subItem.dispose()
        rootItem.dispose()
        submenu.dispose()
        rootMenu.dispose()
      }

      rootItem.setIcon(circleImage2x)
      subItem.setIcon(circleImage2x)
      fallbackItem.setIcon(nil)

      submenu.addItem(subItem)
      rootItem.setSubmenu(submenu)
      rootMenu.addItem(rootItem)
      rootMenu.addItem(fallbackItem)

      XCTAssertNotNil(rootItem.icon)
      XCTAssertNotNil(subItem.icon)
      XCTAssertNil(fallbackItem.icon)
      XCTAssertEqual(fallbackItem.label, "Text Only")
      XCTAssertTrue(fallbackItem.isEnabled)
      var selected = false
      let listener = fallbackItem.addListener { event in
        if case .itemClicked = event { selected = true }
      }
      defer { _ = fallbackItem.removeListener(listener) }
      let raw = try XCTUnwrap(rootMenu.nativeObject)
      let menu = Unmanaged<NSMenu>.fromOpaque(raw).takeUnretainedValue()
      menu.performActionForItem(at: 1)
      XCTAssertTrue(selected)
    }
  }
#endif
