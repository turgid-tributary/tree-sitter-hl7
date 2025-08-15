// swift-tools-version:5.3

import Foundation
import PackageDescription

var sources = ["src/parser.c"]
if FileManager.default.fileExists(atPath: "src/scanner.c") {
    sources.append("src/scanner.c")
}

let package = Package(
    name: "TreeSitterHl7",
    products: [
        .library(name: "TreeSitterHl7", targets: ["TreeSitterHl7"]),
    ],
    dependencies: [
        .package(url: "https://github.com/tree-sitter/swift-tree-sitter", from: "0.8.0"),
    ],
    targets: [
        .target(
            name: "TreeSitterHl7",
            dependencies: [],
            path: ".",
            sources: sources,
            resources: [
                .copy("queries")
            ],
            publicHeadersPath: "bindings/swift",
            cSettings: [.headerSearchPath("src")]
        ),
        .testTarget(
            name: "TreeSitterHl7Tests",
            dependencies: [
                "SwiftTreeSitter",
                "TreeSitterHl7",
            ],
            path: "bindings/swift/TreeSitterHl7Tests"
        )
    ],
    cLanguageStandard: .c11
)
