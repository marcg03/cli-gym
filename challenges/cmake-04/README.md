# Answer: Install a CMake project somewhere

```sh
cmake --install build --prefix $PWD/opt
```

- The prefix is normally fixed at configure time with
  `-DCMAKE_INSTALL_PREFIX=$PWD/opt` (default /usr/local); `--prefix`
  overrides it for one install. `DESTDIR=/stage cmake --install build`
  stages it under another root, for packaging.
- The old way: `make install` in the build folder.

**Remember:** `cmake --install build --prefix DIR`.
