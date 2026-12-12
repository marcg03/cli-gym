# Answer: Compile against a library with pkg-config

```sh
export PKG_CONFIG_PATH=$PWD/deps/lib/pkgconfig
gcc app.c $(pkg-config --cflags --libs geo) -o app
```

- A library's `.pc` file lists its flags; `--cflags` gives `-I`/`-D`,
  `--libs` gives `-L`/`-l` (`--static` adds private deps).
- pkg-config searches `PKG_CONFIG_PATH`, then its built-in dirs
  (`pkg-config --variable pc_path pkg-config`). In Nix builds, the
  pkg-config setup hook fills PKG_CONFIG_PATH from buildInputs.

**Remember:** `$(pkg-config --cflags --libs NAME)` + `PKG_CONFIG_PATH`.
