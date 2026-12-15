# Answer: Give a library its version name

```sh
patchelf --set-soname libgeo.so.1 lib/libgeo.so
ln -s libgeo.so lib/libgeo.so.1
gcc -o app main.c -Llib -lgeo -Wl,-rpath,'$ORIGIN/lib'
```

- When linking with `-lgeo`, ld writes the library's `DT_SONAME` into the
  program's `DT_NEEDED`; without one it writes the file name it found.
- Usual layout: `libgeo.so.1.2.3` (the file), `libgeo.so.1` (symlink named
  like the SONAME, what programs load), `libgeo.so` (symlink for `-lgeo`, in
  the `-dev` package). `ldconfig` creates the SONAME links.
- Building it right: `gcc -shared -Wl,-soname,libgeo.so.1 ...`.

**Remember:** `patchelf --set-soname NAME lib.so`: the linker records the SONAME, not the file name.
