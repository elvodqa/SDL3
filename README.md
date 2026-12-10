# SDL3 for Swift

[![Swift Versions](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Felvodqa%2FSDL3%2Fbadge%3Ftype%3Dswift-versions)](https://swiftpackageindex.com/elvodqa/SDL3)
[![Platforms](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Felvodqa%2FSDL3%2Fbadge%3Ftype%3Dplatforms)](https://swiftpackageindex.com/elvodqa/SDL3)
[![Release](https://img.shields.io/github/v/release/elvodqa/SDL3?sort=semver)](https://github.com/elvodqa/SDL3/releases)
[![License](https://img.shields.io/github/license/elvodqa/SDL3)](LICENSE)

Package mostly provides raw C bindings for SDL3 with some convenience types for macros that couldn't be imported.

## Requirements

- Swift 6.4 or later
- macOS 15 or later
- SDL3 installed on your system:
  - macOS: `brew install sdl3`
  - Debian/Ubuntu: `sudo apt install libsdl3-dev`
  - Other platforms: see the [SDL3 installation guide](https://github.com/libsdl-org/SDL/blob/main/INSTALL.md)

## Installation

Add the package to your `Package.swift` dependencies:

```swift
dependencies: [
    .package(url: "https://github.com/elvodqa/SDL3.git", from: "0.1.0")
]
```

Then add `SDL3` to your target's dependencies:

```swift
.target(
    name: "MyApp",
    dependencies: ["SDL3"]
)
```

## Usage

```swift
import SDL3

let flags: WindowFlags = [.resizable, .hidden]
print(flags.sdl)

SDL_Init(SDL_INIT_VIDEO)
```

The raw C API is re-exported, so any `SDL_*` symbol is available after `import SDL3`.

## License

This package is released under the MIT license. See [LICENSE](LICENSE) for details.
SDL3 itself is licensed under the [zlib license](https://github.com/libsdl-org/SDL/blob/main/LICENSE.txt).
