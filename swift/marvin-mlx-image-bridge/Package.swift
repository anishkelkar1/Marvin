// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "marvin-mlx-image-bridge",
    platforms: [.macOS(.v26)],
    products: [
        .executable(name: "marvin-mlx-inpaint", targets: ["MarvinMLXInpaint"]),
        .executable(name: "marvin-mlx-colorize", targets: ["MarvinMLXColorize"]),
    ],
    dependencies: [
        .package(url: "https://github.com/xocialize/mlx-lama-swift", branch: "main"),
        .package(url: "https://github.com/xocialize/mlx-ddcolor-swift", branch: "main"),
    ],
    targets: [
        .executableTarget(
            name: "MarvinMLXInpaint",
            dependencies: [
                .product(name: "LaMa", package: "mlx-lama-swift"),
                .product(name: "MIGAN", package: "mlx-lama-swift"),
            ]
        ),
        .executableTarget(
            name: "MarvinMLXColorize",
            dependencies: [
                .product(name: "DDColor", package: "mlx-ddcolor-swift"),
            ]
        ),
    ]
)
