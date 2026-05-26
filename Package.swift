// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ToolTranslateiPad",
    platforms: [
        .iOS(.v16),
        .macOS(.v13)
    ],
    products: [
        .library(name: "ToolTranslateCore", targets: ["ToolTranslateCore"])
    ],
    targets: [
        .target(
            name: "ToolTranslateCore",
            path: "Shared/Core"
        ),
        .testTarget(
            name: "ToolTranslateCoreTests",
            dependencies: ["ToolTranslateCore"],
            path: "Tests/ToolTranslateCoreTests"
        )
    ]
)
