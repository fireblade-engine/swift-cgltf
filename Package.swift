// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CcgLTF_Apple", url: "https://github.com/fireblade-engine/swift-cgltf/releases/download/1.15.4/CcgLTF_Apple.artifactbundle.zip", checksum: "349d4bb920e6b7642be429179e56bfded054909e41c530c09d29b5357fcdc201"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CcgLTF_Linux", url: "https://github.com/fireblade-engine/swift-cgltf/releases/download/1.15.4/CcgLTF_Linux.artifactbundle.zip", checksum: "a68ce35cfe0806791c43ef55204ca9ef6d683d413df7dcdde72a4513cb858833"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CcgLTF_Windows", url: "https://github.com/fireblade-engine/swift-cgltf/releases/download/1.15.4/CcgLTF_Windows.artifactbundle.zip", checksum: "c8a89caea0646845a8c9bd383f97b03aecd82556ae11044497abb397502b123f"),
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
