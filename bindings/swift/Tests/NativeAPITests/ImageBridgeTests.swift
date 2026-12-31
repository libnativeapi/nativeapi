import XCTest
@testable import NativeAPI

#if canImport(SwiftUI)
  import SwiftUI
#endif
#if canImport(CoreGraphics) && canImport(ImageIO)
  import CoreGraphics
  import ImageIO
#endif

final class ImageBridgeTests: XCTestCase {
  #if canImport(CoreGraphics) && canImport(ImageIO)
    private func makeTestImageData(
      width: Int,
      height: Int,
      typeIdentifier: CFString,
      exifOrientation: Int? = nil
    ) throws -> Data {
      var rgba = [UInt8](repeating: 255, count: width * height * 4)
      for y in 0..<height {
        for x in 0..<width {
          let idx = (y * width + x) * 4
          if x < width / 2 {
            rgba[idx + 0] = 245
            rgba[idx + 1] = 15
            rgba[idx + 2] = 20
          } else {
            rgba[idx + 0] = 15
            rgba[idx + 1] = 30
            rgba[idx + 2] = 245
          }
          rgba[idx + 3] = 255
        }
      }

      let colorSpace = CGColorSpaceCreateDeviceRGB()
      let bitmapInfo = CGBitmapInfo.byteOrder32Big.rawValue | CGImageAlphaInfo.premultipliedLast.rawValue
      guard let context = CGContext(
        data: &rgba,
        width: width,
        height: height,
        bitsPerComponent: 8,
        bytesPerRow: width * 4,
        space: colorSpace,
        bitmapInfo: bitmapInfo
      ),
        let cgImage = context.makeImage()
      else {
        XCTFail("Failed to construct CGImage")
        return Data()
      }

      let out = NSMutableData()
      guard let dest = CGImageDestinationCreateWithData(out as CFMutableData, typeIdentifier, 1, nil) else {
        XCTFail("Failed to create CGImageDestination")
        return Data()
      }
      var props: [CFString: Any] = [:]
      if let exifOrientation {
        props[kCGImagePropertyOrientation] = exifOrientation
      }
      if typeIdentifier == ("public.jpeg" as CFString) {
        props[kCGImageDestinationLossyCompressionQuality] = 0.98
      }
      CGImageDestinationAddImage(dest, cgImage, props.isEmpty ? nil : (props as CFDictionary))
      XCTAssertTrue(CGImageDestinationFinalize(dest))
      return out as Data
    }

    func testFromBytesToPNGDataAndThumbnail() throws {
      XCTAssertNil(NativeAPI.Image.fromBytes(Data()))
      XCTAssertNil(NativeAPI.Image.fromBytes(Data([0x01, 0x02, 0x03])))

      let png = try makeTestImageData(width: 48, height: 24, typeIdentifier: "public.png" as CFString)
      let image = try XCTUnwrap(NativeAPI.Image.fromBytes(png))
      XCTAssertEqual(image.format, "PNG")
      XCTAssertEqual(image.size.width, 48, accuracy: 0.5)
      XCTAssertEqual(image.size.height, 24, accuracy: 0.5)

      let encoded = try XCTUnwrap(image.toPNGData())
      XCTAssertGreaterThan(encoded.count, 8)
      XCTAssertEqual(Array(encoded.prefix(4)), [0x89, 0x50, 0x4E, 0x47])

      XCTAssertNil(image.makeThumbnail(maxPixelSize: 0))
      XCTAssertNil(image.makeThumbnail(maxPixelSize: -4))

      let thumb = try XCTUnwrap(image.makeThumbnail(maxPixelSize: 24))
      XCTAssertEqual(thumb.size.width, 24, accuracy: 0.5)
      XCTAssertEqual(thumb.size.height, 12, accuracy: 0.5)

      let noUpscale = try XCTUnwrap(image.makeThumbnail(maxPixelSize: 128))
      XCTAssertEqual(noUpscale.size.width, 48, accuracy: 0.5)
      XCTAssertEqual(noUpscale.size.height, 24, accuracy: 0.5)
    }

    func testDecodeOrientedRGBAWithExifOrientation6() throws {
      let jpeg = try makeTestImageData(
        width: 40,
        height: 20,
        typeIdentifier: "public.jpeg" as CFString,
        exifOrientation: 6
      )
      let image = try XCTUnwrap(NativeAPI.Image.fromBytes(jpeg))
      XCTAssertEqual(image.format, "JPEG")

      XCTAssertNil(image.decodeOrientedRGBA(maxDimension: -1))

      let upright = try XCTUnwrap(image.decodeOrientedRGBA())
      XCTAssertEqual(upright.width, 20)
      XCTAssertEqual(upright.height, 40)
      XCTAssertEqual(upright.pixels.count, 20 * 40 * 4)

      // Raw left half (red) rotates 90° CW into top half; raw right half (blue) becomes bottom half.
      let topIndex = (10 * 20 + 10) * 4
      let bottomIndex = (30 * 20 + 10) * 4
      XCTAssertGreaterThan(upright.pixels[topIndex + 0], 200)
      XCTAssertLessThan(upright.pixels[topIndex + 2], 60)
      XCTAssertLessThan(upright.pixels[bottomIndex + 0], 60)
      XCTAssertGreaterThan(upright.pixels[bottomIndex + 2], 200)

      let scaled = try XCTUnwrap(image.decodeOrientedRGBA(maxDimension: 16))
      XCTAssertEqual(scaled.width, 8)
      XCTAssertEqual(scaled.height, 16)
      XCTAssertEqual(scaled.pixels.count, 8 * 16 * 4)
    }
  #endif

  #if os(macOS) && canImport(SwiftUI)
    @MainActor
    func testSwiftUIImageBridgeAndIsOpaque() throws {
      let transparent = try XCTUnwrap(
        NativeAPI.Image.fromSwiftUIView(
          size: CGSize(width: 20, height: 20),
          scale: 1.0,
          isOpaque: false
        ) {
          SwiftUI.Color.clear
        }
      )
      XCTAssertNotNil(transparent.swiftUIImage)
      let transparentBuffer = try XCTUnwrap(transparent.decodeOrientedRGBA())
      XCTAssertEqual(transparentBuffer.width, 20)
      XCTAssertEqual(transparentBuffer.height, 20)
      let centerIdx = (10 * 20 + 10) * 4
      XCTAssertEqual(transparentBuffer.pixels[centerIdx + 3], 0)

      let opaque = try XCTUnwrap(
        NativeAPI.Image.fromSwiftUIView(
          size: NativeAPI.Size(width: 20, height: 20),
          scale: 1.0,
          isOpaque: true
        ) {
          SwiftUI.Color.clear
        }
      )
      XCTAssertNotNil(opaque.swiftUIImage)
      let opaqueBuffer = try XCTUnwrap(opaque.decodeOrientedRGBA())
      XCTAssertEqual(opaqueBuffer.pixels[centerIdx + 3], 255)
    }
  #endif
}
