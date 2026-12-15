# Answer: Fix a library that can't find its own dependency

```sh
readelf -d app a/liba.so | grep -e NEEDED -e RUNPATH
patchelf --set-rpath '$ORIGIN/../b' a/liba.so
```

- `DT_RUNPATH` of an object is used only to find that object's own
  `DT_NEEDED` entries. `app` doesn't need `libb.so`, `liba.so` does, and
  `liba.so` has no RUNPATH.
- The old `DT_RPATH` of the program applied to the whole tree, one more
  difference between the two.
- `$ORIGIN` expands to the folder of the object that holds the entry: for
  `liba.so` that is `a/`.

**Remember:** RUNPATH applies only to the object's own direct dependencies: give `liba.so` its own.
