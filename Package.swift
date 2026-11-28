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
        .binaryTarget(name: "YollaVoiceSDK", url: "https://github.com/yolla-io/yolla-voice-ios/releases/download/0.2.0/YollaVoiceSDK.xcframework.zip", checksum: "4f2c0cbd8d22d2377f6cde38d46786f64bbb6fc73b29394c4262c6a732107d4e"),
        // A binary target cannot declare dependencies; this empty target brings WebRTC, which the binary links to.
        .target(name: "YollaVoiceSDKDependencies", dependencies: [.product(name: "WebRTC", package: "WebRTC")]),
    ]
)
