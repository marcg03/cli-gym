# Answer: Turn on an optional feature

```sh
./configure --help | grep loud
./configure --enable-loud
make
```

- `--enable-FEATURE`/`--disable-FEATURE` for features,
  `--with-PACKAGE[=DIR]`/`--without-PACKAGE` for optional dependencies.
  `./config.status --config` shows how it was configured.

**Remember:** `./configure --enable-X`.
