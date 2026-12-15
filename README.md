# swift-cgltf

[![license](https://img.shields.io/badge/license-MIT-brightgreen.svg)](LICENSE)
[![release](https://img.shields.io/github/v/release/fireblade-engine/swift-cgltf)](https://github.com/fireblade-engine/swift-cgltf/releases/latest)
[![build](https://github.com/fireblade-engine/swift-cgltf/actions/workflows/dependency.yml/badge.svg?branch=main)](https://github.com/fireblade-engine/swift-cgltf/actions/workflows/dependency.yml)
[![spi-swift-versions](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Ffireblade-engine%2Fswift-cgltf%2Fbadge%3Ftype%3Dswift-versions)](https://swiftpackageindex.com/fireblade-engine/swift-cgltf)
[![spi-swift-platforms](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Ffireblade-engine%2Fswift-cgltf%2Fbadge%3Ftype%3Dplatforms)](https://swiftpackageindex.com/fireblade-engine/swift-cgltf)

[cgLTF](https://github.com/jkuhlmann/cgltf), a glTF 2.0 loader in C, as a Swift package with prebuilt static libraries. Developed and maintained as part of the [Fireblade Game Engine project](https://github.com/fireblade-engine).

---

## Installation

swift-cgltf requires Swift 6.2 or later and Swift Package Manager (SPM). It supports macOS, iOS, tvOS, and visionOS (arm64), Linux (x86_64), and Windows (x86_64).

Add it to your `Package.swift`, with `<version>` replaced by the [latest release](https://github.com/fireblade-engine/swift-cgltf/releases/latest):

```swift
// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "MyGame",
    platforms: [.macOS(.v15)],
    dependencies: [
        .package(url: "https://github.com/fireblade-engine/swift-cgltf.git", exact: "<version>")
    ],
    targets: [
        .executableTarget(
            name: "MyGame",
            dependencies: [.product(name: "cgLTF", package: "swift-cgltf")])
    ]
)
```

> [!IMPORTANT]
> Depend on a release, not on `main`: the prebuilt libraries are attached to releases only.

---

## Quickstart

The `cgLTF` module exposes the C API of `cgltf.h` unchanged (the separate writer, `cgltf_write.h`, is not included):

```swift
import cgLTF

func meshCount(inFileAt path: String) -> Int? {
    var options = cgltf_options()
    var data: UnsafeMutablePointer<cgltf_data>?
    guard cgltf_parse_file(&options, path, &data) == cgltf_result_success, let data else {
        return nil
    }
    defer { cgltf_free(data) }
    return Int(data.pointee.meshes_count)
}
```

The full API is documented in the [cgLTF repository](https://github.com/jkuhlmann/cgltf).

---

## Versioning

Versions follow upstream: MAJOR.MINOR is the cgLTF version, and PATCH is the upstream patch × 100 plus the revision of this package. Each release names the exact upstream tag.

---

## Contributing

This project is maintained by [Christian Treffs](https://github.com/ctreffs). Report problems with the library itself [upstream](https://github.com/jkuhlmann/cgltf/issues), and problems with this package [here](https://github.com/fireblade-engine/swift-cgltf/issues).

How to build, test, update, and release it: [dependency repo guide](https://github.com/fireblade-engine/shared-actions/blob/main/docs/dependency-repos.md).

---

## License

The code in this repository is licensed under the MIT License. See [LICENSE](LICENSE) for details.

The packaged library keeps its own license, which your product must also follow: cgLTF, MIT License, [LICENSES/cgLTF.txt](LICENSES/cgLTF.txt).
