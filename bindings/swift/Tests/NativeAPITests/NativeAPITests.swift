import XCTest
#if os(macOS)
  import AppKit
  import SwiftUI
#endif

@testable import NativeAPI

final class NativeAPITests: XCTestCase {
  func testSecureStorageInteractionPolicy() throws {
    let first = try XCTUnwrap(SecureStorage.createWithScope("nativeapi.test.policy"))
    let second = try XCTUnwrap(SecureStorage.createWithScope("nativeapi.test.policy"))
    XCTAssertTrue(first.isInteractionAllowed)
    first.setInteractionAllowed(false)
    first.setAccessibility(.whenUnlockedThisDeviceOnly)
    XCTAssertFalse(first.isInteractionAllowed)
    XCTAssertTrue(second.isInteractionAllowed)
    first.setInteractionAllowed(true)
    XCTAssertTrue(first.isInteractionAllowed)
  }

  func testPreferencesRoundTrip() throws {
    let preferences = try XCTUnwrap(Preferences.createWithScope("nativeapi-swift-tests"))
    defer { preferences.dispose() }

    let key = "nativeapi.swift.test.\(UUID().uuidString)"
    defer { _ = preferences.remove(key) }

    XCTAssertEqual(preferences.get(key, defaultValue: "absent"), "absent")
    XCTAssertTrue(preferences.set(key, value: "dark"))
    XCTAssertTrue(preferences.contains(key))
    XCTAssertEqual(preferences.get(key, defaultValue: "absent"), "dark")
    XCTAssertEqual(preferences.all[key], "dark")
    XCTAssertTrue(preferences.remove(key))
    XCTAssertEqual(preferences.get(key, defaultValue: "absent"), "absent")
  }

  func testDisplaysHaveGeometry() throws {
    let displays = DisplayManager.shared.getAll()
    XCTAssertFalse(displays.isEmpty, "a desktop session has at least one display")
    defer { displays.forEach { $0.dispose() } }

    let primary = try XCTUnwrap(DisplayManager.shared.getPrimary())
    defer { primary.dispose() }

    XCTAssertGreaterThan(primary.size.width, 0)
    XCTAssertGreaterThan(primary.size.height, 0)
    XCTAssertGreaterThan(primary.scaleFactor, 0)
    XCTAssertTrue(displays.contains { $0.id == primary.id })
  }

  func testColorHelpers() {
    XCTAssertEqual(Color.black.r, 0)
    XCTAssertEqual(Color.white.a, 255)
    XCTAssertEqual(Color.fromRgba(255, green: 0, blue: 0, alpha: 255).toRgba(), 0xFF00_00FF)
    XCTAssertEqual(Color.fromHex("#0000FF").toRgba(), 0x0000_FFFF)
  }

  func testKeyboardAcceleratorRoundTrip() {
    let accelerator = KeyboardAccelerator(modifiers: .meta, key: "k")
    XCTAssertFalse(accelerator.isEmpty)
    #if os(macOS)
      XCTAssertEqual(accelerator.toString(), "Cmd+k")
    #elseif os(Windows)
      XCTAssertEqual(accelerator.toString(), "Win+k")
    #else
      XCTAssertEqual(accelerator.toString(), "Super+k")
    #endif

    let combined = KeyboardAccelerator(modifiers: [.meta, .shift], key: "k")
    XCTAssertEqual(combined.modifiers.rawValue, 9)
    XCTAssertTrue(combined.toString()?.contains("Shift") == true)
  }

