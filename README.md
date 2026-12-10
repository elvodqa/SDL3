# SDL3 for Swift

[![Swift Versions](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Felvodqa%2FSDL3%2Fbadge%3Ftype%3Dswift-versions)](https://swiftpackageindex.com/elvodqa/SDL3)
[![Platforms](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Felvodqa%2FSDL3%2Fbadge%3Ftype%3Dplatforms)](https://swiftpackageindex.com/elvodqa/SDL3)
[![Release](https://img.shields.io/github/v/release/elvodqa/SDL3?sort=semver)](https://github.com/elvodqa/SDL3/releases)
[![License](https://img.shields.io/github/license/elvodqa/SDL3)](LICENSE)

Package mostly provides raw C bindings for SDL3 with some convenience types for macros that couldn't be imported.

## Requirements

- Swift 6.4 or later
- macOS 15 or later, iOS 15 or later, Linux, or Windows
- No system SDL3 installation required — prebuilt static libraries are bundled with the package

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

## Bundled SDL3 libraries

The package ships SDL 3.4.22 as a SwiftPM artifact bundle in
`Artifacts/CSDL3.artifactbundle`, so consumers do not need to install SDL3
separately.

| Platform | Architectures | Notes |
| --- | --- | --- |
| macOS | arm64, x86_64 | Full SDL feature set, linked against Apple frameworks |
| iOS | arm64, arm64 simulator, x86_64 simulator | Full SDL feature set, linked against Apple frameworks |
| Linux | x86_64, aarch64 | X11, ALSA and PulseAudio support (loaded dynamically at runtime) |
| Windows | x86_64 | Direct3D 11/12, WASAPI and XInput support (MSVC ABI) |

Linux builds do not currently enable Wayland, PipeWire, OpenGL, Vulkan or
KMSDRM. Windows builds use the MSVC ABI; MinGW is not supported.

## Usage

```swift
import SDL3

let flags: WindowFlags = [.resizable, .hidden]
print(flags.sdl)

SDL_Init(SDL_INIT_VIDEO)
```

The raw C API is re-exported, so any `SDL_*` symbol is available after `import SDL3`.

## License

The Swift package is released under the MIT license. See [LICENSE](LICENSE) for details.

The bundled SDL3 binaries are licensed under the zlib license. See
[Artifacts/CSDL3.artifactbundle/LICENSE.txt](Artifacts/CSDL3.artifactbundle/LICENSE.txt)
for the SDL license text.
