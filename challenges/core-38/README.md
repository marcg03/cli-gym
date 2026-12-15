# Answer: Put debug info back into a stripped binary

```sh
eu-unstrip -o walk.full walk walk.debug
```

- `eu-unstrip` (elfutils) undoes `strip -f`/`objcopy --only-keep-debug`:
  it puts `.symtab` and the `.debug_*` sections back into a copy of the binary.
- `eu-unstrip -n --core core` lists the modules of a core with build IDs, and
  `-d dir` finds the debug files for a core by itself.
- Handy for tools that want a single file (`addr2line`, `perf`, `objdump -S`).

**Remember:** `eu-unstrip -o full stripped debugfile`.
