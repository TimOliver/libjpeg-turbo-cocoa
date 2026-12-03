// swift-tools-version: 5.9

import PackageDescription

let version = "3.2.1"
let baseURL = "https://github.com/TimOliver/libjpeg-turbo-cocoa/releases/download/\(version)"

let package = Package(
    name: "libjpeg-turbo-cocoa",
    platforms: [
        .iOS(.v16),
        .macOS(.v13),
        .tvOS(.v16),
        .visionOS(.v1)
    ],
    products: [
        .library(name: "turbojpeg", targets: ["turbojpeg"]),
        .library(name: "turbojpeg-dynamic", targets: ["turbojpeg-dynamic"]),
        .library(name: "libjpeg", targets: ["libjpeg"]),
        .library(name: "libjpeg-dynamic", targets: ["libjpeg-dynamic"]),
    ],
    targets: [
        .binaryTarget(
            name: "turbojpeg",
            url: "\(baseURL)/libjpeg-turbo-v\(version)-xcframework-turbojpeg-static.zip",
            checksum: "dcdb6cda6c84bcf2ba38d78c1622505d605aa774e7448757614cf97b2969f413"
        ),
        .binaryTarget(
            name: "turbojpeg-dynamic",
            url: "\(baseURL)/libjpeg-turbo-v\(version)-xcframework-turbojpeg-dynamic.zip",
            checksum: "9a2e3d3d79485991e13baef2768d22e4661ecd7fc8b3367d750cddd39d72d428"
        ),
        .binaryTarget(
            name: "libjpeg",
            url: "\(baseURL)/libjpeg-turbo-v\(version)-xcframework-jpeglib-static.zip",
            checksum: "c2c02a83994a6f4eebf16a8087d1e4277f6d8d98e87ea2b69113f114dfa3ce3d"
        ),
        .binaryTarget(
            name: "libjpeg-dynamic",
            url: "\(baseURL)/libjpeg-turbo-v\(version)-xcframework-jpeglib-dynamic.zip",
            checksum: "01b80976706ae7f21fac6ddabb3faaf8a7f0281e31bea43f1f7efadc56be5f55"
        ),
    ]
)
