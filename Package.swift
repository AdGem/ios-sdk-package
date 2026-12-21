// swift-tools-version:6.2
import PackageDescription

let package = Package(
    name: "AdGem",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "AdGem", targets: ["AdGemSdk"])
    ],
    targets: [
        .binaryTarget(
            name: "AdGemSdk",
            url: "https://adgem-framework.s3.amazonaws.com/iOS-4.0.1.zip",
            checksum: "8a3f81e9e3560242569e3111e91cb0272d707d1c28525fe91f3b0a56163d0caa"
        )
    ]
)
