# nativeapi for C#

C# bindings for [nativeapi](https://github.com/libnativeapi/nativeapi-core) — unified access to native system APIs: windows, tray icons, menus, displays, keyboard, dialogs, storage and more.

| Linux | macOS | Windows |
|:-----:|:-----:|:-------:|
| ✅ | ✅ | ✅ |

🚧 **Work in Progress**: not yet published to NuGet.

## Installation

Clone the repository with its `core` submodule, build the native library (CMake 3.24+; on Linux also `libgtk-4-dev libx11-dev libxi-dev`, or `libgtk-3-dev` with `-DNATIVEAPI_LINUX_BACKEND=GTK3`), and reference `src/NativeAPI/NativeAPI.csproj` from your project:

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
cd nativeapi/bindings/csharp
cmake -S src/CNativeAPI/native -B build/native -DCMAKE_BUILD_TYPE=Release
cmake --build build/native
dotnet build NativeAPI.slnx
```

At runtime, set `NATIVEAPI_LIBRARY_PATH` to the built library if it is not on the standard probing paths.

### Filtering modules

Pass `NATIVEAPI_INCLUDE_MODULES` or `NATIVEAPI_EXCLUDE_MODULES` (as CMake `-D` cache variables or environment variables) when building the native library:

```bash
cmake -S src/CNativeAPI/native -B build/native -DCMAKE_BUILD_TYPE=Release \
  -DNATIVEAPI_EXCLUDE_MODULES="accessibility_manager,keyboard_monitor"
cmake --build build/native
```

`NATIVEAPI_INCLUDE_MODULES` automatically resolves transitive local `#include` dependencies in `core/src/`. Because P/Invoke resolves entry points lazily at runtime, avoid calling C# APIs belonging to excluded modules.

## Quick Start

```csharp
using System;
using NativeAPI;

foreach (var display in DisplayManager.Shared.GetAll())
{
    using (display)
    {
        Console.WriteLine($"{display.Name}: {display.Size.Width}x{display.Size.Height}");
    }
}
```

## Examples

The examples are the `csharp_*` directories in the repository's [`examples/`](../../examples); from this directory:

```bash
export NATIVEAPI_LIBRARY_PATH=$PWD/build/native/libnativeapi.dylib
dotnet run --project ../../examples/csharp_display_example
dotnet run --project ../../examples/csharp_preferences_example
```

## Contributing

Development happens in [nativeapi](https://github.com/libnativeapi/nativeapi), which holds every binding and the code generator and checks out the core library as a submodule:

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
```

Files marked `AUTO-GENERATED. DO NOT EDIT.` are generated from the C++ headers in [nativeapi-core](https://github.com/libnativeapi/nativeapi-core). To change the C++ API or platform implementations, open a pull request **only** in [nativeapi-core](https://github.com/libnativeapi/nativeapi-core) — maintainers will regenerate and sync the main repository after merge. Do **not** open pull requests in `libnativeapi/nativeapi` that only bump the `core` submodule pointer or update generated binding/reference files; only open a PR in the main repo if you modified hand-written (non-generated) code under `bindings/`, `tools/codegen/`, `specs/`, `examples/`, or `website/`.

Report all bugs and feature requests in [nativeapi issues](https://github.com/libnativeapi/nativeapi/issues). Include the affected package or binding, its version, your operating system, and a minimal reproduction.

## License

MIT
