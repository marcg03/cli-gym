# Answer: The build folder came from somewhere else

```sh
cd greet
cmake --fresh -S . -B build      # or: rm -rf build, then configure again
cmake --build build
```

- `CMakeCache.txt` stores absolute paths, so CMake refuses a cache
  "created in" another directory. `--fresh` (CMake 3.24+) ignores the
  old cache; it is also the fix after changing the compiler (`CC`) or a
  toolchain, which a cache never picks up.

**Remember:** stale cache → `cmake --fresh` or delete the build folder.
