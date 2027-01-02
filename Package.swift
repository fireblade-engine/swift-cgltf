// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CcgLTF_Apple", url: "https://github.com/fireblade-engine/swift-cgltf/releases/download/1.15.5/CcgLTF_Apple.artifactbundle.zip", checksum: "bb1113f520863bd83b7a6296c9c4e4682fc4e2c4aac25a4483cbb4190591798d"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CcgLTF_Linux", url: "https://github.com/fireblade-engine/swift-cgltf/releases/download/1.15.5/CcgLTF_Linux.artifactbundle.zip", checksum: "0a693e1361c6faf4956790a8f6c8d399b7fc86502eae9a45cdcdec687c7188da"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CcgLTF_Windows", url: "https://github.com/fireblade-engine/swift-cgltf/releases/download/1.15.5/CcgLTF_Windows.artifactbundle.zip", checksum: "9651bab719c281b66bcda52e8b142bbfb185323fb4abcd92f6c7b40c66d70d5c"),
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
    platforms: platforms.isEmpty ? nil : platforms, // SwiftPM rejects an empty list
    products: [.library(name: "cgLTF", targets: ["cgLTF"])],
    targets: binaries + [
        .target(name: "cgLTF", dependencies: binaries.map { .target(name: $0.name) }),
        .testTarget(name: "cgLTFTests", dependencies: ["cgLTF"])
    ]
)
