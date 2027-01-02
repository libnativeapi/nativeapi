import XCTest
import NativeAPI
#if os(macOS)
import AppKit
#endif

final class DesktopUtilitiesTests: XCTestCase {
  func testNonActivatingKeyboardInput() {
    #if os(macOS)
      XCTAssertTrue(NativeAPI.Window.supportsNonActivatingKeyboardInput)
    #else
      XCTAssertFalse(NativeAPI.Window.supportsNonActivatingKeyboardInput)
    #endif
  }

  func testFileManagerRevealTarget() {
    #if os(macOS)
      XCTAssertEqual(NativeAPI.FileManager.revealTarget, .finder)
    #elseif os(Windows)
      XCTAssertEqual(NativeAPI.FileManager.revealTarget, .fileExplorer)
    #else
      XCTAssertEqual(NativeAPI.FileManager.revealTarget, .fileManager)
    #endif
  }

  func testNewMenuItemRolesAndValidationWriteback() throws {
    let roles: [MenuItemRole] = [
      .findAndReplace,
      .jumpToSelection,
      .checkGrammarWithSpelling,
      .correctSpellingAutomatically,
      .showSubstitutions,
      .smartCopyPaste,
      .smartQuotes,
      .smartDashes,
      .smartLinks,
      .dataDetectors,
      .textReplacement,
      .uppercase,
      .lowercase,
      .capitalize,
      .startSpeaking,
      .stopSpeaking,
    ]
    let item = try XCTUnwrap(MenuItem.createWithLabelAndType("Action", type: .normal))
    defer { item.dispose() }
    #if os(macOS)
      for role in roles {
        XCTAssertTrue(item.setRole(role))
        XCTAssertEqual(item.role, role)
      }
      XCTAssertTrue(item.setRole(.none))

      let menu = try XCTUnwrap(Menu.create())
      defer { menu.dispose() }
      menu.addItem(item)

      var allow = false
      var desiredState: MenuItemState = .unchecked
      var menuSawValidation = false
      _ = menu.addListener { event in
        if case .itemValidating(let itemId) = event, itemId == item.id {
          menuSawValidation = true
        }
      }
      _ = item.addListener { event in
        if case .itemValidating = event {
          item.setEnabled(allow)
          item.setState(desiredState)
        }
      }
      if let rawPtr = menu.nativeObject {
        let nsMenu = Unmanaged<NSMenu>.fromOpaque(rawPtr).takeUnretainedValue()
        nsMenu.update()
        XCTAssertTrue(menuSawValidation)
        XCTAssertFalse(item.isEnabled)
        XCTAssertEqual(item.state, .unchecked)

        allow = true
        desiredState = .checked
        nsMenu.update()
        XCTAssertTrue(item.isEnabled)
        XCTAssertEqual(item.state, .checked)
      } else {
        XCTFail("Expected non-nil native NSMenu pointer")
      }
    #else
      XCTAssertEqual(roles.count, 16)
    #endif
  }

  func testClipboardScopeHasImageFileWithoutDecoding() throws {
    guard ClipboardScope.isSupported() else { return }
    let scope = try XCTUnwrap(ClipboardScope.createUnique())
    defer {
      scope.release()
      scope.dispose()
    }
    XCTAssertFalse(scope.hasImageFile)
    XCTAssertTrue(scope.writeText("hello"))
    XCTAssertFalse(scope.hasImageFile)
    XCTAssertTrue(scope.writeFilePaths(["/tmp/nativeapi-swift-test-note.txt"]))
    XCTAssertTrue(scope.hasFilePaths)
    XCTAssertFalse(scope.hasImageFile)
    XCTAssertTrue(
      scope.writeFilePaths([
        "/tmp/nativeapi-swift-test-note.txt",
        "/tmp/nativeapi-swift-test-shot.WEBP",
      ])
    )
    XCTAssertTrue(scope.hasImageFile)
    XCTAssertTrue(scope.clear())
    XCTAssertFalse(scope.hasImageFile)
  }

  func testDropTargetValidatingHandlerAndReleaseTemporaryFiles() throws {
    guard DropTarget.isSupported() else { return }
    let window = try XCTUnwrap(Window.create())
    defer { window.dispose() }
    let target = try XCTUnwrap(DropTarget.create(window))
    defer { target.dispose() }
    let listenerId = target.setValidatingHandler { _ in true }
    XCTAssertNotEqual(listenerId, 0)
    target.releaseTemporaryFiles()
    XCTAssertTrue(target.removeListener(listenerId))
  }

  func testLaunchAtLoginCreateWithIdAndDisplayName() throws {
    let launch = try XCTUnwrap(
      LaunchAtLogin.createWithIdAndDisplayName(
        "com.example.nativeapi.swift.test",
        displayName: "NativeAPI Swift Test"
      )
    )
    defer { launch.dispose() }
    XCTAssertEqual(launch.id, "com.example.nativeapi.swift.test")
    XCTAssertEqual(launch.displayName, "NativeAPI Swift Test")
    _ = launch.isEnabled
  }

  func testFileDialogAndAccessibilitySignatures() {
    let openSettings: () -> Bool = AccessibilityManager.shared.openPermissionSettings
    let hasImageFile: () -> Bool = Clipboard.shared.hasImageFile
    XCTAssertNotNil(openSettings as Any)
    XCTAssertNotNil(hasImageFile as Any)

    let openFileFn: @MainActor ([String], Window?, String?, String?) async -> URL? =
      FileDialog.openFile(allowedTypes:parentWindow:prompt:message:)
    let openFilesFn: @MainActor ([String], Window?, String?, String?) async -> [URL] =
      FileDialog.openFiles(allowedTypes:parentWindow:prompt:message:)
    let saveFileFn: @MainActor (String?, [String], Window?, String?, String?) async -> URL? =
      FileDialog.saveFile(suggestedFileName:allowedTypes:parentWindow:prompt:message:)
    XCTAssertNotNil(openFileFn as Any)
    XCTAssertNotNil(openFilesFn as Any)
    XCTAssertNotNil(saveFileFn as Any)
  }

  func testWindowIsPositioningSupported() {
    #if os(macOS) || os(Windows)
      XCTAssertTrue(Window.isPositioningSupported())
    #elseif os(iOS) || os(Android) || os(WASI)
      XCTAssertFalse(Window.isPositioningSupported())
    #else
      _ = Window.isPositioningSupported()
    #endif
  }
}
