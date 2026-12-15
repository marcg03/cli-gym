# Answer: Read the name a library is known by

```sh
readelf -d lib/libzip.so.3.1 | grep SONAME
```

- `readelf -d` lists the dynamic section: `NEEDED`, `SONAME`, `RUNPATH`/
  `RPATH`, `FLAGS`/`FLAGS_1` (BIND_NOW, PIE), `INIT_ARRAY`, `VERNEED`...
- The linker writes the library's SONAME into the program's `NEEDED`, not the
  file name, so `libzip.so.3.1` (the file) is loaded as `libzip.so.3` (a
  symlink): minor updates replace the file without relinking programs.

**Remember:** `readelf -d`: the dynamic section; `SONAME` is what linked programs record.
