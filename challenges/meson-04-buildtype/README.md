# Answer: A release build with Meson

```sh
meson setup build --buildtype=release
```

- Build types: `plain`, `debug` (default is `debug`), `debugoptimized`,
  `release`, `minsize`; or set `-Doptimization=2 -Ddebug=false`
  directly. Built-in options are also `-Dbuildtype=release`.

**Remember:** `meson setup build --buildtype=release`.
