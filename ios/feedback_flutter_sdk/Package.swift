// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "feedback_flutter_sdk",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "feedback-flutter-sdk", targets: ["feedback_flutter_sdk"])
    ],
    dependencies: [
        // 2.0.x like the podspec's `s.dependency 'Pisano', '~> 2.0.0'`, from 2.0.1:
        // the CocoaPods Trunk is read-only and stops at 2.0.0, SPM has the fixes.
        .package(url: "https://github.com/Pisano/pisano-ios.git", .upToNextMinor(from: "2.0.1"))
    ],
    targets: [
        .target(
            name: "feedback_flutter_sdk",
            dependencies: [
                .product(name: "PisanoFeedback", package: "pisano-ios")
            ]
        )
    ]
)
