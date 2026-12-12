# Answer: Choose the compiler flags at configure time

```sh
./configure CFLAGS="-O0 -g"
make
```

- configure takes variables as arguments: `CC`, `CFLAGS`, `CPPFLAGS`
  (`-I`, `-D`), `LDFLAGS` (`-L`), `LIBS`, `PKG_CONFIG_PATH`; they are
  recorded, so a reconfigure keeps them. `make CFLAGS=...` overrides for
  one build only.

**Remember:** `./configure CFLAGS=... LDFLAGS=...`.
