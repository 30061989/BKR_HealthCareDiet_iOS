// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "HealthCareDiet-iOS",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v16),
        .macOS(.v13)
    ],
    products: [
        .library(
            name: "HealthCareDiet_iOS",
            targets: ["HealthCareDiet_iOS"]
        )
    ],
    dependencies: [
        // Resolver cho dependency injection
        .package(url: "https://github.com/hmlongco/Resolver.git", exact: "1.5.1"),
        
        // Kingfisher cho image loading và caching
        .package(url: "https://github.com/onevcat/Kingfisher.git", exact: "8.5.0")
    ],
    targets: [
        .target(
            name: "HealthCareDiet_iOS",
            dependencies: [
                .product(name: "Resolver", package: "Resolver"),
                .product(name: "Kingfisher", package: "Kingfisher")
            ],
            path: "HealthCareDiet-iOS",
            plugins: [
                
            ]
        ),
    ],
    swiftLanguageVersions: [.v5]
)