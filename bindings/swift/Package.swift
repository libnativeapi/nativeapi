// swift-tools-version:5.9
import Foundation
import PackageDescription

// This source-checkout package compiles the workspace's `core` submodule
// directly (through generated per-file forwarding shims under
// Sources/CNativeAPI*/CoreSources), so it needs no CMake step, no POSIX
// symlinks, and no separate native library at runtime.
//
// Platform selection uses SwiftPM target conditions (`.when(platforms:)`) rather
// than host `#if os(...)` checks, so cross-compilation — in particular
// `swift build --swift-sdk <wasm-sdk>` targeting single-threaded WASI — works
// directly from any host without environment workarounds:
//   * macOS compiles `CNativeAPIPlatformMacOS` and links the Apple frameworks.
//   * iOS compiles `CNativeAPIPlatformIOS` and links the iOS frameworks.
//   * Linux compiles `CNativeAPIPlatformLinux` with GTK/X11/XI via pkg-config.
//   * Windows compiles `CNativeAPIPlatformWindows` (plain Win32, without WinUI 3)
//     and links Win32 libraries; WindowsManifest.c embeds Common Controls v6.
//   * WASI compiles `CNativeAPIPlatformWASI` (single-threaded) with no host
//     desktop libraries.

var commonExcludes = [
  // Header-only WASI compatibility overlays included via headerSearchPath.
  "WasiCompat",
]

struct PlatformLinks: Decodable {
  let libs: [String]?
  let frameworks: [String]?
  let weak_frameworks: [String]?
}

struct ModuleManifest: Decodable {
  let base_sources: [String]
  let winui3_sources: [String]
  let winui3_replaced_sources: [String]
  let platform_links: [String: PlatformLinks]
  let base_modules: [String: [String]]
  let module_closures: [String: [String: [String]]]

  static let empty = ModuleManifest(
    base_sources: [],
    winui3_sources: [],
    winui3_replaced_sources: [],
    platform_links: [:],
    base_modules: [:],
    module_closures: [:]
  )
}

let packageDirectory = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
let coreDirectory = packageDirectory.appendingPathComponent("../../core")

func loadModuleManifest() -> ModuleManifest {
  let url = coreDirectory.appendingPathComponent("src/modules.json")
  if let data = try? Data(contentsOf: url),
     let decoded = try? JSONDecoder().decode(ModuleManifest.self, from: data)
  {
    return decoded
  }
  return .empty
}

let manifest = loadModuleManifest()

func platformShimExclude(_ rel: String) -> String {
  "CoreSources/" + URL(fileURLWithPath: rel).lastPathComponent
}

// WinUI 3 is opt-in unless Windows App SDK + C++/WinRT projection headers
// are available; without them the Swift package ships the plain Win32 backend.
let discoveredWinUI3RelSources: [String] = {
  let dir = packageDirectory.appendingPathComponent("Sources/CNativeAPIPlatformWindows/CoreSources")
  let entries = (try? FileManager.default.contentsOfDirectory(atPath: dir.path)) ?? []
  return entries
    .filter { $0.contains("_winui3_") || $0 == "winui3_runtime_windows.cpp" }
    .map { "platform/windows/" + $0 }
}()
let allWinUI3RelSources = Array(Set(manifest.winui3_sources + discoveredWinUI3RelSources)).sorted()
let windowsWinUI3Excludes = allWinUI3RelSources.map(platformShimExclude)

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
let windowsActiveRelExcludes =
  windowsWinUI3Config != nil
  ? manifest.winui3_replaced_sources
  : allWinUI3RelSources
let windowsActiveExcludes = windowsActiveRelExcludes.map(platformShimExclude)

let linuxUseGtk3 =
  ProcessInfo.processInfo.environment["NATIVEAPI_LINUX_BACKEND"]?.uppercased() == "GTK3"
