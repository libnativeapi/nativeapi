// swift-tools-version:5.9
import Foundation
import PackageDescription

// This source-checkout package compiles the workspace's `core` submodule
// directly (through `core` symlinks under Sources/CNativeAPI*), so it needs no
// CMake step and no separate native library at runtime.
//
// Platform selection uses SwiftPM target conditions (`.when(platforms:)`) rather
// than host `#if os(...)` checks, so cross-compilation — in particular
// `swift build --swift-sdk <wasm-sdk>` targeting single-threaded WASI — works
// directly from any host without environment workarounds:
//   * macOS compiles `CNativeAPIPlatformMacOS` and links the Apple frameworks.
//   * Linux compiles `CNativeAPIPlatformLinux` with GTK/X11/XI via pkg-config.
//   * Windows compiles `CNativeAPIPlatformWindows` (plain Win32, without WinUI 3)
//     and links Win32 libraries; WindowsManifest.c embeds Common Controls v6.
//   * WASI compiles `CNativeAPIPlatformWASI` (single-threaded) with no host
//     desktop libraries.

let allPlatforms = ["android", "ios", "linux", "macos", "ohos", "wasi", "windows"]

var commonExcludes = [
  // Not part of the library.
  "core/tests",
  "core/examples",
  "core/docs",
  "core/cmake",
] + allPlatforms.map { "core/src/platform/\($0)" }

let windowsWinUI3Excludes = [
  // WinUI 3 is opt-in unless Windows App SDK + C++/WinRT projection headers
  // are available; without them the Swift package ships the plain Win32 backend.
  "core/src/platform/windows/menu_winui3_windows.cpp",
  "core/src/platform/windows/message_dialog_winui3_windows.cpp",
  "core/src/platform/windows/view_winui3_windows.cpp",
  "core/src/platform/windows/window_winui3_windows.cpp",
  "core/src/platform/windows/winui3_runtime_windows.cpp",
]

struct WindowsWinUI3Config {
  let sdkIncludePath: String
  let projectionPath: String
}

func resolveWindowsWinUI3Config() -> WindowsWinUI3Config? {
  #if os(Windows)
    let env = ProcessInfo.processInfo.environment
    if let raw = env["NATIVEAPI_ENABLE_WINUI3"]?.trimmingCharacters(in: .whitespacesAndNewlines).uppercased(),
       raw == "0" || raw == "OFF" || raw == "FALSE" || raw == "NO"
    {
      return nil
    }
    let fm = FileManager.default
    var sdkDir: String?
    if let explicit = env["NATIVEAPI_WINAPPSDK_DIR"], !explicit.isEmpty,
       fm.fileExists(atPath: explicit + "/include/WindowsAppSDK-VersionInfo.h")
    {
      sdkDir = explicit
    } else if let userProfile = env["USERPROFILE"], !userProfile.isEmpty {
      let nugetRoot = userProfile + "/.nuget/packages/microsoft.windowsappsdk"
      if let versions = try? fm.contentsOfDirectory(atPath: nugetRoot) {
        for ver in versions.sorted(by: >) where ver.hasPrefix("1.6.") {
          let cand = nugetRoot + "/" + ver
          if fm.fileExists(atPath: cand + "/include/WindowsAppSDK-VersionInfo.h") {
            sdkDir = cand
            break
          }
        }
      }
    }
    var projectionDir: String?
    if let explicit = env["NATIVEAPI_WINUI3_PROJECTION_DIR"], !explicit.isEmpty,
       fm.fileExists(atPath: explicit + "/winrt/Microsoft.UI.Xaml.h")
    {
      projectionDir = explicit
    } else if let localAppData = env["LOCALAPPDATA"], !localAppData.isEmpty {
      let cached = localAppData + "/CrossSwift/winui3-projection-1.6"
      if fm.fileExists(atPath: cached + "/winrt/Microsoft.UI.Xaml.h") {
        projectionDir = cached
      }
    }
    if let sdkDir, let projectionDir {
      return WindowsWinUI3Config(sdkIncludePath: sdkDir + "/include", projectionPath: projectionDir)
    }
  #endif
  return nil
}

let windowsWinUI3Config = resolveWindowsWinUI3Config()
let windowsActiveExcludes =
  windowsWinUI3Config != nil
  ? ["core/src/platform/windows/message_dialog_windows.cpp"]
  : windowsWinUI3Excludes

let linuxUseGtk3 =
  ProcessInfo.processInfo.environment["NATIVEAPI_LINUX_BACKEND"]?.uppercased() == "GTK3"
