# Answer: Build with Ninja

```sh
cmake -S . -B build -G Ninja
cmake --build build
```

- `-G` picks the generator; Ninja is faster for incremental builds and
  parallel by default. In the build folder, `ninja` (or `ninja -C build`)
  builds directly.

**Remember:** `cmake -G Ninja`.
