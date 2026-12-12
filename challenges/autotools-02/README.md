# Answer: Stage an install with DESTDIR

```sh
make install DESTDIR=$PWD/stage
```

- `DESTDIR` is put in front of every install path, while the program still
  believes it lives in the prefix. Distribution packages (deb, rpm, Arch)
  are built this way; it works with automake, CMake (`DESTDIR=...
  cmake --install`) and Meson (`meson install --destdir`).
- `--prefix` changes where it runs from; DESTDIR only where files land now.

**Remember:** `make install DESTDIR=STAGE`.
