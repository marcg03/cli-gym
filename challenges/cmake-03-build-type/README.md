# Answer: A debug build with CMake

```sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug
cmake --build build
```

- Build types: `Debug` (-g), `Release` (-O3 -DNDEBUG), `RelWithDebInfo`
  (-O2 -g), `MinSizeRel`. With none set, many projects get no flags at all.
- Multi-config generators (Ninja Multi-Config, Visual Studio) choose at
  build time instead: `cmake --build build --config Debug`.

**Remember:** `-DCMAKE_BUILD_TYPE=Debug`.
