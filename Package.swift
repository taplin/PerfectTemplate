// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "PerfectTemplate",
    platforms: [
        .macOS(.v26),
    ],
    products: [
        .executable(name: "PerfectTemplate", targets: ["App"])
    ],
    dependencies: [
        .package(url: "https://github.com/taplin/Perfect-NIO.git", branch: "main"),
        .package(url: "https://github.com/taplin/Perfect-CRUD.git", branch: "main"),
        .package(url: "https://github.com/taplin/Perfect-MySQL.git", branch: "main"),
        .package(url: "https://github.com/taplin/Perfect-Logger.git", branch: "main"),
    ],
    targets: [
        .executableTarget(
            name: "App",
            dependencies: [
                .product(name: "PerfectNIO",     package: "Perfect-NIO"),
                .product(name: "PerfectNIOCRUD", package: "Perfect-NIO"),
                .product(name: "PerfectCRUD",    package: "Perfect-CRUD"),
                .product(name: "PerfectMySQL",   package: "Perfect-MySQL"),
                .product(name: "PerfectLogger",  package: "Perfect-Logger"),
            ]
        )
    ]
)