let gtkTargetName = linuxUseGtk3 ? "CGTK3" : "CGTK4"
let gtkPkgConfig = linuxUseGtk3 ? "gtk+-3.0" : "gtk4"
let gtkAptPkg = linuxUseGtk3 ? "libgtk-3-dev" : "libgtk-4-dev"
let gtkYumPkg = linuxUseGtk3 ? "gtk3-devel" : "gtk4-devel"

let packageDirectory = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
// Core may have several independent CMake builds (build-wm, build-issue29,
// etc.). Never compile their compiler-id probes into the Swift library.
let coreDirectory = packageDirectory.appendingPathComponent("Sources/CNativeAPI/core")
for entry in (try? FileManager.default.contentsOfDirectory(atPath: coreDirectory.path)) ?? [] {
  if entry.hasPrefix("build") || entry == ".build" {
    commonExcludes.append("core/" + entry)
  }
}

// Convention-based module filtering matching core/cmake/ModuleFilter.cmake:
//   NATIVEAPI_INCLUDE_MODULES - comma/semicolon-separated stems; auto-resolves
//                               transitive local #include dependencies.
//   NATIVEAPI_EXCLUDE_MODULES - comma/semicolon-separated stems to exclude;
//                               removes matching files and defines
//                               NATIVEAPI_EXCLUDE_<UPPER_NAME>.
func parseModuleList(_ envKey: String) -> [String] {
  guard let raw = ProcessInfo.processInfo.environment[envKey], !raw.isEmpty else {
    return []
  }
  var seen = Set<String>()
  var result: [String] = []
  for part in raw.split(whereSeparator: { $0 == "," || $0 == ";" }) {
    let trimmed = part.trimmingCharacters(in: .whitespacesAndNewlines)
    if !trimmed.isEmpty && seen.insert(trimmed).inserted {
      result.append(trimmed)
    }
  }
  return result
}

func upperMacroToken(_ name: String) -> String {
  String(name.uppercased().map { ($0.isASCII && ($0.isLetter || $0.isNumber)) ? $0 : "_" })
}

func pascalToSnake(_ name: String) -> String {
  var out = ""
  for (i, ch) in name.enumerated() {
    if ch.isUppercase && i > 0 {
      out.append("_")
    }
    out.append(ch.lowercased())
  }
  return out
}

func sourceStem(_ rel: String) -> (stem: String, kind: String) {
  let base = URL(fileURLWithPath: rel).deletingPathExtension().lastPathComponent
  if rel.hasPrefix("capi/"), base.hasSuffix("_c") {
    return (String(base.dropLast(2)), "capi")
  }
  if rel.hasPrefix("platform/") {
    let comps = rel.split(separator: "/")
    if comps.count >= 3 {
      let plat = String(comps[1])
      let suffix = "_" + plat
      if base.hasSuffix(suffix) {
        var stem = String(base.dropLast(suffix.count))
        if stem.hasSuffix("_winui3") {
          stem = String(stem.dropLast("_winui3".count))
        }
        return (stem, "platform")
      }
    }
    return (base, "platform")
  }
  if rel.hasPrefix("foundation/") {
    return (base, "foundation")
  }
  return (base, "common")
}

let includeModules = parseModuleList("NATIVEAPI_INCLUDE_MODULES")
let excludeModules = parseModuleList("NATIVEAPI_EXCLUDE_MODULES")
let excludeSet = Set(excludeModules)

var sharedCxxSettings: [CXXSetting] = [
  .headerSearchPath("core/src/platform/wasi/compat", .when(platforms: [.wasi])),
  .define("_SILENCE_ALL_CXX20_DEPRECATION_WARNINGS", .when(platforms: [.windows])),
  .define(linuxUseGtk3 ? "NATIVEAPI_LINUX_GTK3" : "NATIVEAPI_LINUX_GTK4", .when(platforms: [.linux])),
]
var swiftExcludes: [String] = []
var nativeSwiftSettings: [SwiftSetting] = []

var platformExcludesByName: [String: [String]] = [
  "macos": [],
  "linux": [],
  "windows": windowsActiveExcludes,
  "wasi": ["core/src/platform/wasi/compat"],
]

