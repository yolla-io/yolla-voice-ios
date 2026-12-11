// swift-tools-version: 5.9
// Copyright (c) 2026 Yolla Calls International OÜ. All rights reserved.
// The Yolla Voice SDK binary is proprietary software of Yolla Calls International OÜ, used only under a commercial license
// agreement with Yolla Calls International OÜ; see the LICENSE file. The example app in Examples/ is under the MIT License.
import PackageDescription

let package = Package(
    name: "YollaVoiceSDK",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "YollaVoiceSDK", targets: ["YollaVoiceSDK", "YollaVoiceSDKDependencies"]),
    ],
    dependencies: [
        .package(url: "https://github.com/stasel/WebRTC.git", exact: "155.0.0"),
    ],
    targets: [
        .binaryTarget(name: "YollaVoiceSDK", url: "https://github.com/yolla-io/yolla-voice-ios/releases/download/0.3.0/YollaVoiceSDK.xcframework.zip", checksum: "10daebe70002f5fcd35128e0295364e8c967590085c7a472bbf1469c42a7edea"),
        // A binary target cannot declare dependencies; this empty target brings WebRTC, which the binary links to.
        .target(name: "YollaVoiceSDKDependencies", dependencies: [.product(name: "WebRTC", package: "WebRTC")]),
    ]
)