  @MainActor
  func testRunLoopTimerFiresAndInvalidatesReentrantly() {
    var ticks = 0
    var mainQueueRan = false
    var timer: RunLoopTimer?
    #if os(macOS)
      let fired = expectation(description: "RunLoopTimer fires and stops cleanly")
      timer = RunLoopTimer(milliseconds: 10) {
        ticks += 1
        if ticks == 2 {
          timer?.invalidate()
          DispatchQueue.main.async {
            mainQueueRan = true
            fired.fulfill()
          }
        }
      }
      wait(for: [fired], timeout: 2.0)
      RunLoop.main.run(until: Date().addingTimeInterval(0.05))
    #else
      var stopper: RunLoopTimer?
      timer = RunLoopTimer(milliseconds: 10) {
        ticks += 1
        if ticks == 2 {
          timer?.invalidate()
          DispatchQueue.main.async {
            mainQueueRan = true
          }
          stopper = RunLoopTimer(milliseconds: 30) {
            stopper?.invalidate()
            Application.shared.quit(0)
          }
        }
      }
      XCTAssertEqual(Application.shared.run(), 0)
    #endif
    XCTAssertEqual(ticks, 2)
    XCTAssertTrue(mainQueueRan)
  }

  @MainActor
  func testViewTypographyBorderedAccessibilityAndResize() throws {
    let container = try XCTUnwrap(View.create())
    defer { container.dispose() }
    container.setFrame(Rectangle(x: 0, y: 0, width: 120, height: 80))

    var resizedSizes: [Size] = []
    let listenerId = container.addListener { event in
      if case let .resized(_, newSize) = event {
        resizedSizes.append(newSize)
      }
    }
    defer { _ = container.removeListener(listenerId) }

    container.setFrame(Rectangle(x: 0, y: 0, width: 240, height: 140))
    XCTAssertEqual(resizedSizes.last?.width, 240)
    XCTAssertEqual(resizedSizes.last?.height, 140)

    container.setAccessibilityLabel("Primary toolbar")
    XCTAssertEqual(container.accessibilityLabel, "Primary toolbar")
    container.setAccessibilityLabel(nil)
    XCTAssertNil(container.accessibilityLabel)

    let label = try XCTUnwrap(Label.create("Hello"))
    defer { label.dispose() }
    label.setFontFamily("Menlo")
    label.setFontWeight(700)
    XCTAssertEqual(label.fontFamily, "Menlo")
    XCTAssertEqual(label.fontWeight, 700)

    let button = try XCTUnwrap(Button.create("Save"))
    defer { button.dispose() }
    button.setFontSize(15)
    button.setFontFamily("Helvetica")
    button.setFontWeight(600)
    XCTAssertEqual(button.fontSize, 15, accuracy: 0.5)
    XCTAssertEqual(button.fontFamily, "Helvetica")
    XCTAssertEqual(button.fontWeight, 600)

    let field = try XCTUnwrap(TextField.create("Draft"))
    defer { field.dispose() }
    XCTAssertTrue(field.isBordered)
    field.setBordered(false)
    XCTAssertFalse(field.isBordered)
    field.setFontFamily("Menlo")
    field.setFontSize(13)
    field.setFontWeight(500)
    XCTAssertEqual(field.fontFamily, "Menlo")
    XCTAssertEqual(field.fontWeight, 500)
  }

