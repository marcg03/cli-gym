# Answer: Build and use a static library

```sh
gcc -c geo.c
ar rcs libgeo.a geo.o
gcc -o app main.c -L. -lgeo
```

- A static library is an archive of `.o` files; `ar t` lists them. `-lgeo`
  looks for `libgeo.so` then `libgeo.a` in the `-L` folders. The code is copied
  into `app`, which then runs on its own.

**Remember:** `ar rcs libX.a *.o`; `-L dir -lX`.
