// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "SR66UIView",

    platforms: [
        .iOS(.v13)
    ],
    
    products: [
        .library(
            name: "SR66UIView",
            targets: ["SR66UIView"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/harrisonkong/SR66UIViewAutoCornerExtension",
            from: "1.0.0"
        ),
        .package(
            url: "https://github.com/harrisonkong/SR66UIViewLengthCalculationBasis",
            from: "1.0.0"
        )
    ],
    targets: [
        .target(
            name: "SR66UIView",
            dependencies: [
                .product(
                    name: "SR66UIViewAutoCornerExtension",
                    package: "SR66UIViewAutoCornerExtension"
                ),
                .product(
                    name: "SR66UIViewLengthCalculationBasis",
                    package: "SR66UIViewLengthCalculationBasis"
                )
            ]
        )
    ]
)