if !includeModules.isEmpty || !excludeModules.isEmpty {
  let fm = FileManager.default
  let coreSrcDir = coreDirectory.appendingPathComponent("src").resolvingSymlinksInPath()
  let coreSrcPath = coreSrcDir.path
  let existingCommonExcludes = Set(commonExcludes)
  let existingWindowsExcludes = Set(windowsActiveExcludes)

  func relPath(for url: URL) -> String? {
    let p = url.resolvingSymlinksInPath().path
    guard p.hasPrefix(coreSrcPath + "/") else { return nil }
    return String(p.dropFirst(coreSrcPath.count + 1))
  }

  func fileExists(_ rel: String) -> Bool {
    fm.fileExists(atPath: coreSrcDir.appendingPathComponent(rel).path)
  }

  let includeRegex = try! NSRegularExpression(pattern: #"#\s*include\s*"([^"]+)""#)
  var includeCache: [String: [String]] = [:]

  func scanLocalIncludes(_ rel: String) -> [String] {
    if let cached = includeCache[rel] { return cached }
    let fileURL = coreSrcDir.appendingPathComponent(rel)
    guard let content = try? String(contentsOf: fileURL, encoding: .utf8) else {
      includeCache[rel] = []
      return []
    }
    let dirURL = fileURL.deletingLastPathComponent()
    let ns = content as NSString
    let matches = includeRegex.matches(in: content, range: NSRange(location: 0, length: ns.length))
    var seen = Set<String>()
    var out: [String] = []
    for m in matches {
      let inc = ns.substring(with: m.range(at: 1))
      let resolved = dirURL.appendingPathComponent(inc).standardizedFileURL
      if fm.fileExists(atPath: resolved.path), let r = relPath(for: resolved), seen.insert(r).inserted {
        out.append(r)
      }
    }
    includeCache[rel] = out
    return out
  }

  func collectSources(in subdirs: [String], skipping: Set<String>) -> [String] {
    var out: [String] = []
    for sub in subdirs {
      let dir = sub.isEmpty ? coreSrcDir : coreSrcDir.appendingPathComponent(sub)
      for entry in (try? fm.contentsOfDirectory(atPath: dir.path)) ?? [] {
        let ext = URL(fileURLWithPath: entry).pathExtension
        guard ext == "cpp" || ext == "mm" || ext == "c" else { continue }
        let rel = sub.isEmpty ? entry : "\(sub)/\(entry)"
        if skipping.contains("core/src/" + rel) { continue }
        out.append(rel)
      }
    }
    return out
  }

  func computeKeptSources(allRelSources: [String]) -> Set<String> {
    var keptSources = Set(allRelSources)
    if !includeModules.isEmpty {
      var implsForHeader: [String: [String]] = [:]
      for rel in allRelSources {
        let (stem, kind) = sourceStem(rel)
        var headers: [String] = []
        if fileExists("\(stem).h") { headers.append("\(stem).h") }
        if fileExists("foundation/\(stem).h") { headers.append("foundation/\(stem).h") }
        if kind == "capi" && fileExists("capi/\(stem)_c.h") { headers.append("capi/\(stem)_c.h") }
        if kind == "platform" {
          let hRel = URL(fileURLWithPath: rel).deletingPathExtension().path + ".h"
          if fileExists(hRel) { headers.append(hRel) }
        }
        if headers.isEmpty {
          let direct = scanLocalIncludes(rel)
          var seamHeaders: [String] = []
          var fallback: String?
          for inc in direct {
            if inc.hasPrefix("foundation/") || inc.hasPrefix("capi/") { continue }
            if fallback == nil { fallback = inc }
            if inc.hasSuffix("_backend.h") || inc.hasSuffix("_dispatch.h") ||
               inc.hasSuffix("_impl.h") || inc.hasPrefix("platform/") {
              seamHeaders.append(inc)
            }
          }
          if !seamHeaders.isEmpty {
            headers = seamHeaders
          } else if let fb = fallback {
            headers = [fb]
          }
        }
        for h in headers {
          implsForHeader[h, default: []].append(rel)
        }
      }

      var visited = Set<String>()
      var queue: [String] = []
      func enqueue(_ rel: String) {
        if visited.insert(rel).inserted {
          queue.append(rel)
        }
      }

      for rel in allRelSources {
        if rel.hasPrefix("foundation/") || rel == "capi/common_c.cpp" ||
           rel == "capi/string_utils_c.cpp" || rel == "platform/wasi/wasi_runtime.cpp" {
          enqueue(rel)
        }
      }

      for mod in includeModules {
        for cand in ["\(mod).h", "foundation/\(mod).h", "capi/\(mod)_c.h"] where fileExists(cand) {
          enqueue(cand)
          for impl in implsForHeader[cand] ?? [] {
            enqueue(impl)
          }
        }
        for rel in allRelSources where sourceStem(rel).stem == mod {
          enqueue(rel)
        }
      }

      var head = 0
      while head < queue.count {
        let curr = queue[head]
        head += 1
        for inc in scanLocalIncludes(curr) {
          enqueue(inc)
          for impl in implsForHeader[inc] ?? [] {
            enqueue(impl)
          }
        }
      }

      keptSources = keptSources.intersection(visited)
    }

    for rel in allRelSources {
      if excludeSet.contains(sourceStem(rel).stem) {
        keptSources.remove(rel)
      }
    }
    return keptSources
  }

  for mod in excludeModules {
    sharedCxxSettings.append(.define("NATIVEAPI_EXCLUDE_\(upperMacroToken(mod))", to: "1"))
  }

  let sharedSources = collectSources(in: ["", "foundation", "capi"], skipping: existingCommonExcludes)
  var unionKeptCommon = Set<String>()
  for plat in ["macos", "linux", "windows", "wasi"] {
    let platSkip = plat == "windows" ? existingWindowsExcludes : Set<String>()
    let platSources = collectSources(in: ["platform/\(plat)"], skipping: platSkip)
    let kept = computeKeptSources(allRelSources: sharedSources + platSources)
    unionKeptCommon.formUnion(kept.intersection(sharedSources))
    for rel in platSources where !kept.contains(rel) {
      platformExcludesByName[plat, default: []].append("core/src/" + rel)
    }
  }

  for rel in sharedSources where !unionKeptCommon.contains(rel) {
    commonExcludes.append("core/src/" + rel)
  }

  let keptCapiStems = Set(unionKeptCommon.compactMap { rel -> String? in
    let info = sourceStem(rel)
    return info.kind == "capi" ? info.stem : nil
  })

  let swiftSourceDir = packageDirectory.appendingPathComponent("Sources/NativeAPI")
  let alwaysKeepSwift: Set<String> = ["Support.swift", "RunLoopTimer.swift", "NativeAPI+Convenience.swift"]
  for entry in (try? fm.contentsOfDirectory(atPath: swiftSourceDir.path)) ?? [] {
    guard entry.hasSuffix(".swift"), !alwaysKeepSwift.contains(entry) else { continue }
    let base = String(entry.dropLast(".swift".count))
    let stem = pascalToSnake(base)
    let excludedByInclude = !includeModules.isEmpty && !keptCapiStems.contains(stem)
    if excludedByInclude || excludeSet.contains(stem) {
      swiftExcludes.append(entry)
      nativeSwiftSettings.append(.define("NATIVEAPI_EXCLUDE_\(upperMacroToken(stem))"))
    }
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

var windowsPlatformCxxSettings: [CXXSetting] = sharedCxxSettings
if let winui3 = windowsWinUI3Config {
  windowsPlatformCxxSettings += [
    .define("NATIVEAPI_ENABLE_WINUI3", .when(platforms: [.windows])),
    .define("NOMINMAX", .when(platforms: [.windows])),
    .unsafeFlags(
      ["-I", winui3.projectionPath, "-I", winui3.sdkIncludePath, "-Wno-nontrivial-memcall"],
      .when(platforms: [.windows])
    ),
  ]
}

let package = Package(
  name: "NativeAPI",
  platforms: [.macOS(.v11)],
  products: [
    .library(name: "NativeAPI", targets: ["NativeAPI"]),
    .library(name: "CNativeAPI", targets: ["CNativeAPI"]),
  ],
  targets: [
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
    .target(
      name: "CNativeAPIPlatformMacOS",
      path: "Sources/CNativeAPIPlatformMacOS",
      exclude: platformExcludesByName["macos"] ?? [],
      sources: ["core/src/platform/macos"],
      publicHeadersPath: "include",
      cxxSettings: sharedCxxSettings,
      linkerSettings: [
        .linkedFramework("Cocoa", .when(platforms: [.macOS])),
        .linkedFramework("CoreServices", .when(platforms: [.macOS])),
        .linkedFramework("QuartzCore", .when(platforms: [.macOS])),
        .linkedFramework("Carbon", .when(platforms: [.macOS])),
        .linkedFramework("IOKit", .when(platforms: [.macOS])),
        .linkedFramework("ServiceManagement", .when(platforms: [.macOS])),
        .linkedFramework("UniformTypeIdentifiers", .when(platforms: [.macOS])),
        .linkedFramework("AVFoundation", .when(platforms: [.macOS])),
        .linkedFramework("CoreMedia", .when(platforms: [.macOS])),
        .linkedFramework("CoreVideo", .when(platforms: [.macOS])),
        .linkedFramework("VideoToolbox", .when(platforms: [.macOS])),
      ]
    ),
    .target(
      name: "CNativeAPIPlatformLinux",
      dependencies: [
        .target(name: gtkTargetName, condition: .when(platforms: [.linux])),
        .target(name: "CX11", condition: .when(platforms: [.linux])),
        .target(name: "CXI", condition: .when(platforms: [.linux])),
      ],
      path: "Sources/CNativeAPIPlatformLinux",
      exclude: platformExcludesByName["linux"] ?? [],
      sources: ["core/src/platform/linux"],
      publicHeadersPath: "include",
      cxxSettings: sharedCxxSettings,
      linkerSettings: [
        .linkedLibrary("pthread", .when(platforms: [.linux])),
        .linkedLibrary("dl", .when(platforms: [.linux])),
        .linkedLibrary("m", .when(platforms: [.linux])),
      ]
    ),
    .target(
      name: "CNativeAPIPlatformWindows",
      path: "Sources/CNativeAPIPlatformWindows",
      exclude: platformExcludesByName["windows"] ?? [],
      sources: ["core/src/platform/windows"],
      publicHeadersPath: "include",
      cxxSettings: windowsPlatformCxxSettings,
      linkerSettings: [
        .linkedLibrary("user32", .when(platforms: [.windows])),
        .linkedLibrary("shell32", .when(platforms: [.windows])),
        .linkedLibrary("ole32", .when(platforms: [.windows])),
        .linkedLibrary("oleaut32", .when(platforms: [.windows])),
        .linkedLibrary("uuid", .when(platforms: [.windows])),
        .linkedLibrary("comctl32", .when(platforms: [.windows])),
        .linkedLibrary("dwmapi", .when(platforms: [.windows])),
        .linkedLibrary("gdi32", .when(platforms: [.windows])),
        .linkedLibrary("gdiplus", .when(platforms: [.windows])),
        .linkedLibrary("crypt32", .when(platforms: [.windows])),
        .linkedLibrary("advapi32", .when(platforms: [.windows])),
        .linkedLibrary("version", .when(platforms: [.windows])),
        .linkedLibrary("psapi", .when(platforms: [.windows])),
        .linkedLibrary("shlwapi", .when(platforms: [.windows])),
        .linkedLibrary("d3d11", .when(platforms: [.windows])),
        .linkedLibrary("dxgi", .when(platforms: [.windows])),
        .linkedLibrary("windowsapp", .when(platforms: [.windows])),
        .linkedLibrary("runtimeobject", .when(platforms: [.windows])),
        .linkedLibrary("mfplat", .when(platforms: [.windows])),
        .linkedLibrary("mfreadwrite", .when(platforms: [.windows])),
        .linkedLibrary("mfuuid", .when(platforms: [.windows])),
        .linkedLibrary("windowscodecs", .when(platforms: [.windows])),
      ]
    ),
    .target(
      name: "CNativeAPIPlatformWASI",
      path: "Sources/CNativeAPIPlatformWASI",
      exclude: platformExcludesByName["wasi"] ?? [],
      sources: ["core/src/platform/wasi"],
      publicHeadersPath: "include",
      cxxSettings: sharedCxxSettings
    ),
    .target(
      name: "CNativeAPI",
      dependencies: [
        .target(name: "CNativeAPIPlatformMacOS", condition: .when(platforms: [.macOS])),
        .target(name: "CNativeAPIPlatformLinux", condition: .when(platforms: [.linux])),
        .target(name: "CNativeAPIPlatformWindows", condition: .when(platforms: [.windows])),
        .target(name: "CNativeAPIPlatformWASI", condition: .when(platforms: [.wasi])),
      ],
      path: "Sources/CNativeAPI",
      exclude: commonExcludes,
      publicHeadersPath: "include",
      cxxSettings: sharedCxxSettings
    ),
    .target(
      name: "NativeAPI",
      dependencies: ["CNativeAPI"],
      path: "Sources/NativeAPI",
      exclude: swiftExcludes,
      swiftSettings: nativeSwiftSettings
    ),
    .testTarget(
      name: "NativeAPITests",
      dependencies: ["NativeAPI"],
      path: "Tests/NativeAPITests"
    ),
  ],
  cxxLanguageStandard: cxxStandard
)
