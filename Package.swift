// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillKSAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "KSAdapter", targets: ["KSAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK.git", exact: "5.12.2"),
        .package(url: "https://github.com/songgangqiang0619/KSAdSDK.git", exact: "5.11.20")
    ],
    targets: [
        .binaryTarget(name: "WindMillKSAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/0b3f77adcb4936c8107eb88fd0415d2cd787a85d5bc9015f0ff469c132e87911/WindMillKSAdapter.xcframework.zip", checksum: "0b3f77adcb4936c8107eb88fd0415d2cd787a85d5bc9015f0ff469c132e87911"),
        .target(name: "KSAdapterSupport", dependencies: [
            .target(name: "WindMillKSAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk"),
            .product(name: "KSAdSDK", package: "ksadsdk")
        ])
    ]
)
