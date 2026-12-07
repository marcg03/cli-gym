# Answer: Dependency not found by pkg-config

```sh
PKG_CONFIG_PATH=$PWD/deps/lib/pkgconfig meson setup build
meson compile -C build
```

- Meson's `dependency()`, CMake's `pkg_check_modules` and autoconf's
  `PKG_CHECK_MODULES` all ask pkg-config, which only searches
  `PKG_CONFIG_PATH` and its built-in dirs. Check by hand with
  `pkg-config --modversion geo`. Meson also takes
  `-Dpkg_config_path=...` and remembers it.

**Remember:** "not found, tried pkgconfig" → `PKG_CONFIG_PATH`.
