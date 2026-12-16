// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "gainsightpx",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "gainsightpx", targets: ["gainsightpx"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/Gainsight-Central/px-ios.git", exact: "1.13.0"),
    ],
    targets: [
        .target(
            name: "gainsightpx",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "PXKit", package: "px-ios"),
            ]
        )
    ]
)
