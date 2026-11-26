// swift-tools-version:5.9

import PackageDescription

let package = Package(
  name: "DifferenceKit",
  platforms: [
    .iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v9)
  ],
  products: [
    .library(name: "DifferenceKitDynamic", type: .dynamic, targets: ["DifferenceKit"])
  ],
  targets: [
    .target(
      name: "DifferenceKit",
      path: "Sources",
      exclude: ["Info.plist"]
    ),
    .testTarget(
      name: "DifferenceKitTests",
      dependencies: ["DifferenceKit"],
      path: "Tests"
    )
  ],
  swiftLanguageVersions: [.v4_2, .v5]
)
