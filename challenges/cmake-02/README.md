# Answer: Set a CMake option

```sh
cmake -S . -B build -DGREET_LOUD=ON
cmake --build build
```

- `-DNAME=VALUE` sets a cache variable at configure time; it stays in
  `build/CMakeCache.txt` until changed. `cmake -L build` (or `ccmake`)
  lists them.

**Remember:** `cmake -DOPTION=ON`.
