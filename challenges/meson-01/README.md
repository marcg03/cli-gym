# Answer: Configure and build with Meson

```sh
meson setup build
meson compile -C build
```

- Like CMake: configure into a build folder (`meson setup`), then build
  (`meson compile`, or `ninja -C build`); Meson always uses Ninja.
- `meson test -C build` runs tests, `meson install -C build` installs.

**Remember:** `meson setup build && meson compile -C build`.
