// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillCSJAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "CSJAdapter", targets: ["CSJAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.12.3"),
        .package(url: "https://github.com/volcengine/Ads-CN.git", exact: "7.9.9")
    ],
    targets: [
        .binaryTarget(name: "WindMillCSJAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/b5c493e6e2156547750f4f6df7670dd9b03bc96f113cd268b25eb2276870d5a8/WindMillCSJAdapter.xcframework.zip", checksum: "b5c493e6e2156547750f4f6df7670dd9b03bc96f113cd268b25eb2276870d5a8"),
        .target(name: "CSJAdapterSupport", dependencies: [
            .target(name: "WindMillCSJAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "BUAdSDK", package: "ads-cn")
        ])
    ]
)
