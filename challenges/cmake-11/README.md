# Answer: Could not find a package configuration file

```sh
cmake -S . -B build -DCMAKE_PREFIX_PATH=$PWD/deps
cmake --build build
```

- `find_package(Geo CONFIG)` looks for `GeoConfig.cmake` (or
  `geo-config.cmake`) under each prefix in `CMAKE_PREFIX_PATH`
  (`lib/cmake/Geo/`, ...), then the system ones. `-DGeo_DIR=` points at
  the exact folder. Nix's cmake setup hook fills CMAKE_PREFIX_PATH from
  buildInputs.

**Remember:** `-DCMAKE_PREFIX_PATH=PREFIX`.
