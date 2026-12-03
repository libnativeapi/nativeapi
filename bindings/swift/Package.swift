// swift-tools-version:5.9
import Foundation
import PackageDescription

// This source-checkout package compiles the workspace's `core` submodule
// directly (Sources/CNativeAPI/core is a symlink), so it needs no CMake step
// and no separate native library at runtime. It builds on macOS, Linux and
// Windows; each host compiles only its own platform layer.
//
// The SwiftPM target rules below keep the platform split honest:
//   * macOS links the Apple frameworks and compiles platform/macos.
//   * Linux compiles platform/linux and gets its include/link flags from the
//     gtk+-3.0, x11 and xi pkg-config modules through systemLibrary targets.
//     pkg-config is used instead of unsafeFlags so the package stays usable as
//     a SwiftPM dependency.
//   * Windows compiles platform/windows (without the optional WinUI 3 layer)
//     and links the Win32 libraries the core imports. WindowsManifest.c makes
//     the linker embed the Common Controls v6 dependency the core needs.
//
// `core/build` only exists after someone configures the core with CMake; the
// package never needs it, but exclude it when present so SwiftPM does not
// discover CMake's own sources.
var excludes = [
  // Not part of the library.
  "core/tests",
  "core/examples",
  "core/docs",
  "core/cmake",
]

let platformExcludes: [String]
let nativeDependencies: [Target.Dependency]
let nativeCxxSettings: [CXXSetting]
let nativeLinkerSettings: [LinkerSetting]
let systemTargets: [Target]

#if os(macOS)
platformExcludes = ["android", "ios", "linux", "ohos", "wasm", "windows"]
nativeDependencies = []
nativeCxxSettings = []
nativeLinkerSettings = [
  .linkedFramework("Cocoa"),
  .linkedFramework("CoreServices"),
  .linkedFramework("QuartzCore"),
  .linkedFramework("Carbon"),
  .linkedFramework("IOKit"),
  .linkedFramework("ServiceManagement"),
  .linkedFramework("AVFoundation"),
  .linkedFramework("CoreMedia"),
  .linkedFramework("CoreVideo"),
  .linkedFramework("VideoToolbox"),
]
systemTargets = []
#elseif os(Linux)
platformExcludes = ["android", "ios", "macos", "ohos", "wasm", "windows"]
let linuxUseGtk3 =
  ProcessInfo.processInfo.environment["NATIVEAPI_LINUX_BACKEND"]?.uppercased() == "GTK3"
