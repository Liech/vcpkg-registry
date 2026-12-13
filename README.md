# Custom vcpkg Registry

Custom vcpkg package registry for personal and third-party libraries used by the Volumetric / CADacomb / CADaver ecosystem.

## Available Packages

* **`vulcant`** (`0.0.1#6`): Vulkan rendering and compute abstraction library with optional `toolkit` feature.
* **`polyglot`** (`1.0.0#2`): Single API for Python and Lua scripting.
* **`cadacomb`** (`0.0.1#1`): Spatial data structures and CAD engine with optional `render` feature (`CADacombRender`).
* **`smlib`** (`0.1.0`): NVIDIA SMLib solid modeling kernel with `smlibpy` C++ extensions.
* **`ufbx`** (`0.23.1`): Single source file FBX file loader.
* **`stl-reader-modified`** (`1.0.0`): Modified single-header STL reader with `std::istream` support (based on `sreiter/stl_reader`).
* **`opengametools`** (`0.0.2`): Single-header C++ MagicaVoxel `.vox` reader/writer (`ogt_vox.h`) and voxel meshifier (`ogt_voxel_meshify.h`) from `jpaver/opengametools`.

## Usage in your project

Add a `vcpkg-configuration.json` next to your project's `vcpkg.json`:

```json
{
  "default-registry": {
    "kind": "builtin",
    "baseline": "b0698a9c2dd8fbf980bb880574801badedf16c86"
  },
  "registries": [
    {
      "kind": "git",
      "repository": "https://github.com/Liech/vcpkg-registry",
      "baseline": "<commit-sha-from-this-repo>",
      "packages": [
        "vulcant",
        "polyglot",
        "cadacomb",
        "smlib",
        "ufbx",
        "stl-reader-modified",
        "opengametools"
      ]
    }
  ]
}
```

### Adding CADacomb as a dependency

**Spatial / CAD only (no Vulkan/rendering dependency):**

```json
{
  "dependencies": [
    "cadacomb"
  ]
}
```

```cmake
find_package(CADacomb CONFIG REQUIRED)
target_link_libraries(your_target PRIVATE CADacomb::CADacomb)
```

**With Rendering Helper (`CADacombRender` + `vulcant`):**

```json
{
  "dependencies": [
    {
      "name": "cadacomb",
      "features": ["render"]
    }
  ]
}
```

```cmake
find_package(CADacomb CONFIG REQUIRED COMPONENTS Render)
target_link_libraries(your_target PRIVATE CADacomb::CADacomb CADacomb::CADacombRender)
```

### Using header-only ports (`stl-reader-modified`, `opengametools`)

Both `stl-reader-modified` and `opengametools` install their headers directly into `${VCPKG_INSTALLED_DIR}/${VCPKG_TARGET_TRIPLET}/include`:

```cpp
// In one .cpp file:
#define OGT_VOX_IMPLEMENTATION
#include <ogt_vox.h>
```
