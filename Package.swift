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
        .package(path: "../Perfect-NIO"),
        .package(path: "../Perfect-CRUD"),
        .package(path: "../Perfect-MySQL"),
        .package(path: "../Perfect-Logger"),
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
