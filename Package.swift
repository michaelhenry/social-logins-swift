// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "social-logins-swift",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "SocialLogins",
            targets: ["SocialLoginsFeature"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/pointfreeco/swift-composable-architecture", .upToNextMinor(from: "1.26.2")),
        .package(url: "https://github.com/google/GoogleSignIn-iOS", .upToNextMinor(from: "10.1.0")),
        .package(url: "https://github.com/facebook/facebook-ios-sdk", .upToNextMinor(from: "19.0.1")),
    ],
    targets: [
        .target(
            name: "SocialLoginsFeature",
            dependencies: [
                .product(name: "ComposableArchitecture", package: "swift-composable-architecture"),
                .product(name: "GoogleSignInSwift", package: "GoogleSignIn-iOS"),
                .product(name: "FacebookCore", package: "facebook-ios-sdk"),
                .product(name: "FacebookLogin", package: "facebook-ios-sdk"),
            ]
        ),
    ]
)
