// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CcgLTF_Apple", url: "https://github.com/fireblade-engine/swift-cgltf/releases/download/1.15.2/CcgLTF_Apple.artifactbundle.zip", checksum: "1613c75c6ba9d1c5dc60c9e4638e59d2b9311888ae118d2d6d1d83341f826ffe"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CcgLTF_Linux", url: "https://github.com/fireblade-engine/swift-cgltf/releases/download/1.15.2/CcgLTF_Linux.artifactbundle.zip", checksum: "70f88e4ce7811d8465a6787b1e0c4b28b6185f488f6c970cfb9c8720a412a52e"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CcgLTF_Windows", url: "https://github.com/fireblade-engine/swift-cgltf/releases/download/1.15.2/CcgLTF_Windows.artifactbundle.zip", checksum: "0c891efde1bb265162a2af672690f06b37d0e984c41043cde5c894f652cdfb9d"),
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
