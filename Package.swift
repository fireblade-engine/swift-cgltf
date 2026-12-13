// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CcgLTF_Apple", url: "https://github.com/fireblade-engine/swift-cgltf/releases/download/1.15.0/CcgLTF_Apple.artifactbundle.zip", checksum: "04a48658aae0ad43c510df7a6150775b78873ea19069102418de8671dffa267f"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CcgLTF_Linux", url: "https://github.com/fireblade-engine/swift-cgltf/releases/download/1.15.0/CcgLTF_Linux.artifactbundle.zip", checksum: "1d66eca50fad129e6beab87deb54d2388d92a116ba844c2ba8effad71f2e403f"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CcgLTF_Windows", url: "https://github.com/fireblade-engine/swift-cgltf/releases/download/1.15.0/CcgLTF_Windows.artifactbundle.zip", checksum: "9957c81a45b560e29d70f88eca582656f7a6506b70f6e293c957fa51b4c27dc2"),
]
#else
let binaries: [Target] = []
#endif
// END BINARIES

let package = Package(
    name: "swift-cgltf",
    platforms: [.macOS(.v15), .iOS(.v18), .tvOS(.v26), .visionOS(.v26)],
    products: [.library(name: "cgLTF", targets: ["cgLTF"])],
    targets: binaries + [
        .target(name: "cgLTF", dependencies: binaries.map { .target(name: $0.name) }),
        .testTarget(name: "cgLTFTests", dependencies: ["cgLTF"])
    ]
)
