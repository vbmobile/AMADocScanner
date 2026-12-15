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
            url: "https://vbmobileidstorage.blob.core.windows.net/ios/DocScannerIOS/DocScanner-5.1.0_Signed.xcframework.zip",
            checksum: "a5ec4d48cadb5cad8f0f9b499cf1b6e0b39eb367c68da77bc34e4228a23fd101"
        ),
        .target(
            name: "AMADocScanner",
            dependencies: ["docscanner_ios"],
            path: "Sources"
        )
    ]
)
