// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "unicode-cldr",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Unicode CLDR", targets: ["Unicode CLDR"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-bcp-47", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-4217", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8601-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
    ],
    targets: [
        .target(
            name: "Unicode CLDR",
            dependencies: [
                .product(name: "IETF BCP 47", package: "ietf-bcp-47"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "ISO 4217", package: "iso-4217"),
                .product(name: "ISO 8601-1", package: "iso-8601-1"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .testTarget(
            name: "Unicode CLDR Tests",
            dependencies: [
                .target(name: "Unicode CLDR"),
                .product(name: "ISO 4217", package: "iso-4217"),
                .product(name: "ISO 8601-1", package: "iso-8601-1"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
