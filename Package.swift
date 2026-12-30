// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillCSJAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "CSJAdapter", targets: ["CSJAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC.git", exact: "5.12.4"),
        .package(url: "https://github.com/volcengine/Ads-CN.git", exact: "7.9.9")
    ],
    targets: [
        .binaryTarget(name: "WindMillCSJAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/b66b1673239b14ad5a83c6da507a9fa44f1a15289cca32ef1a1f16bd56578c92/WindMillCSJAdapter.xcframework.zip", checksum: "b66b1673239b14ad5a83c6da507a9fa44f1a15289cca32ef1a1f16bd56578c92"),
        .target(name: "CSJAdapterSupport", dependencies: [
            .target(name: "WindMillCSJAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc"),
            .product(name: "BUAdSDK", package: "ads-cn")
        ])
    ]
)
