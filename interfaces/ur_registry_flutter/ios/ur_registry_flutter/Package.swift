// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ur_registry_flutter",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "ur-registry-flutter", targets: ["ur_registry_flutter"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "ur_registry_flutter",
            dependencies: [
                "URRegistryFFI",
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ]
        ),
        // Static Rust archive built by `make generate_xcframework`. Its headers carry a
        // module map, so the plugin reaches the C API with `import URRegistryFFI`.
        .binaryTarget(
            name: "URRegistryFFI",
            path: "URRegistryFFI.xcframework"
        )
    ]
)
