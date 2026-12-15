# Answer: Find the optimization level a binary was built with

```sh
readelf --debug-dump=info app | grep -m1 DW_AT_producer
```

- Each compilation unit in DWARF records its producer; GCC adds the
  code-generation flags by default (`-grecord-gcc-switches`), so you can tell
  `-O0` from `-O2`, `-march`, `-fno-omit-frame-pointer`... `-gno-record-gcc-switches`
  turns it off.
- `--debug-dump=` takes `info`, `line` (`-wl`), `frames` (`-wf`, unwind
  tables), `str`, `aranges`...; `eu-readelf -w` and `llvm-dwarfdump` read the
  same data.

**Remember:** `readelf --debug-dump=info` (`-wi`): `DW_AT_producer` holds the compiler and its flags.
