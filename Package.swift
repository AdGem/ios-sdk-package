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
            url: "https://adgem-framework.s3.amazonaws.com/iOS-4.0.0.zip",
            checksum: "92737e0dc2d2d9ef474183e529ba3040d74c2a35e895802b9ab858921a05181b"
        )
    ]
)
