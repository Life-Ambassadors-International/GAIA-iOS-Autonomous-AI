// swift-tools-version: 5.9
// GAIA iOS Autonomous AI - Swift Package Manager Configuration
// Life Ambassadors International

import PackageDescription

let package = Package(
    name: "GAIA-iOS-Autonomous-AI",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(
            name: "GAIACore",
            targets: ["GAIACore"]
        ),
        .library(
            name: "GAIALocalLLM",
            targets: ["GAIALocalLLM"]
        )
    ],
    dependencies: [
        // Local LLM Integration - llama.cpp Swift wrapper
        .package(url: "https://github.com/ShenghaiWang/SwiftLLM", from: "1.0.0"),
        
        // MLX Swift for Apple Silicon optimization
        .package(url: "https://github.com/ml-explore/mlx-swift", from: "0.1.0"),
        
        // Speech Recognition & Synthesis
        .package(url: "https://github.com/huggingface/swift-transformers", from: "0.1.0"),
    ],
    targets: [
        .target(
            name: "GAIACore",
            dependencies: []
        ),
        .target(
            name: "GAIALocalLLM",
            dependencies: [
                "SwiftLLM",
                .product(name: "MLX", package: "mlx-swift"),
                .product(name: "MLXRandom", package: "mlx-swift"),
                "GAIACore"
            ],
            resources: [
                .copy("Models")
            ]
        ),
        .testTarget(
            name: "GAIACoreTests",
            dependencies: ["GAIACore"]
        )
    ]
)
