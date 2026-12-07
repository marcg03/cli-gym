# CMake

## two-steps
What are CMake's two steps?
---
Configure (`cmake -S src -B build`): run CMakeLists.txt, check the
compiler, find dependencies, write `CMakeCache.txt` and native build files
for a generator (Makefiles, Ninja). Build (`cmake --build build`): run that
build tool. Then optionally `cmake --install build`.

## cache (medium)
What is `CMakeCache.txt`?
---
The configure step's saved variables (`-D` options, found paths, the
compiler). Later configures reuse it, so changing `CC` or moving the folder
has no effect or fails; `cmake --fresh` or deleting `build/` starts over.
`cmake -L build` lists the user-facing entries, `ccmake`/`cmake-gui` edit
them.

## targets (medium)
What is "modern CMake" about targets?
---
Everything hangs on targets (`add_executable`, `add_library`) and their
properties, set with `target_*` commands, instead of global
`include_directories`/`add_definitions`/`CMAKE_C_FLAGS`. Linking a target
(`target_link_libraries`) pulls in its usage requirements.

## usage-requirements (medium)
`PUBLIC`, `PRIVATE`, `INTERFACE`?
---
`PRIVATE`: only for building this target. `INTERFACE`: only for targets
that link it (header-only libraries). `PUBLIC`: both. Applies to
`target_include_directories`, `target_compile_definitions`,
`target_compile_options` and `target_link_libraries`.

## find-package (medium)
`find_package` config mode vs module mode?
---
Config mode reads `<Name>Config.cmake` installed by the package itself,
searched under `CMAKE_PREFIX_PATH` and system prefixes (`<Name>_DIR` for
the exact folder); it defines imported targets such as `fmt::fmt`. Module
mode runs a `Find<Name>.cmake` script shipped with CMake or the project
(`FindZLIB` → `ZLIB::ZLIB`). Without either, pkg-config through
`pkg_check_modules`.

## install-dirs (medium)
What is `GNUInstallDirs`?
---
`include(GNUInstallDirs)` defines `CMAKE_INSTALL_BINDIR`, `LIBDIR`,
`INCLUDEDIR`, `DATADIR`, `MANDIR`... (relative to the prefix), so
`install(TARGETS x DESTINATION ${CMAKE_INSTALL_BINDIR})` follows the
platform (lib vs lib64) and packagers (Nix sets them per output).

## shared-libs
How do you choose static or shared libraries in CMake?
---
`add_library(x STATIC ...)`/`SHARED` fixes it; a plain `add_library(x
...)` follows `BUILD_SHARED_LIBS` (`-DBUILD_SHARED_LIBS=ON`).
`CMAKE_POSITION_INDEPENDENT_CODE=ON` adds `-fPIC` for static libraries
going into shared ones.

## presets
What are CMake presets?
---
`CMakePresets.json` (committed) and `CMakeUserPresets.json` (yours) name
sets of configure options: generator, build folder, cache variables.
`cmake --preset debug`, `cmake --build --preset debug`, `ctest --preset
debug`; `cmake --list-presets`.

## ctest
How do you run a CMake project's tests?
---
Tests declared with `enable_testing()` + `add_test(NAME t COMMAND app)`
run with `ctest --test-dir build` (`-R regex` to select,
`--output-on-failure`, `-j`).
