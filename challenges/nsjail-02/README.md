# Answer: Make nsjail's root writable

```sh
nsjail -Mo -Q -c / -E PATH --rw -- "$@"
```

- `-c` binds the root read-only by default; `--rw` makes it writable, so
  changes land on the real files.

**Remember:** `--rw`.