  #if os(macOS)
    @MainActor
    func testSetNonActivatingPreservesKVOForHostingViewsAndPanels() throws {
      _ = NSApplication.shared

      // 1. Plain NSWindow subclass with an attached NSHostingView (mirroring frameless
      //    overlays): SetNonActivating(true) must disable main-window eligibility without
      //    corrupting KVO bookkeeping when contentView is later replaced or deallocated.
      final class KeyCapableWindow: NSWindow {
        override var canBecomeKey: Bool { true }
        override var canBecomeMain: Bool { true }
      }
      try autoreleasepool {
        let nsWindow = KeyCapableWindow(
          contentRect: NSRect(x: 0, y: 0, width: 240, height: 160),
          styleMask: [.borderless],
          backing: .buffered,
          defer: false
        )
        nsWindow.isReleasedWhenClosed = false
        nsWindow.contentView = NSHostingView(rootView: Text("First"))

        let native = try XCTUnwrap(
          Window.createWithNativeWindow(Unmanaged.passUnretained(nsWindow).toOpaque()))
        defer { native.dispose() }

        let asNSWindow: NSWindow = nsWindow
        XCTAssertFalse(native.isNonActivating)
        XCTAssertTrue(asNSWindow.canBecomeMain)
        native.setNonActivating(true)
        XCTAssertTrue(native.isNonActivating)
        XCTAssertFalse(asNSWindow.canBecomeMain)

        // Previously threw NSRangeException inside NSHostingView.viewWillMove(toWindow:).
        nsWindow.contentView = NSHostingView(rootView: Text("Second"))
        nsWindow.contentView = nil

        native.setNonActivating(false)
        XCTAssertFalse(native.isNonActivating)
        XCTAssertTrue(asNSWindow.canBecomeMain)
        nsWindow.close()
      }

      // 2. Caller-supplied NSPanel keeps full NSWindowStyleMaskNonactivatingPanel and KVO intact.
      try autoreleasepool {
        let panel = NSPanel(
          contentRect: NSRect(x: 0, y: 0, width: 240, height: 160),
          styleMask: [.borderless],
          backing: .buffered,
          defer: false
        )
        panel.isReleasedWhenClosed = false
        panel.contentView = NSHostingView(rootView: Text("Panel A"))

        let native = try XCTUnwrap(
          Window.createWithNativeWindow(Unmanaged.passUnretained(panel).toOpaque()))
        defer { native.dispose() }

        native.setNonActivating(true)
        XCTAssertTrue(native.isNonActivating)
        XCTAssertTrue(panel.styleMask.contains(.nonactivatingPanel))
        XCTAssertFalse(panel.hidesOnDeactivate)
        XCTAssertFalse(panel.canBecomeMain)

        panel.contentView = NSHostingView(rootView: Text("Panel B"))
        panel.contentView = nil

        native.setNonActivating(false)
        XCTAssertFalse(native.isNonActivating)
        XCTAssertFalse(panel.styleMask.contains(.nonactivatingPanel))
        panel.close()
      }

      // 3. NativeAPI-created Window supports full non-activating panel style without class swaps.
      try autoreleasepool {
        let native = try XCTUnwrap(Window.create())
        defer { native.dispose() }
        let raw = try XCTUnwrap(native.nativeObject)
        let nsWindow = Unmanaged<NSWindow>.fromOpaque(raw).takeUnretainedValue()
        nsWindow.isReleasedWhenClosed = false
        nsWindow.contentView = NSHostingView(rootView: Text("Created A"))

        XCTAssertFalse(native.isNonActivating)
        XCTAssertFalse(nsWindow.styleMask.contains(.nonactivatingPanel))

        native.setNonActivating(true)
        XCTAssertTrue(native.isNonActivating)
        XCTAssertTrue(nsWindow.styleMask.contains(.nonactivatingPanel))
        XCTAssertFalse(nsWindow.canBecomeMain)

        nsWindow.contentView = NSHostingView(rootView: Text("Created B"))
        nsWindow.contentView = nil

        native.setNonActivating(false)
        XCTAssertFalse(native.isNonActivating)
        XCTAssertFalse(nsWindow.styleMask.contains(.nonactivatingPanel))
        nsWindow.close()
      }
    }
  #endif

  func testAudioCapturerOptionsAndPcmCallback() throws {
    let capturer = try XCTUnwrap(AudioCapturer.create())
    defer { capturer.dispose() }

    XCTAssertEqual(capturer.sampleRate, 48_000)
    XCTAssertEqual(capturer.channelCount, 2)
    XCTAssertFalse(capturer.isActive)
    XCTAssertFalse(capturer.isPaused)

    XCTAssertTrue(capturer.setPcmCallback { _ in })
    XCTAssertTrue(capturer.clearPcmCallback())

    // Invalid format and conflicting target options must be rejected without starting.
    XCTAssertFalse(
      capturer.startWithOptions(AudioCaptureOptions(sampleRate: 7_999, channelCount: 1))
    )
    XCTAssertFalse(
      capturer.startWithOptions(AudioCaptureOptions(sampleRate: 16_000, channelCount: 3))
    )
    XCTAssertFalse(
      capturer.startWithOptions(
        AudioCaptureOptions(
          processId: 123,
          applicationIdentifier: "com.google.Chrome",
          sampleRate: 16_000,
          channelCount: 1,
          deliverOnAudioThread: true
        )
      )
    )
    XCTAssertFalse(capturer.isActive)
  }

