# Answer: Override a Makefile variable

```sh
make install PREFIX=/root/opt
```

- `NAME=value` after make overrides the Makefile's setting: `PREFIX`, `CC`,
  `CFLAGS`. A plain environment variable does not override it unless you use `-e`.

**Remember:** `make VAR=value`.
