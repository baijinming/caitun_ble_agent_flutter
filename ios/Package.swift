// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "caitun_ble_agent_flutter",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "caitun_ble_agent_flutter",
            targets: ["caitun_ble_agent_flutter"]
        ),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "caitun_ble_agent_flutter",
            dependencies: ["CaitunBleAgent"],
            path: "Classes",
            publicHeadersPath: nil,
            cSettings: [
                .headerSearchPath("Classes")
            ],
            linkerSettings: [
                .linkedFramework("CoreBluetooth"),
                .linkedFramework("AudioToolbox"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("CoreAudio")
            ]
        ),
        .binaryTarget(
            name: "CaitunBleAgent",
            path: "Frameworks/CaitunBleAgent.xcframework"
        )
    ]
)

