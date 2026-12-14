// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CcgLTF_Apple", url: "https://github.com/fireblade-engine/swift-cgltf/releases/download/1.15.1/CcgLTF_Apple.artifactbundle.zip", checksum: "aead6a37ca2eea498df441ca29006fd6ea958ac98907e1fae5123f3d7533d0e4"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CcgLTF_Linux", url: "https://github.com/fireblade-engine/swift-cgltf/releases/download/1.15.1/CcgLTF_Linux.artifactbundle.zip", checksum: "5d933945cea2dc6267948b16f8140357268e1f24a3926ddda6b60448e3ed2b2e"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CcgLTF_Windows", url: "https://github.com/fireblade-engine/swift-cgltf/releases/download/1.15.1/CcgLTF_Windows.artifactbundle.zip", checksum: "d35d6b06948674697f1510e16c46cbbdd69d6c2684ded47b0d0a5a9a4c66f118"),
]
#else
let binaries: [Target] = []
#endif
// END BINARIES

// BEGIN PLATFORMS (written by the shared-actions manifest writer from its platforms.json; empty on main)
let platforms: [SupportedPlatform] = [.macOS("15.0"), .iOS("18.0"), .tvOS("26.0"), .visionOS("26.0")]
// END PLATFORMS

let package = Package(
    name: "swift-cgltf",
    platforms: platforms,
    products: [.library(name: "cgLTF", targets: ["cgLTF"])],
    targets: binaries + [
        .target(name: "cgLTF", dependencies: binaries.map { .target(name: $0.name) }),
        .testTarget(name: "cgLTFTests", dependencies: ["cgLTF"])
    ]
)
