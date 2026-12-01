// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorSslPinning",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorSslPinning",
            targets: ["SSLPinningPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "SSLPinningPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/SSLPinningPlugin"),
        .testTarget(
            name: "SSLPinningPluginTests",
            dependencies: ["SSLPinningPlugin"],
            path: "ios/Tests/SSLPinningPluginTests")
    ]
)
