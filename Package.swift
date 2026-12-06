// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "GreenhouseClimateControl",
    products: [
        .library(
            name: "GreenhouseClimateControl",
            targets: ["GreenhouseClimateControl"]
        )
    ],
    targets: [
        .target(
            name: "GreenhouseClimateControl"
        ),
        .testTarget(
            name: "GreenhouseClimateControlTests",
            dependencies: ["GreenhouseClimateControl"]
        )
    ]
)