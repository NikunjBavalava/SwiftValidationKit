// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "SwiftValidationKit",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .tvOS(.v15),
        .watchOS(.v8)
    ],
    products: [
        .library(
            name: "SwiftValidationKit",
            targets: ["SwiftValidationKit"]
        )
    ],
    targets: [
        .target(
            name: "SwiftValidationKit",
            path: "Sources/SwiftValidationKit"
        ),
        .testTarget(
            name: "SwiftValidationKitTests",
            dependencies: ["SwiftValidationKit"],
            path: "Tests/SwiftValidationKitTests"
        )
    ]
)
