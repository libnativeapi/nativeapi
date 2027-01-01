import XCTest
import NativeAPI
#if canImport(Foundation)
  import Foundation
#elseif canImport(FoundationEssentials)
  import FoundationEssentials
#endif

#if canImport(Foundation) || canImport(FoundationEssentials)
final class NativeJSONTests: XCTestCase {
  private struct Profile: Codable, Equatable {
    let id: Int
    let name: String
    let active: Bool
    let tags: [String]
    let note: String?
  }

  private indirect enum Payload: Codable, Equatable {
    case empty
    case number(Double)
    case text(String)
    case list([Payload])
    case tagged(label: String, child: Payload)
  }

  func testEncodeAndDecodeStructRoundTrip() throws {
    let original = Profile(
      id: 42,
      name: "nativeapi",
      active: true,
      tags: ["swift", "json"],
      note: nil
    )

    let bytes: [UInt8] = try NativeJSON.encode(original)
    XCTAssertFalse(bytes.isEmpty)

    let decoded = try NativeJSON.decode(Profile.self, from: bytes)
    XCTAssertEqual(decoded, original)
  }

  func testRecursiveCodableEnumPayloadRoundTrip() throws {
    let original: Payload = .tagged(
      label: "root",
      child: .list([
        .empty,
        .number(3.5),
        .text("leaf"),
        .tagged(label: "nested", child: .list([.text("deep"), .number(-1)])),
      ])
    )

    let bytes = try NativeJSON.encode(original)
    let decoded = try NativeJSON.decode(Payload.self, from: bytes)
    XCTAssertEqual(decoded, original)
  }

  func testUnicodeRoundTrip() throws {
    let original = Profile(
      id: 7,
      name: "中文 / café / 🚀👨‍👩‍👧‍👦",
      active: false,
      tags: ["line1\n\"quoted\"\\slash\t", "日本語", "한국어"],
      note: "Ω≈ç√∫˜µ≤≥÷"
    )

    let bytes = try NativeJSON.encode(original)
    let decoded = try NativeJSON.decode(Profile.self, from: bytes)
    XCTAssertEqual(decoded, original)
  }

  func testDecodeFromDataAndOtherByteSequences() throws {
    let original = Profile(
      id: 9,
      name: "sequences",
      active: true,
      tags: ["data", "slice", "utf8"],
      note: "ok"
    )

    let bytes = try NativeJSON.encode(original)

    let data = Data(bytes)
    XCTAssertEqual(try NativeJSON.decode(Profile.self, from: data), original)

    let slice = bytes[...]
    XCTAssertEqual(try NativeJSON.decode(Profile.self, from: slice), original)

    let lazySeq = AnySequence(bytes)
    XCTAssertEqual(try NativeJSON.decode(Profile.self, from: lazySeq), original)

    let jsonString = try XCTUnwrap(String(bytes: bytes, encoding: .utf8))
    XCTAssertEqual(try NativeJSON.decode(Profile.self, from: jsonString.utf8), original)
  }

  func testMalformedInputsThrow() {
    let empty: [UInt8] = []
    XCTAssertThrowsError(try NativeJSON.decode(Profile.self, from: empty))

    let truncated = Array("{\"id\":1,\"name\":".utf8)
    XCTAssertThrowsError(try NativeJSON.decode(Profile.self, from: truncated))

    let invalidSyntax = Array("not json at all".utf8)
    XCTAssertThrowsError(try NativeJSON.decode(Profile.self, from: invalidSyntax))

    let invalidUTF8: [UInt8] = [0xFF, 0xFE, 0xFD]
    XCTAssertThrowsError(try NativeJSON.decode(Profile.self, from: invalidUTF8))

    let typeMismatch = Array("{\"id\":\"wrong\",\"name\":\"x\",\"active\":true,\"tags\":[]}".utf8)
    XCTAssertThrowsError(try NativeJSON.decode(Profile.self, from: typeMismatch))
  }
}
#endif