let appStoreBuild: Bool = {
  guard let raw = ProcessInfo.processInfo.environment["NATIVEAPI_APP_STORE"]?
    .trimmingCharacters(in: .whitespacesAndNewlines)
    .uppercased()
  else {
    return false
  }
  return raw == "1" || raw == "ON" || raw == "TRUE" || raw == "YES"
}()
let wasiWebBuild: Bool = {
  guard let raw = ProcessInfo.processInfo.environment["NATIVEAPI_WASI_WEB"]?
    .trimmingCharacters(in: .whitespacesAndNewlines)
    .uppercased()
  else {
    return false
  }
  return raw == "1" || raw == "ON" || raw == "TRUE" || raw == "YES"
}()
let gtkTargetName = linuxUseGtk3 ? "CGTK3" : "CGTK4"
let gtkPkgConfig = linuxUseGtk3 ? "gtk+-3.0" : "gtk4"
let gtkAptPkg = linuxUseGtk3 ? "libgtk-3-dev" : "libgtk-4-dev"
let gtkYumPkg = linuxUseGtk3 ? "gtk3-devel" : "gtk4-devel"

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
// Keep the optional mobile preset in sync with core/src/CMakeLists.txt.
let mobilePreset = ProcessInfo.processInfo.environment["NATIVEAPI_MOBILE_PRESET"]?
  .trimmingCharacters(in: .whitespacesAndNewlines).uppercased() ?? ""
let mobileExcludes = ["tray_icon", "tray_manager", "window_taskbar", "launch_at_login",
                      "screen_capturer", "screen_recorder", "audio_capturer"]
let excludeModules = deduplicated(parseModuleList("NATIVEAPI_EXCLUDE_MODULES")
  + (["1", "ON", "TRUE", "YES"].contains(mobilePreset) ? mobileExcludes : []))
let excludeSet = Set(excludeModules)

var sharedCxxSettings: [CXXSetting] = [
  .define("NOMINMAX", .when(platforms: [.windows])),
  .define("_SILENCE_ALL_CXX20_DEPRECATION_WARNINGS", .when(platforms: [.windows])),
  .define(linuxUseGtk3 ? "NATIVEAPI_LINUX_GTK3" : "NATIVEAPI_LINUX_GTK4", .when(platforms: [.linux])),
]
var swiftExcludes: [String] = []
var nativeSwiftSettings: [SwiftSetting] = []
if appStoreBuild {
  sharedCxxSettings.append(.define("NATIVEAPI_APP_STORE", to: "1"))
  nativeSwiftSettings.append(.define("NATIVEAPI_APP_STORE"))
}
if wasiWebBuild {
  sharedCxxSettings.append(.define("NATIVEAPI_WASI_WEB", to: "1", .when(platforms: [.wasi])))
}

var platformExcludesByName: [String: [String]] = [
  "macos": [],
  "ios": [],
  "linux": [],
  "windows": windowsActiveExcludes,
  "wasi": ["WasiCompat"],
  "android": [],
]

