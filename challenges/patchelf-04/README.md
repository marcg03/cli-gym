# Answer: Make a binary load an extra library

```sh
patchelf --add-needed libaudit.so report
patchelf --set-rpath '$ORIGIN/lib' report     # so the loader finds it
```

- A `DT_NEEDED` entry is loaded like any other dependency, so its
  constructors (`__attribute__((constructor))`) run before `main`: a permanent,
  per-binary `LD_PRELOAD`.
- The loader searches the name like any dependency, so the binary needs a
  RUNPATH that holds it (`$ORIGIN` = the binary's folder).
- `--add-needed` puts the new entry first, so its symbols also win lookups
  against later libraries.

**Remember:** `patchelf --add-needed lib.so file` (plus a RUNPATH if it lives elsewhere).
