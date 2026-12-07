# Answer: Ask pkg-config for a version

```sh
PKG_CONFIG_PATH=$PWD/deps/lib/pkgconfig pkg-config --modversion geo > out.txt
```

- Build scripts check versions with `pkg-config --atleast-version=2.0 geo`
  or `'geo >= 2.0'`; `--list-all` shows every package it can find,
  `--exists` only sets the exit code.

**Remember:** `pkg-config --modversion NAME`.
