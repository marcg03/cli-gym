# Answer: Decode which file a crash happened in from a core's bytes

```sh
# rip: as for decoding NT_PRSTATUS (desc + 112 + 16*8)
# NT_FILE note (type 0x46494c45, "FILE"):
#   count (8), page size (8), count x { start (8), end (8), offset in pages (8) },
#   then count NUL-terminated paths, in the same order
```

- `NT_FILE` is the core's copy of the file-backed lines of `/proc/PID/maps`.
  The kernel writes offsets in pages and page size 4096; gdb's cores write page
  size 1 (offsets in bytes): multiply, don't assume.
- The paths come after all the triples, in the same order: split them on NUL
  (`tr '\0' '\n'`).
- The crash is in libc: a caller passed `strlen` a NULL pointer.

**Remember:** NT_FILE: count, page size, (start, end, pgoff) x count, then the paths.
