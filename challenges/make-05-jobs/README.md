# Answer: Build in parallel

```sh
make -j4           # or: make -j"$(nproc)"
```

- `-j N` runs up to N recipes at once. Missing dependencies in a Makefile often
  show up only with `-j`.

**Remember:** `make -j$(nproc)`.
