import CNativeAPI
import XCTest

#if os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)
  import Darwin
#elseif canImport(ucrt)
  import ucrt
#elseif canImport(Glibc)
  import Glibc
#elseif canImport(Musl)
  import Musl
#elseif canImport(Android)
  import Android
#endif

@testable import NativeAPI

final class FfiInvariantsTests: XCTestCase {
  #if !NATIVEAPI_EXCLUDE_BARCODE_SCANNER
  func testBarcodeFormatsPreserveCombinedBits() {
    let formats: BarcodeFormat = [.qrCode, .code128, .ean13]
    XCTAssertEqual(formats.rawValue, 1 | 16 | 256)
    XCTAssertEqual(BarcodeFormat(raw: formats.raw), formats)
    XCTAssertFalse(formats.contains(.aztec))
  }
  #endif

  func testStringListPreservesNullEntriesAsEmptyString() {
    // C16 regression: NULL elements in native_string_list_t represent "" and
    // must not be dropped via compactMap.
    let items = UnsafeMutablePointer<UnsafeMutablePointer<CChar>?>.allocate(capacity: 3)
    let first = strdup("a")
    let third = strdup("b")
    defer {
      free(first)
      free(third)
      items.deallocate()
    }
    items[0] = first
    items[1] = nil
    items[2] = third

    var raw = native_string_list_t()
    raw.items = items
    raw.count = 3

    XCTAssertEqual(nativeapiStringList(raw), ["a", "", "b"])
  }

  func testBorrowedHandleDisposeAndReleaseGuard() throws {
    // C19 regression: disposing or releasing a borrowed wrapper must not free
    // the underlying owned handle.
    let scope = "nativeapi-swift-invariants-\(UUID().uuidString)"
    let owned = try XCTUnwrap(Preferences.createWithScope(scope))
    defer {
      _ = owned.clear()
      owned.dispose()
    }

    let borrowed = Preferences(nativeHandle: owned.nativeHandle, ownsHandle: false)
    borrowed.dispose()

    XCTAssertTrue(owned.set("empty", value: ""))
    XCTAssertTrue(owned.contains("empty"))
    XCTAssertNotEqual(owned.get("empty", defaultValue: "fallback"), "fallback")
    XCTAssertTrue(owned.set("alive", value: "yes"))
    XCTAssertEqual(owned.get("alive", defaultValue: "no"), "yes")
  }

  func testClipboardRejectsNulIncludingRtf() {
    XCTAssertFalse(Clipboard.shared.writeText("a\0b"))
    XCTAssertFalse(Clipboard.shared.writeHtml("a\0b"))
    XCTAssertFalse(Clipboard.shared.writeRtf("{\\rtf1 a\0b}"))
    XCTAssertFalse(Clipboard.shared.write(ClipboardData(text: "\0", isConcealed: false, isLocalOnly: false)))
    XCTAssertFalse(Clipboard.shared.write(ClipboardData(rtf: "{\\rtf1 \0}", isConcealed: false, isLocalOnly: false)))
    XCTAssertFalse(Clipboard.shared.writeFilePaths(["/tmp/a\0b"]))
  }

  func testEventDeliveryInactiveAndInvalidHandle() {
    XCTAssertFalse(native_event_delivery_is_active(0))
    XCTAssertFalse(native_event_delivery_complete(0, false))

    let raw = native_clipboard_data_t()
    let data = ClipboardData(raw: raw)
    XCTAssertNil(data.image)
    XCTAssertEqual(data.filePaths, [])
  }

  func testAppInfoDataDirectoryPathReturnsNonEmptyPath() {
    let path = AppInfo.shared.dataDirectoryPath(
      macOSName: "NativeAPITest",
      windowsName: "NativeAPITest",
      linuxName: "nativeapi-test"
    )
    XCTAssertFalse(path.isEmpty)
  }

  func testBytesHelpersPreserveEmbeddedNulAndEmpty() {
    let payload = Data([0x00, 0x01, 0x00, 0xFF, 0x42, 0x00])
    var raw = nativeapiAllocBytes(payload)
    defer { nativeapiReleaseBytes(&raw) }
    XCTAssertEqual(nativeapiBytes(raw), payload)

    let view = native_bytes_view_t(data: raw.data, length: raw.length)
    XCTAssertEqual(nativeapiBytesView(view), payload)

    var emptyRaw = nativeapiAllocBytes(Data())
    defer { nativeapiReleaseBytes(&emptyRaw) }
    XCTAssertNil(emptyRaw.data)
    XCTAssertEqual(emptyRaw.length, 0)
    XCTAssertEqual(nativeapiBytes(emptyRaw), Data())
    XCTAssertEqual(nativeapiBytesView(native_bytes_view_t(data: nil, length: 0)), Data())
    free_native_bytes(native_bytes_t(data: nil, length: 0))
  }

  #if (os(macOS) || os(Linux) || os(Windows)) && !NATIVEAPI_EXCLUDE_APPLICATION
  func testApplicationGetEnvironmentVariable() {
    let app = Application.shared
    XCTAssertNotNil(app.getEnvironmentVariable("PATH"))
    XCTAssertNil(app.getEnvironmentVariable("NATIVEAPI_MISSING_ENVIRONMENT_VARIABLE_246"))

    // Embedded NUL must return nil rather than truncating at the C string boundary.
    XCTAssertNil(app.getEnvironmentVariable("PATH\0IGNORED"))
    XCTAssertNil(app.getEnvironmentVariable("PATH\0"))
    XCTAssertNil(app.getEnvironmentVariable("\0PATH"))
    XCTAssertNil(app.getEnvironmentVariable("\0"))
  }
  #endif

  #if (os(macOS) || os(Linux) || os(Windows)) && !NATIVEAPI_EXCLUDE_DEVICE_INFO
  func testDeviceInfoTouchInputConsistency() {
    let info = DeviceInfo.shared
    let supported = info.isTouchInputDetectionSupported()
    let hasTouch = info.hasTouchInput()
    if !supported {
      XCTAssertFalse(hasTouch)
    }
    #if os(macOS)
    XCTAssertTrue(supported)
    XCTAssertFalse(hasTouch)
    #endif
  }
  #endif
}
