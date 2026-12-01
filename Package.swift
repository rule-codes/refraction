// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "refraction",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [.library(name: "Refraction", targets: ["Refraction"])],
    dependencies: [
        .package(url: "https://github.com/rule-codes/angle", branch: "main"),
        .package(url: "https://github.com/rule-codes/numeric", branch: "main"),
        .package(url: "https://github.com/rule-codes/vector", branch: "main"),
    ],
    targets: [
        .target(
            name: "Refraction",
            dependencies: [
                .product(name: "Angle", package: "angle"),
                .product(name: "Vector", package: "vector"),
            ]
        ),
        .testTarget(
            name: "Refraction Tests",
            dependencies: [
                .target(name: "Refraction"),
                .product(name: "Numeric", package: "numeric"),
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
