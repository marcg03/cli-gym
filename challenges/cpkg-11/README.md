# Answer: Keep the debug symbols

```nix
dontStrip = true;
```

- The fixup phase strips binaries in the output (smaller closures), which
  removes `-g`'s DWARF. `dontStrip` keeps it; `separateDebugInfo = true`
  moves it to a `debug` output instead, for gdb to find.
- Check with `readelf -S result/bin/x | grep debug` or `file`.

**Remember:** fixup strips; `dontStrip = true;`.