let gtkTargetName = linuxUseGtk3 ? "CGTK3" : "CGTK4"
let gtkPkgConfig = linuxUseGtk3 ? "gtk+-3.0" : "gtk4"
let gtkAptPkg = linuxUseGtk3 ? "libgtk-3-dev" : "libgtk-4-dev"
let gtkYumPkg = linuxUseGtk3 ? "gtk3-devel" : "gtk4-devel"
nativeCxxSettings = [
  .define(linuxUseGtk3 ? "NATIVEAPI_LINUX_GTK3" : "NATIVEAPI_LINUX_GTK4")
]
nativeDependencies = [.target(name: gtkTargetName), "CX11", "CXI"]
nativeLinkerSettings = [
  .linkedLibrary("pthread"),
  .linkedLibrary("dl"),
  .linkedLibrary("m"),
]
systemTargets = [
  .systemLibrary(
    name: gtkTargetName,
    path: "Sources/\(gtkTargetName)",
    pkgConfig: gtkPkgConfig,
    providers: [.apt([gtkAptPkg]), .yum([gtkYumPkg])]
  ),
  .systemLibrary(
    name: "CX11",
    path: "Sources/CX11",
    pkgConfig: "x11",
    providers: [.apt(["libx11-dev"]), .yum(["libX11-devel"])]
  ),
  .systemLibrary(
    name: "CXI",
    path: "Sources/CXI",
    pkgConfig: "xi",
    providers: [.apt(["libxi-dev"]), .yum(["libXi-devel"])]
  ),
]
#elseif os(Windows)
platformExcludes = ["android", "ios", "linux", "macos", "ohos", "wasm"]
nativeDependencies = []
nativeCxxSettings = [
  .define("_SILENCE_ALL_CXX20_DEPRECATION_WARNINGS"),
]
nativeLinkerSettings = [
  .linkedLibrary("user32"),
  .linkedLibrary("shell32"),
  .linkedLibrary("ole32"),
  .linkedLibrary("oleaut32"),
  .linkedLibrary("uuid"),
  .linkedLibrary("comctl32"),
  .linkedLibrary("dwmapi"),
  .linkedLibrary("gdi32"),
  .linkedLibrary("gdiplus"),
  .linkedLibrary("crypt32"),
  .linkedLibrary("advapi32"),
  .linkedLibrary("version"),
  .linkedLibrary("psapi"),
  .linkedLibrary("shlwapi"),
  .linkedLibrary("d3d11"),
  .linkedLibrary("dxgi"),
  .linkedLibrary("windowsapp"),
  .linkedLibrary("runtimeobject"),
  .linkedLibrary("mfplat"),
  .linkedLibrary("mfreadwrite"),
  .linkedLibrary("mfuuid"),
  .linkedLibrary("windowscodecs"),
]
systemTargets = []
// WinUI 3 is opt-in in the core's CMake build; the Swift package ships the
// plain Win32 backend, so leave the XAML layer out.
excludes += [
  "core/src/platform/windows/menu_winui3_windows.cpp",
  "core/src/platform/windows/message_dialog_winui3_windows.cpp",
  "core/src/platform/windows/view_winui3_windows.cpp",
  "core/src/platform/windows/window_winui3_windows.cpp",
  "core/src/platform/windows/winui3_runtime_windows.cpp",
]
#else
platformExcludes = ["android", "ios", "linux", "macos", "ohos", "wasm", "windows"]
nativeDependencies = []
nativeCxxSettings = []
nativeLinkerSettings = []
systemTargets = []
#endif

excludes += platformExcludes.map { "core/src/platform/\($0)" }

let packageDirectory = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
// Core may have several independent CMake builds (build-wm, build-issue29,
// etc.). Never compile their compiler-id probes into the Swift library.
let coreDirectory = packageDirectory.appendingPathComponent("Sources/CNativeAPI/core")
for entry in (try? FileManager.default.contentsOfDirectory(atPath: coreDirectory.path)) ?? [] {
  if entry.hasPrefix("build") || entry == ".build" {
    excludes.append("core/" + entry)
  }
}

#if os(Windows)
// Windows SDK 10.0.26100+ C++/WinRT headers fall back to <experimental/coroutine>
// under C++17, which MSVC 14.44+ rejects when compiling with Clang; use C++20
// so <winrt/base.h> selects the standard <coroutine> header.
let cxxStandard: CXXLanguageStandard = .cxx20
#else
let cxxStandard: CXXLanguageStandard = .cxx17
#endif

let package = Package(
  name: "NativeAPI",
  platforms: [.macOS(.v11)],
  products: [
    .library(name: "NativeAPI", targets: ["NativeAPI"]),
    .library(name: "CNativeAPI", targets: ["CNativeAPI"])
  ],
  targets: systemTargets + [
    .target(
      name: "CNativeAPI",
      dependencies: nativeDependencies,
      path: "Sources/CNativeAPI",
      exclude: excludes,
      publicHeadersPath: "include",
      cxxSettings: nativeCxxSettings,
      linkerSettings: nativeLinkerSettings
    ),
    .target(name: "NativeAPI", dependencies: ["CNativeAPI"], path: "Sources/NativeAPI"),
    .testTarget(
      name: "NativeAPITests",
      dependencies: ["NativeAPI"],
      path: "Tests/NativeAPITests"
    ),
  ],
  cxxLanguageStandard: cxxStandard
)
