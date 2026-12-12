# Answer: Run a program missing a library

```sh
./report        # error while loading shared libraries: libgreet.so.1: cannot open ...
ldd report      # libgreet.so.1 => not found
find / -name 'libgreet.so*' 2>/dev/null
LD_LIBRARY_PATH=/root/lib ./report > out.txt
```

- The loader looks for libraries in the program's rpath, then `LD_LIBRARY_PATH`,
  then the cache `ldconfig` builds from `/etc/ld.so.conf`, then `/lib` and `/usr/lib`.
  NixOS skips the last two: each program's rpath points into the store.
- `LD_LIBRARY_PATH` is for one run. For good: add the folder to
  `/etc/ld.so.conf.d/` and run `ldconfig`, or set the rpath (`patchelf --set-rpath`).

**Remember:** "cannot open shared object file": `ldd` shows what's missing,
`LD_LIBRARY_PATH` points at it.
