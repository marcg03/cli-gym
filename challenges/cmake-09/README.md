# Answer: Use a pkg-config library from CMake

```cmake
find_package(PkgConfig REQUIRED)
pkg_check_modules(GEO REQUIRED IMPORTED_TARGET geo)
target_link_libraries(app PRIVATE PkgConfig::GEO)
```
```sh
PKG_CONFIG_PATH=$PWD/deps/lib/pkgconfig cmake -S . -B build
cmake --build build
```

- `IMPORTED_TARGET` wraps the flags in a target, so linking it brings
  include dirs and defines too. Libraries that ship a CMake config
  (`find_package(ZLIB)`, `fmt::fmt`) don't need pkg-config.

**Remember:** `pkg_check_modules(X REQUIRED IMPORTED_TARGET name)` + `PkgConfig::X`.
