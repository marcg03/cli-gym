# Answer: Find a crash's debug file by build ID by hand

```sh
eu-unstrip -n --core core       # walk's build ID, read from the core itself
ls debug/.build-id/ab/cdef....debug
```

- The core doesn't need the binary to name its build ID: the first page of
  every mapped ELF file is dumped, and its notes are in that page
  (`eu-unstrip -n --core` reads them; `ID@ADDR` is where it found the note).
- The two first hex digits are the folder and the other 38 the file name,
  plus `.debug`: what gdb, `eu-*` (`--debuginfo-path`), perf and debuginfod
  clients all look up.

**Remember:** `eu-unstrip -n --core`: build IDs straight from the core; tree = `.build-id/<2 hex>/<rest>.debug`.
