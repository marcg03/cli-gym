# Answer: Rebuild everything

```sh
make -B
```

- make rebuilds a target only if a prerequisite is newer. `-B` (always-make)
  treats everything as out of date, for example after changing flags.

**Remember:** `make -B`.