if !includeModules.isEmpty || !excludeModules.isEmpty {
  let fm = FileManager.default
  let coreSrcDir = coreDirectory.appendingPathComponent("src").resolvingSymlinksInPath()
  let existingWindowsExcludes = Set(windowsActiveRelExcludes)
  let baseSources = Set(manifest.base_sources)

  func collectSources(in subdirs: [String], skipping: Set<String>) -> [String] {
    var out: [String] = []
    for sub in subdirs {
      let dir = sub.isEmpty ? coreSrcDir : coreSrcDir.appendingPathComponent(sub)
      for entry in (try? fm.contentsOfDirectory(atPath: dir.path)) ?? [] {
        let ext = URL(fileURLWithPath: entry).pathExtension
        guard ext == "cpp" || ext == "mm" || ext == "c" else { continue }
        let rel = sub.isEmpty ? entry : "\(sub)/\(entry)"
        if skipping.contains(rel) { continue }
        out.append(rel)
      }
    }
    return out
  }

  func computeKeptSources(
    platform: String,
    seedModules: Set<String>,
    allRelSources: [String]
  ) -> Set<String> {
    var allowedStems = Set<String>()
    if !includeModules.isEmpty {
      let closures = manifest.module_closures[platform] ?? [:]
      var pending: [String] = []
      for mod in (manifest.base_modules[platform] ?? []) + seedModules.sorted() {
        if !excludeSet.contains(mod) && allowedStems.insert(mod).inserted {
          pending.append(mod)
        }
      }
      while let mod = pending.popLast() {
        for dep in closures[mod] ?? [] {
          if !excludeSet.contains(dep) && allowedStems.insert(dep).inserted {
            pending.append(dep)
          }
        }
      }
    }

    var kept = Set<String>()
    for rel in allRelSources {
      let stem = sourceStem(rel).stem
      if excludeSet.contains(stem) { continue }
      if includeModules.isEmpty ||
         rel.hasPrefix("foundation/") ||
         baseSources.contains(rel) ||
         allowedStems.contains(stem)
      {
        kept.insert(rel)
      }
    }
    return kept
  }

  for mod in excludeModules {
    sharedCxxSettings.append(.define("NATIVEAPI_EXCLUDE_\(upperMacroToken(mod))", to: "1"))
  }

  let swiftPlatforms = ["macos", "ios", "linux", "windows", "wasi", "android"]
  let sharedSources = collectSources(in: ["", "foundation", "capi"], skipping: Set<String>())
  var platformSourcesByName: [String: [String]] = [:]
  for plat in swiftPlatforms {
    let platSkip = plat == "windows" ? existingWindowsExcludes : Set<String>()
    platformSourcesByName[plat] = collectSources(in: ["platform/\(plat)"], skipping: platSkip)
  }

  // CNativeAPI compiles the union of kept common/capi sources across all
  // SwiftPM platforms. Resolve a fixed point so every platform target keeps
  // the implementations (and transitive dependencies) required by all kept
  // common/capi modules, not only its own initial closure.
  var seedModules = Set(includeModules)
  var unionKeptCommon = Set<String>()
  var keptPlatformSourcesByName: [String: Set<String>] = [:]
  while true {
    var nextUnionKeptCommon = Set<String>()
    var nextKeptPlatformSourcesByName: [String: Set<String>] = [:]
    for plat in swiftPlatforms {
      let platSources = platformSourcesByName[plat] ?? []
      let kept = computeKeptSources(
        platform: plat,
        seedModules: seedModules,
        allRelSources: sharedSources + platSources
      )
      nextUnionKeptCommon.formUnion(kept.intersection(sharedSources))
      nextKeptPlatformSourcesByName[plat] = kept.intersection(platSources)
    }
    unionKeptCommon = nextUnionKeptCommon
    keptPlatformSourcesByName = nextKeptPlatformSourcesByName
    if includeModules.isEmpty { break }
    let nextSeeds = seedModules.union(unionKeptCommon.compactMap { rel -> String? in
      if rel.hasPrefix("foundation/") || baseSources.contains(rel) { return nil }
      return sourceStem(rel).stem
    })
    if nextSeeds == seedModules { break }
    seedModules = nextSeeds
  }

  for plat in swiftPlatforms {
    let keptPlat = keptPlatformSourcesByName[plat] ?? []
    for rel in platformSourcesByName[plat] ?? [] where !keptPlat.contains(rel) {
      platformExcludesByName[plat, default: []].append(platformShimExclude(rel))
    }
  }

  for rel in sharedSources where !unionKeptCommon.contains(rel) {
    commonExcludes.append("CoreSources/" + rel)
  }

  let allCapiStems = Set(sharedSources.compactMap { rel -> String? in
    let info = sourceStem(rel)
    return info.kind == "capi" ? info.stem : nil
  })
  let keptCapiStems = Set(unionKeptCommon.compactMap { rel -> String? in
    let info = sourceStem(rel)
    return info.kind == "capi" ? info.stem : nil
  })

  let swiftSourceDir = packageDirectory.appendingPathComponent("Sources/NativeAPI")
  let alwaysKeepSwift: Set<String> = ["Support.swift", "RunLoopTimer.swift", "NativeAPI+Convenience.swift"]
  for entry in ((try? fm.subpathsOfDirectory(atPath: swiftSourceDir.path)) ?? []).sorted() {
    guard entry.hasSuffix(".swift"), !alwaysKeepSwift.contains(entry) else { continue }
    let base = URL(fileURLWithPath: entry).deletingPathExtension().lastPathComponent
    let stem = pascalToSnake(base)
    guard allCapiStems.contains(stem) else { continue }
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

let wasiCompatCxxSettings: [CXXSetting] =
  sharedCxxSettings + [.headerSearchPath("WasiCompat", .when(platforms: [.wasi]))]

var windowsPlatformCxxSettings: [CXXSetting] = sharedCxxSettings
if let winui3 = windowsWinUI3Config {
  windowsPlatformCxxSettings += [
    .define("NATIVEAPI_ENABLE_WINUI3", .when(platforms: [.windows])),
    .unsafeFlags(
      ["-I", winui3.projectionPath, "-I", winui3.sdkIncludePath, "-Wno-nontrivial-memcall"],
      .when(platforms: [.windows])
    ),
  ]
}

func deduplicated(_ names: [String]) -> [String] {
  var seen = Set<String>()
  return names.filter { seen.insert($0).inserted }
}

let macOSLinkerSettings: [LinkerSetting] = {
  let links = manifest.platform_links["macos"]
  let baseFrameworks = (links?.frameworks ?? []).filter { !appStoreBuild || $0 != "ApplicationServices" }
  let frameworks = deduplicated(
    baseFrameworks
      + (links?.weak_frameworks ?? []).filter { $0 != "ScreenCaptureKit" }
  )
  return frameworks.map { .linkedFramework($0, .when(platforms: [.macOS])) }
}()
let iosLinkerSettings: [LinkerSetting] = {
  let links = manifest.platform_links["ios"]
  let optionalModules = [
    "CoreMotion": "sensor_manager", "CoreHaptics": "haptics",
    "PhotosUI": "media_picker", "CoreNFC": "nfc", "Speech": "speech_recognizer",
  ]
  let optional = (links?.weak_frameworks ?? []).filter { framework in
    guard let stem = optionalModules[framework] else { return true }
    return !excludeSet.contains(stem) && (includeModules.isEmpty || includeModules.contains(stem))
  }
  let frameworks = deduplicated((links?.frameworks ?? []) + optional)
  return frameworks.map { .linkedFramework($0, .when(platforms: [.iOS])) }
}()
let linuxLinkerSettings: [LinkerSetting] =
  (manifest.platform_links["linux"]?.libs ?? []).map { .linkedLibrary($0, .when(platforms: [.linux])) }
let windowsLinkerSettings: [LinkerSetting] =
  (manifest.platform_links["windows"]?.libs ?? []).map { .linkedLibrary($0, .when(platforms: [.windows])) }
let androidLinkerSettings: [LinkerSetting] =
  (manifest.platform_links["android"]?.libs ?? []).map { .linkedLibrary($0, .when(platforms: [.android])) }

var packageTargets: [Target] = []
packageTargets.append(
  .systemLibrary(
    name: gtkTargetName,
    path: "Sources/\(gtkTargetName)",
    pkgConfig: gtkPkgConfig,
    providers: [.apt([gtkAptPkg]), .yum([gtkYumPkg])]
  )
)
packageTargets.append(
  .systemLibrary(
    name: "CGioUnix",
    path: "Sources/CGioUnix",
    pkgConfig: "gio-unix-2.0",
    providers: [.apt(["libglib2.0-dev"]), .yum(["glib2-devel"])]
  )
)
packageTargets.append(
  .systemLibrary(
    name: "CX11",
    path: "Sources/CX11",
    pkgConfig: "x11",
    providers: [.apt(["libx11-dev"]), .yum(["libX11-devel"])]
  )
)
packageTargets.append(
  .systemLibrary(
    name: "CXI",
    path: "Sources/CXI",
    pkgConfig: "xi",
    providers: [.apt(["libxi-dev"]), .yum(["libXi-devel"])]
  )
)
packageTargets.append(
  .target(
    name: "CNativeAPIPlatformMacOS",
    path: "Sources/CNativeAPIPlatformMacOS",
    exclude: platformExcludesByName["macos"] ?? [],
    sources: ["CoreSources"],
    publicHeadersPath: "include",
    cxxSettings: sharedCxxSettings,
    linkerSettings: macOSLinkerSettings
  )
)
packageTargets.append(
  .target(
    name: "CNativeAPIPlatformIOS",
    path: "Sources/CNativeAPIPlatformIOS",
    exclude: platformExcludesByName["ios"] ?? [],
    sources: ["CoreSources"],
    publicHeadersPath: "include",
    cxxSettings: sharedCxxSettings,
    linkerSettings: iosLinkerSettings
  )
)
packageTargets.append(
  .target(
    name: "CNativeAPIPlatformLinux",
    dependencies: [
      .target(name: gtkTargetName, condition: .when(platforms: [.linux])),
      .target(name: "CGioUnix", condition: .when(platforms: [.linux])),
      .target(name: "CX11", condition: .when(platforms: [.linux])),
      .target(name: "CXI", condition: .when(platforms: [.linux])),
    ],
    path: "Sources/CNativeAPIPlatformLinux",
    exclude: platformExcludesByName["linux"] ?? [],
    sources: ["CoreSources"],
    publicHeadersPath: "include",
    cxxSettings: sharedCxxSettings,
    linkerSettings: linuxLinkerSettings
  )
)
packageTargets.append(
  .target(
    name: "CNativeAPIPlatformWindows",
    path: "Sources/CNativeAPIPlatformWindows",
    exclude: platformExcludesByName["windows"] ?? [],
    sources: ["CoreSources"],
    publicHeadersPath: "include",
    cxxSettings: windowsPlatformCxxSettings,
    linkerSettings: windowsLinkerSettings
  )
)
packageTargets.append(
  .target(
    name: "CNativeAPIPlatformWASI",
    path: "Sources/CNativeAPIPlatformWASI",
    exclude: platformExcludesByName["wasi"] ?? [],
    sources: ["CoreSources"],
    publicHeadersPath: "include",
    cxxSettings: wasiCompatCxxSettings
  )
)
packageTargets.append(
  .target(
    name: "CNativeAPIPlatformAndroid",
    path: "Sources/CNativeAPIPlatformAndroid",
    exclude: platformExcludesByName["android"] ?? [],
    sources: ["CoreSources"],
    publicHeadersPath: "include",
    cxxSettings: sharedCxxSettings,
    linkerSettings: androidLinkerSettings
  )
)
packageTargets.append(
  .target(
    name: "CNativeAPI",
    dependencies: [
      .target(name: "CNativeAPIPlatformMacOS", condition: .when(platforms: [.macOS])),
      .target(name: "CNativeAPIPlatformIOS", condition: .when(platforms: [.iOS])),
      .target(name: "CNativeAPIPlatformLinux", condition: .when(platforms: [.linux])),
      .target(name: "CNativeAPIPlatformWindows", condition: .when(platforms: [.windows])),
      .target(name: "CNativeAPIPlatformWASI", condition: .when(platforms: [.wasi])),
      .target(name: "CNativeAPIPlatformAndroid", condition: .when(platforms: [.android])),
    ],
    path: "Sources/CNativeAPI",
    exclude: commonExcludes,
    publicHeadersPath: "include",
    cxxSettings: wasiCompatCxxSettings
  )
)
packageTargets.append(
  .target(
    name: "NativeAPI",
    dependencies: ["CNativeAPI"],
    path: "Sources/NativeAPI",
    exclude: swiftExcludes,
    swiftSettings: nativeSwiftSettings
  )
)
packageTargets.append(
  .testTarget(
    name: "NativeAPITests",
    dependencies: ["NativeAPI"],
    path: "Tests/NativeAPITests"
  )
)

let package = Package(
  name: "NativeAPI",
  platforms: [.macOS(.v11), .iOS(.v13)],
  products: [
    .library(name: "NativeAPI", targets: ["NativeAPI"]),
    .library(name: "CNativeAPI", targets: ["CNativeAPI"]),
  ],
  targets: packageTargets,
  cxxLanguageStandard: cxxStandard
)
