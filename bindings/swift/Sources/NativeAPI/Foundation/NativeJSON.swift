#if canImport(FoundationEssentials) && !(os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS))
  import FoundationEssentials
#elseif canImport(Foundation)
  import Foundation
#elseif canImport(FoundationEssentials)
  import FoundationEssentials
#endif

#if canImport(Foundation) || canImport(FoundationEssentials)
/// Minimal Swift-only `Codable` JSON bridge exposing only standard library types.
public enum NativeJSON {
  /// Encodes a `Codable` value into UTF-8 JSON bytes.
  public static func encode<T: Encodable>(_ value: T) throws -> [UInt8] {
    let data = try JSONEncoder().encode(value)
    return Array(data)
  }

  /// Decodes a `Codable` value from a sequence of UTF-8 JSON bytes.
  public static func decode<T: Decodable, Bytes: Sequence>(
    _ type: T.Type,
    from bytes: Bytes
  ) throws -> T where Bytes.Element == UInt8 {
    let data: Data
    if let existing = bytes as? Data {
      data = existing
    } else {
      data = Data(bytes)
    }
    return try JSONDecoder().decode(type, from: data)
  }
}
#endif
