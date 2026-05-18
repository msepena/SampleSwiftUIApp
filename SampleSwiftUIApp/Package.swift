// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "SampleSwiftUIApp",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "SampleSwiftUIApp",
            targets: ["SampleSwiftUIApp"]
        )
    ],
    dependencies: [],
    targets: [
        .target(
            name: "SampleSwiftUIApp",
            dependencies: [],
            path: "Sources"
        ),
        .testTarget(
            name: "SampleSwiftUIAppTests",
            dependencies: ["SampleSwiftUIApp"],
            path: "Tests"
        )
    ]
)
