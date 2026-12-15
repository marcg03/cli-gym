# Answer: Count what gets mapped into memory

```sh
readelf -lW app | grep -c LOAD
```

- Program headers (`readelf -l`) are the runtime view: `LOAD` (mapped, with
  their permissions R, RW, R E), `INTERP` (the loader), `DYNAMIC`, `NOTE`,
  `GNU_STACK` (executable stack or not), `GNU_RELRO` (made read-only after
  relocation), `TLS`. Sections (`readelf -S`) are the linker's view.
- Modern ld splits code and read-only data into separate LOAD segments
  (`-z separate-code`), hence 4 rather than 2.

**Remember:** `readelf -l`: program headers; `LOAD` segments are the ones mapped.
