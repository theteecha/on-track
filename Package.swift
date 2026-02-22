// swift-tools-version: 5.10
import PackageDescription

let package = Package(
    name: "RecoveryHRWatch",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .library(name: "RecoveryHRWatch", targets: ["RecoveryHRWatch"])
    ],
    targets: [
        .target(
            name: "RecoveryHRWatch",
            path: "RecoveryHRWatch"
        ),
        .testTarget(
            name: "RecoveryHRWatchTests",
            dependencies: ["RecoveryHRWatch"],
            path: "RecoveryHRWatchTests"
        )
    ]
)
