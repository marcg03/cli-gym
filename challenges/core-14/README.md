# Answer: Match a core with its build

```sh
eu-unstrip -n --core core      # build ID of each module in the core
readelf -n v1/walk             # Build ID: ...
```

- A core holds the memory, not the code: it needs the exact binary that
  crashed. With another build, gdb shows wrong lines and variables (newer gdb
  warns that the build ID does not match).
- The kernel dumps the first page of each mapped ELF file, so the core keeps
  each module's build ID. `eu-unstrip -n --core` (elfutils) lists them;
  compare with `readelf -n` of each binary. `coredumpctl info` and
  debuginfod use the same IDs.

**Remember:** `eu-unstrip -n --core core` vs `readelf -n prog`.
