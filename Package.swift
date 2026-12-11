// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "AMADocScanner",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "AMADocScanner",
            targets: ["AMADocScanner"]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "docscanner_ios",
            url: "https://vbmobileidstorage.blob.core.windows.net/ios/DocScannerIOS/DocScanner-5.1.0.xcframework.zip",
            checksum: "7fdb0d4858598976e834d99c579718c09521f2f9fac4da90be20e53afc5f5bf5"
        ),
        .target(
            name: "AMADocScanner",
            dependencies: ["docscanner_ios"],
            path: "Sources"
        )
    ]
)
