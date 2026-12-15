# Answer: Find which library a symbol was bound to

```sh
LD_DEBUG=bindings ./app 2>&1 | grep "symbol \`greet'"
```

- The loader resolves a symbol by searching the global scope in load order:
  the program, `LD_PRELOAD` libraries, then `DT_NEEDED` libraries breadth-first
  in the order they are listed (`readelf -d` / `patchelf --print-needed`). The
  first definition wins; duplicates elsewhere are silently ignored.
- So link order decides: `-lmoon -lsun` lists libmoon first.
- `-Wl,-Bsymbolic` or symbol visibility keep a library's internal calls on
  its own definitions; `dlopen(RTLD_LOCAL)` keeps a library out of the global
  scope.

**Remember:** `LD_DEBUG=bindings`: `binding file X to Y: normal symbol 'name'`.
