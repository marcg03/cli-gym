# Answer: Name a stripped C++ crash from a symbol list

```sh
gdb ./depot core                          # info proc mappings; p/x $pc - BASE
nm -nC build/depot | awk '$1 <= "OFFSET"' | tail -1
```

- The symbol table (`.symtab`) holds every function's start address; the crash
  is in the last function that starts at or below the offset (`nm -n` sorts by
  address; `nm -S` adds sizes to be sure it ends after the offset).
- C++ symbols are mangled: `_ZN9inventory5Shelf4takeEii`. `nm -C` or `c++filt`
  demangle them to `inventory::Shelf::take(int, int)`.
- With gdb: `symbol-file build/depot` (or `gdb -e depot -s build/depot -c core`)
  does the same lookup for you. Same build only: check that `readelf -n` shows
  the same build ID for both.

**Remember:** offset, then `nm -n` (sorted by address), last symbol at or below it; `-C` demangles.
