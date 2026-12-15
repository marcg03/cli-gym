# Answer: Find a missing symbol before it bites

```sh
LD_BIND_NOW=1 ./nightly      # resolve every function at start: fails at once
```

- Lazy binding: calls to library functions go through the PLT, and the
  loader resolves each one the first time it is called. A missing function
  shows up only when its code path runs.
- `LD_BIND_NOW=1` (or linking with `-z now`, `DT_FLAGS BIND_NOW`, which
  hardened builds and Nix's `bindnow` flag use) resolves everything at start:
  the error appears immediately. Missing variables fail at start either way.
- `nm -D` on the new library, compared with `nm -D --undefined-only` of the
  program, finds it statically.

**Remember:** `LD_BIND_NOW=1`: resolve all symbols at startup instead of at first call (lazy binding).
