// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "SDL3",
    platforms: [
        SupportedPlatform.macOS(.v15)
    ],
    products: [
        .library(name: "SDL3", targets: ["SDL3"]),
    ],
    targets: [
        .systemLibrary(name: "CSDL3", pkgConfig: "sdl3", providers: [.brewItem(["sdl3"]), .aptItem(["libsdl3-dev"])]),
        .target(name: "SDL3", dependencies: ["CSDL3"]),
    ]
)
