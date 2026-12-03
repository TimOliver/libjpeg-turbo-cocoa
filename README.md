# libjpeg-turbo for Apple Platforms

Pre-built [libjpeg-turbo](https://github.com/libjpeg-turbo/libjpeg-turbo) xcframeworks for Apple platforms, distributed via Swift Package Manager.

## Supported Platforms

| Platform | Architectures | Minimum Version |
|----------|--------------|-----------------|
| iOS | arm64 | 16.0 |
| iOS Simulator | arm64, x86_64 | 16.0 |
| Mac Catalyst | arm64, x86_64 | 16.0 |
| macOS | arm64, x86_64 | 13.0 |
| tvOS | arm64 | 16.0 |
| tvOS Simulator | arm64, x86_64 | 16.0 |
| visionOS | arm64 | 1.0 |
| visionOS Simulator | arm64 | 1.0 |

## Libraries

This package provides two libraries from libjpeg-turbo:

- **turbojpeg** — The TurboJPEG API (recommended, simpler and higher-level). This binary also contains the complete libjpeg API, and ships its headers too (see below).
- **libjpeg** — The traditional libjpeg API only.

Both are available as static and dynamic variants. Each xcframework contains slices for every supported platform, so a single product works across all of them.

## Swift Package Manager

Add this package to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/TimOliver/libjpeg-turbo-cocoa.git", from: "3.2.1")
]
```

Then add one product to your target:

```swift
.target(
    name: "YourTarget",
    dependencies: [
        .product(name: "turbojpeg", package: "libjpeg-turbo-cocoa"),
    ]
)
```

Or add it via Xcode: File > Add Package Dependencies, and enter the repository URL.

### Available Products

| Product | Linkage | APIs |
|---------|---------|------|
| `turbojpeg` | static | TurboJPEG + libjpeg |
| `turbojpeg-dynamic` | dynamic | TurboJPEG + libjpeg |
| `libjpeg` | static | libjpeg |
| `libjpeg-dynamic` | dynamic | libjpeg |

> **Depend on either `turbojpeg` or `libjpeg`, never both.** Each binary carries its own copy of libjpeg, so linking both produces duplicate-symbol errors for every `jpeg_*` function. If you need the TurboJPEG API at all, use `turbojpeg` and get the libjpeg API from it as described below.

### Using the libjpeg API from `turbojpeg`

The `turbojpeg` framework ships the libjpeg headers (`jpeglib.h`, `jerror.h`, `jmorecfg.h`, `jconfig.h`) alongside `turbojpeg.h`, exposed as an explicit submodule so that a plain `import turbojpeg` doesn't pull libjpeg's typedefs (`boolean`, `JSAMPLE`, `INT32`, …) into your namespace.

From Swift:

```swift
import turbojpeg          // TurboJPEG API only (tj3*)
import turbojpeg.jpeglib  // adds the libjpeg API (jpeg_*)
```

From C / Objective-C:

```c
#include <turbojpeg/turbojpeg.h>
#include <turbojpeg/jpeglib.h>
#include <turbojpeg/jerror.h>
```

Because the headers and the binary come from the same build, `jpeg_CreateDecompress`'s version and struct-size checks are guaranteed to match.

### Swift note: `tj3Init`

Since libjpeg-turbo 3.2, upstream defines `tj3Init()` as a function-like macro over `tj3InitVersion()`, which Swift cannot import. The `turbojpeg` framework ships a small Swift-only shim header (`turbojpeg-swift.h`, guarded on `__swift__`) that restores `tj3Init` as a real function with identical behavior, so existing Swift code keeps compiling. C, C++ and Objective-C consumers see upstream's header exactly as shipped.

## Building from Source

### Prerequisites

- Xcode (with command-line tools)
- CMake

### Build Commands

```sh
# Build all platforms
sh build.sh all

# Build a single platform
sh build.sh ios
sh build.sh macos
sh build.sh tvos
sh build.sh visionos

# Package xcframeworks into zips with checksums
sh build.sh package
```

### Custom Version

Override the libjpeg-turbo version with an environment variable:

```sh
LIBJPEGTURBO_TAG_VERSION=3.2.0 sh build.sh all
```

Default version: **3.2.1**

## Output

After running `sh build.sh all`, you'll find:

- `build-<platform>/static/` and `build-<platform>/dynamic/` — Per-platform xcframeworks
- `build-combined/` — Combined all-platform xcframeworks (these are what SPM uses)
- `output/` — Zipped xcframeworks with checksums for distribution

Zip filenames follow the pattern `libjpeg-turbo-v<version>-xcframework-<module>-<linkage>.zip` for the combined xcframeworks, and `libjpeg-turbo-v<version>-xcframework-<platform>-<module>-<linkage>.zip` for the per-platform ones.

## CI / Releases

Releases are built via a GitHub Actions workflow (`build.yml`), triggered manually with a libjpeg-turbo version number input. The workflow builds all platforms, updates the checksums in `Package.swift`, and uploads the per-platform and combined xcframework zips as release assets.

## License

This build system is released into the public domain (Unlicense). libjpeg-turbo itself is distributed under multiple licenses — see the [libjpeg-turbo license](https://github.com/libjpeg-turbo/libjpeg-turbo/blob/main/LICENSE.md) for details.
