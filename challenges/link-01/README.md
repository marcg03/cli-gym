# Answer: Relink a program as a static binary

```sh
gcc -static -Lstatic-libs -o calc main.o util.o
file calc       # statically linked
```

- Static linking copies the needed object files out of `libc.a` (and other
  `.a` archives) into the program: no `PT_INTERP`, no `DT_NEEDED`, the kernel
  jumps straight to its entry point.
- You need the objects (or source): an already linked dynamic program can't
  be turned into a static one, its relocations to library symbols are
  resolved by `ld.so` at run time. Bundling it with its libraries (like Nix
  closures or AppImage) is the alternative.
- On Nix, `libc.a` is a separate output (`glibc.static`); distros ship it as
  `glibc-static` or `libc6-dev`.

**Remember:** `gcc -static -L DIR -o prog *.o`: static needs `.a` archives of every library.
