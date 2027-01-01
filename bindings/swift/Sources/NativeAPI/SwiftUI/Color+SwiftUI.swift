#if (os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)) && canImport(SwiftUI) && !NATIVEAPI_EXCLUDE_COLOR
  import SwiftUI
  #if os(macOS)
    import AppKit
  #elseif os(iOS)
    import UIKit
  #endif

  /// Concrete, non-premultiplied sRGB components, each in the range 0...1.
  public struct ResolvedRGBA: Sendable, Equatable {
    public let red: Double
    public let green: Double
    public let blue: Double
    public let alpha: Double

    fileprivate init(_ r: Double, _ g: Double, _ b: Double, _ a: Double) {
      func clamp(_ v: Double) -> Double { v.isFinite ? min(1, max(0, v)) : 0 }
      red = clamp(r)
      green = clamp(g)
      blue = clamp(b)
      alpha = clamp(a)
    }

    public var nativeColor: NativeAPI.Color {
      func byte(_ v: Double) -> UInt8 { UInt8((v * 255).rounded()) }
      return NativeAPI.Color(r: byte(red), g: byte(green), b: byte(blue), a: byte(alpha))
    }
  }

  extension SwiftUI.Color {
    /// Resolves the color for the requested appearance, or returns nil when
    /// the host cannot convert the color to sRGB.
    @MainActor
    public func nativeResolvedRGBA(dark: Bool) -> ResolvedRGBA? {
      #if os(macOS) || os(iOS)
        if #available(macOS 14, iOS 17, *) {
          var environment = EnvironmentValues()
          environment.colorScheme = dark ? .dark : .light
          let value = resolve(in: environment)
          return ResolvedRGBA(Double(value.red), Double(value.green), Double(value.blue), Double(value.opacity))
        }
      #endif
      #if os(macOS)
        guard let appearance = NSAppearance(named: dark ? .darkAqua : .aqua) else { return nil }
        var result: ResolvedRGBA?
        appearance.performAsCurrentDrawingAppearance {
          guard let c = NSColor(self).usingColorSpace(.sRGB) else { return }
          result = ResolvedRGBA(c.redComponent, c.greenComponent, c.blueComponent, c.alphaComponent)
        }
        return result
      #elseif os(iOS)
        if #available(iOS 14, *) {
          let traits = UITraitCollection(userInterfaceStyle: dark ? .dark : .light)
          let color = UIColor(self).resolvedColor(with: traits)
          var r, g, b, a: CGFloat
          (r, g, b, a) = (0, 0, 0, 0)
          guard color.getRed(&r, green: &g, blue: &b, alpha: &a) else { return nil }
          return ResolvedRGBA(r, g, b, a)
        }
        return nil
      #else
        return nil
      #endif
    }
  }
#endif
