// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "RetroRecorderMac",
    platforms: [.macOS(.v13)],
    products: [
        .executable(name: "RetroRecorderMac", targets: ["RetroRecorderMac"])
    ],
    targets: [
        .executableTarget(
            name: "RetroRecorderMac",
            path: "Sources/RetroRecorderMac"
        )
    ]
)
