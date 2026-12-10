# Bundled SDL3 binaries

`CSDL3.artifactbundle` contains statically linked SDL 3.4.22 libraries for macOS,
iOS, Linux and Windows. SwiftPM selects the variant matching the target triple.

## Slices

| Directory | Triple(s) |
| --- | --- |
| `macos-arm64` | `arm64-apple-macosx` |
| `macos-x86_64` | `x86_64-apple-macosx` |
| `ios-arm64` | `arm64-apple-ios` |
| `ios-sim-arm64` | `arm64-apple-ios-simulator` |
| `ios-sim-x86_64` | `x86_64-apple-ios-simulator` |
| `linux-x86_64` | `x86_64-unknown-linux-gnu` |
| `linux-aarch64` | `aarch64-unknown-linux-gnu` |
| `windows-x86_64` | `x86_64-unknown-windows-msvc` |

## Rebuilding

The binaries were built from the SDL 3.4.22 source release with `SDL_STATIC=ON`,
`SDL_SHARED=OFF` and `SDL_TESTS`, `SDL_EXAMPLES`, `SDL_TEST_LIBRARY` disabled.

- Apple slices: CMake + Xcode toolchain (`arm64`/`x86_64`, deployment target 15.0).
- Linux slices: CMake with glibc cross toolchains; X11, ALSA and PulseAudio are
  enabled in shared-loading mode.
- Windows slice: CMake + `clang-cl` targeting `x86_64-pc-windows-msvc` with the
  Windows SDK/CRT provided by `xwin`; MSVC runtime (`/MD`) is used.

The public headers are taken from the SDL install tree and are identical across
platforms.
