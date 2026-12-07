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
let activePlatform: String
let nativeDependencies: [Target.Dependency]
var nativeCxxSettings: [CXXSetting]
let nativeLinkerSettings: [LinkerSetting]
let systemTargets: [Target]

#if os(macOS)
activePlatform = "macos"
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
activePlatform = "linux"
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
activePlatform = "windows"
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
activePlatform = ""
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

// Convention-based module filtering matching core/cmake/ModuleFilter.cmake:
//   NATIVEAPI_INCLUDE_MODULES - comma/semicolon-separated stems; auto-resolves
//                               transitive local #include dependencies.
//   NATIVEAPI_EXCLUDE_MODULES - comma/semicolon-separated stems or features
//                               (e.g. shortcut_media); removes matching files
//                               and defines NATIVEAPI_EXCLUDE_<UPPER_NAME>.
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
        return (String(base.dropLast(suffix.count)), "platform")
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

var swiftExcludes: [String] = []
var nativeSwiftSettings: [SwiftSetting] = []

if !includeModules.isEmpty || !excludeModules.isEmpty {
  let fm = FileManager.default
  let coreSrcDir = coreDirectory.appendingPathComponent("src").resolvingSymlinksInPath()
  let coreSrcPath = coreSrcDir.path
  let existingExcludes = Set(excludes)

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

  // Collect all active source files (.cpp, .mm, .c) under core/src for this platform.
  var allRelSources: [String] = []
  let subdirs = ["", "foundation", "capi"] + (activePlatform.isEmpty ? [] : ["platform/\(activePlatform)"])
  for sub in subdirs {
    let dir = sub.isEmpty ? coreSrcDir : coreSrcDir.appendingPathComponent(sub)
    for entry in (try? fm.contentsOfDirectory(atPath: dir.path)) ?? [] {
      let ext = URL(fileURLWithPath: entry).pathExtension
      guard ext == "cpp" || ext == "mm" || ext == "c" else { continue }
      let rel = sub.isEmpty ? entry : "\(sub)/\(entry)"
      if existingExcludes.contains("core/src/" + rel) { continue }
      allRelSources.append(rel)
    }
  }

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
      if rel.hasPrefix("foundation/") || rel == "capi/common_c.cpp" || rel == "capi/string_utils_c.cpp" {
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

  for mod in excludeModules {
    nativeCxxSettings.append(.define("NATIVEAPI_EXCLUDE_\(upperMacroToken(mod))", to: "1"))
  }

  for rel in allRelSources {
    let stem = sourceStem(rel).stem
    if !keptSources.contains(rel) || excludeSet.contains(stem) {
      excludes.append("core/src/" + rel)
      keptSources.remove(rel)
    }
  }

  let keptCapiStems = Set(keptSources.compactMap { rel -> String? in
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
