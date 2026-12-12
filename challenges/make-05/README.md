# Answer: Build in parallel

```sh
make -j4
```

- `-j N` runs up to N recipes at once; `make -j"$(nproc)"` uses one per CPU.
  Missing dependencies in a Makefile often show up only with `-j`.

**Remember:** `make -jN`, or `-j"$(nproc)"` for all CPUs.
