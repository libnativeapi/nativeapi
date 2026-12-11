// swift-tools-version:5.9
import PackageDescription

let package = Package(
  name: "SwiftWasiExample",
  platforms: [.macOS(.v11)],
  dependencies: [
    .package(name: "NativeAPI", path: "../../bindings/swift")
  ],
  targets: [
    .executableTarget(
      name: "SwiftWasiExample",
      dependencies: [.product(name: "NativeAPI", package: "NativeAPI")],
      path: "Sources/SwiftWasiExample",
      linkerSettings: [
        // The WASI linker defaults to a 64 KiB stack; Swift + C++ initialization
        // and calls benefit from a larger stack on both WASI runtimes and browsers.
        .unsafeFlags(["-Xlinker", "-z", "-Xlinker", "stack-size=16777216"], .when(platforms: [.wasi]))
      ]
    )
  ]
)
