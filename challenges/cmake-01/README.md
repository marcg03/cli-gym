# Answer: Configure and build with CMake

```sh
cmake -S . -B build
cmake --build build
```

- CMake has two steps: configure (`-S` source, `-B` build folder, which it
  creates; it writes Makefiles or Ninja files and `CMakeCache.txt`), then
  build (`--build` runs make or ninja for you).
- Build folders keep the source clean: `rm -rf build` starts over.

**Remember:** `cmake -S . -B build && cmake --build build`.
