// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "angle",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Angle", targets: ["Angle"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/trigonometry", branch: "main"),
        .package(url: "https://github.com/rule-codes/rational", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/tagged",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/scale",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/quantity", branch: "main"),
    ],
    targets: [
        .target(
            name: "Angle",
            dependencies: [
                .product(name: "Trigonometry", package: "trigonometry"),
                .product(name: "Rational", package: "rational"),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Scale", package: "scale"),
                .product(name: "Quantity", package: "quantity"),
            ],
            path: "Sources/Angle"
        ),
        .testTarget(
            name: "Angle Tests",
            dependencies: [
                .target(name: "Angle"),
                .product(name: "Rational", package: "rational"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Tests/Angle Tests"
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