  #if os(macOS)
    @MainActor
    func testWindowCaptureContentImage() throws {
      _ = NSApplication.shared

      // 1. Offscreen NSWindow hosting a SwiftUI view (no Screen Recording permission needed).
      try autoreleasepool {
        let nsWindow = NSWindow(
          contentRect: NSRect(x: 0, y: 0, width: 200, height: 120),
          styleMask: [.borderless],
          backing: .buffered,
          defer: false
        )
        nsWindow.isReleasedWhenClosed = false
        nsWindow.contentView = NSHostingView(
          rootView: SwiftUI.Color.blue.frame(width: 200, height: 120)
        )

        let native = try XCTUnwrap(
          Window.createWithNativeWindow(Unmanaged.passUnretained(nsWindow).toOpaque()))
        defer { native.dispose() }

        let image = try XCTUnwrap(native.captureContentImage())
        defer { image.dispose() }
        XCTAssertGreaterThanOrEqual(image.size.width, 200)
        XCTAssertGreaterThanOrEqual(image.size.height, 120)
        let rgba = image.decodeOrientedRgba(0)
        XCTAssertGreaterThanOrEqual(rgba.width, 200)
        XCTAssertGreaterThanOrEqual(rgba.height, 120)
        XCTAssertFalse(rgba.pixels.isEmpty)

        nsWindow.close()
        XCTAssertNil(native.captureContentImage())
      }

      // 2. NativeAPI-created Window with a NativeAPI View child.
      try autoreleasepool {
        let window = try XCTUnwrap(Window.create())
        defer { window.dispose() }
        window.setContentSize(Size(width: 160, height: 100))
        let root = try XCTUnwrap(window.contentView)
        defer { root.dispose() }
        let child = try XCTUnwrap(View.create())
        defer { child.dispose() }
        child.setFrame(Rectangle(x: 0, y: 0, width: 160, height: 100))
        child.setBackgroundColor(NativeAPI.Color.fromRgba(220, green: 40, blue: 30, alpha: 255))
        root.addSubview(child)

        let image = try XCTUnwrap(window.captureContentImage())
        defer { image.dispose() }
        XCTAssertGreaterThanOrEqual(image.size.width, 160)
        XCTAssertGreaterThanOrEqual(image.size.height, 100)
      }
    }
  #elseif os(Windows)
    func testWindowCaptureContentImage() throws {
      let window = try XCTUnwrap(Window.create())
      defer { window.dispose() }
      window.setContentSize(Size(width: 180, height: 120))
      window.setBackgroundColor(NativeAPI.Color.fromRgba(220, green: 40, blue: 30, alpha: 255))
      window.show()
      let image = try XCTUnwrap(window.captureContentImage())
      defer { image.dispose() }
      XCTAssertGreaterThan(image.size.width, 0)
      XCTAssertGreaterThan(image.size.height, 0)
    }
  #endif

  func testShortcutManagerAliases() {
    let manager = ShortcutManager.shared
    let validAccelerators = [
      "Command+Option+Return",
      "Opt+UpArrow",
      "CmdOrCtrl+Escape",
      "Win+DownArrow",
      "Windows+LeftArrow",
      "Ctrl+RightArrow",
      "Ctrl+DeleteForward",
      "Ctrl+Keypad0",
      "Ctrl+Keypad9",
      "Ctrl+KeypadDecimal",
      "Ctrl+KeypadPlus",
      "Ctrl+KeypadMinus",
      "Ctrl+KeypadMultiply",
      "Ctrl+KeypadDivide",
      "Ctrl+KeypadEnter",
      "Command + Option + K",
    ]
    for accel in validAccelerators {
      XCTAssertTrue(manager.isValidAccelerator(accel), "Expected valid accelerator: \(accel)")
    }
    XCTAssertFalse(manager.isValidAccelerator("Opt"))
    XCTAssertFalse(manager.isValidAccelerator("Ctrl+"))
    XCTAssertFalse(manager.isValidAccelerator("Ctrl Shift A"))
  }

