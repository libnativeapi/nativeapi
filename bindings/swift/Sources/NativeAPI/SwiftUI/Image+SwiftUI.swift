#if canImport(Darwin) && canImport(SwiftUI) && !NATIVEAPI_EXCLUDE_IMAGE
  import SwiftUI
  #if canImport(AppKit)
    import AppKit
  #endif
  #if canImport(ImageIO)
    import ImageIO
  #endif

  extension NativeAPI.Image {
    /// Renders a SwiftUI view into a transparent-background PNG and returns a
    /// `NativeAPI.Image` via `Image.fromBase64(_:)`, respecting target logical
    /// `size`, display `scale`, alpha channel, and optional `colorScheme`.
    ///
    /// Returns `nil` if `size` or `scale` is non-positive/non-finite or if the
    /// platform cannot rasterize the view, allowing callers (such as `MenuItem`)
    /// to fall back cleanly to text-only presentation.
    @MainActor
    public static func fromSwiftUIView<Content: SwiftUI.View>(
      size: CGSize,
      scale: CGFloat = 2.0,
      colorScheme: SwiftUI.ColorScheme? = nil,
      @SwiftUI.ViewBuilder content: () -> Content
    ) -> NativeAPI.Image? {
      guard
        size.width.isFinite, size.height.isFinite, scale.isFinite,
        size.width > 0, size.height > 0, scale > 0,
        Int(exactly: (size.width * scale).rounded()) != nil,
        Int(exactly: (size.height * scale).rounded()) != nil
      else {
        return nil
      }

      #if os(macOS) && canImport(AppKit) && canImport(ImageIO)
        let framed = content().frame(width: size.width, height: size.height)
        let rootView: AnyView
        if let colorScheme {
          rootView = AnyView(framed.environment(\.colorScheme, colorScheme))
        } else {
          rootView = AnyView(framed)
        }

        let cgImage: CGImage?
        if #available(macOS 13.0, *) {
          let renderer = ImageRenderer(content: rootView)
          renderer.proposedSize = ProposedViewSize(size)
          renderer.scale = scale
          renderer.isOpaque = false
          cgImage = renderer.cgImage
        } else {
          cgImage = Self.rasterizeLegacySwiftUIView(
            rootView,
            size: size,
            scale: scale,
            colorScheme: colorScheme
          )
        }

        guard let cgImage, let pngData = Self.encodePNG(cgImage, scale: scale) else {
          return nil
        }
        return NativeAPI.Image.fromBase64(pngData.base64EncodedString())
      #else
        return nil
      #endif
    }

    /// Overload accepting `NativeAPI.Size` and `Double` so callers only need
    /// `import SwiftUI` and `import NativeAPI`.
    @MainActor
    public static func fromSwiftUIView<Content: SwiftUI.View>(
      size: NativeAPI.Size,
      scale: Double = 2.0,
      colorScheme: SwiftUI.ColorScheme? = nil,
      @SwiftUI.ViewBuilder content: () -> Content
    ) -> NativeAPI.Image? {
      fromSwiftUIView(
        size: CGSize(width: size.width, height: size.height),
        scale: CGFloat(scale),
        colorScheme: colorScheme,
        content: content
      )
    }

    #if os(macOS) && canImport(AppKit) && canImport(ImageIO)
      private static func encodePNG(_ cgImage: CGImage, scale: CGFloat) -> Data? {
        let data = NSMutableData()
        guard let destination = CGImageDestinationCreateWithData(
          data as CFMutableData,
          "public.png" as CFString,
          1,
          nil
        ) else {
          return nil
        }
        let dpi = Double(72.0 * scale)
        let properties: [CFString: Any] = [
          kCGImagePropertyDPIWidth: dpi,
          kCGImagePropertyDPIHeight: dpi,
        ]
        CGImageDestinationAddImage(destination, cgImage, properties as CFDictionary)
        guard CGImageDestinationFinalize(destination) else {
          return nil
        }
        return data as Data
      }

      @MainActor
      private static func rasterizeLegacySwiftUIView(
        _ rootView: AnyView,
        size: CGSize,
        scale: CGFloat,
        colorScheme: SwiftUI.ColorScheme?
      ) -> CGImage? {
        let pixelWidth = Int((size.width * scale).rounded())
        let pixelHeight = Int((size.height * scale).rounded())
        guard pixelWidth > 0, pixelHeight > 0 else { return nil }

        let hostingView = NSHostingView(rootView: rootView)
        hostingView.frame = NSRect(origin: .zero, size: size)
        if let colorScheme {
          hostingView.appearance = NSAppearance(
            named: colorScheme == .dark ? .darkAqua : .aqua
          )
        }
        hostingView.layoutSubtreeIfNeeded()

        guard let rep = NSBitmapImageRep(
          bitmapDataPlanes: nil,
          pixelsWide: pixelWidth,
          pixelsHigh: pixelHeight,
          bitsPerSample: 8,
          samplesPerPixel: 4,
          hasAlpha: true,
          isPlanar: false,
          colorSpaceName: .deviceRGB,
          bytesPerRow: 0,
          bitsPerPixel: 0
        ) else {
          return nil
        }
        rep.size = size
        hostingView.cacheDisplay(in: hostingView.bounds, to: rep)
        return rep.cgImage
      }
    #endif
  }
#endif