  #if !NATIVEAPI_EXCLUDE_SPEECH_SYNTHESIZER
    func testSpeechSynthesizerLifecycle() throws {
      let synth = try XCTUnwrap(SpeechSynthesizer.create())
      defer { synth.dispose() }
      XCTAssertEqual(synth.state, .idle)
      XCTAssertFalse(synth.isSpeaking)
      XCTAssertFalse(synth.isPaused)
      let options = SpeechSynthesisOptions(language: "en-US", voiceId: nil, rate: 1.0, pitch: 1.0, volume: 1.0)
      XCTAssertFalse(synth.speak("", options: options))
      XCTAssertFalse(synth.pause())
      XCTAssertFalse(synth.resume())
      XCTAssertFalse(synth.stop())
      let voices = synth.availableVoices
      for voice in voices {
        voice.dispose()
      }
      if !SpeechSynthesizer.isSupported() {
        XCTAssertTrue(voices.isEmpty)
      }
    }
  #endif

  #if !NATIVEAPI_EXCLUDE_SPEECH_RECOGNIZER
    func testSpeechRecognizerLifecycle() throws {
      let rec = try XCTUnwrap(SpeechRecognizer.create())
      defer { rec.dispose() }
      XCTAssertFalse(rec.isListening)
      XCTAssertEqual(rec.transcript ?? "", "")
      XCTAssertEqual(rec.audioLevel, 0.0, accuracy: 1e-6)
      rec.stop()
      rec.cancel()
      if !SpeechRecognizer.isSupported() {
        XCTAssertEqual(rec.authorizationStatus, .unavailable)
        let exp = expectation(description: "requestAuthorization delivers unavailable")
        rec.requestAuthorization { result in
          XCTAssertEqual(result.status, .unavailable)
          exp.fulfill()
        }
        wait(for: [exp], timeout: 5.0)
        let opts = SpeechRecognitionOptions(language: "en-US", reportPartialResults: true, enableAudioLevel: true)
        XCTAssertFalse(rec.start(opts))
      }
    }
  #endif

  #if !NATIVEAPI_EXCLUDE_MEDIA_PICKER
    func testMediaPickerSurfaceAndUnsupportedCamera() {
      let picker = MediaPicker.shared
      #if os(macOS)
        XCTAssertTrue(picker.isSupported())
        XCTAssertFalse(picker.isCameraSupported())
      #elseif os(WASI)
        XCTAssertFalse(picker.isSupported())
        XCTAssertFalse(picker.isCameraSupported())
      #endif

      let pickOpts = MediaPickOptions(
        filter: .images,
        maxSelection: 1,
        includeLivePhoto: false,
        maxDimensionPx: 1024,
        imageQuality: 0.9
      )
      XCTAssertEqual(pickOpts.filter, .images)
      XCTAssertEqual(pickOpts.maxSelection, 1)
      XCTAssertFalse(pickOpts.includeLivePhoto)
      XCTAssertEqual(pickOpts.maxDimensionPx, 1024)
      XCTAssertEqual(pickOpts.imageQuality, 0.9, accuracy: 1e-6)

      if !picker.isCameraSupported() {
        let captureOpts = CameraCaptureOptions(
          captureType: .image,
          preferredCamera: .rear,
          maxVideoDurationSeconds: 60.0,
          imageQuality: 0.9
        )
        let exp = expectation(description: "captureFromCamera returns unsupported")
        picker.captureFromCamera(captureOpts) { result in
          XCTAssertEqual(result.status, .unsupported)
          XCTAssertNil(result.asset)
          exp.fulfill()
        }
        wait(for: [exp], timeout: 5.0)
      }
    }
  #endif
}
