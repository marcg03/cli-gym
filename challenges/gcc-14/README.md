# Answer: Build and use a shared library

```sh
gcc -shared -fPIC -o libgeo.so geo.c
gcc -o app main.c -L. -lgeo
LD_LIBRARY_PATH=. ./app > out.txt
```

- `-shared -fPIC` makes a library loaded at run time; `-L` only helps the
  linker. At run time the loader searches RUNPATH, `LD_LIBRARY_PATH`, then the
  system folders, so a plain `./app` fails with "cannot open shared object".

**Remember:** `-shared -fPIC`; run with `LD_LIBRARY_PATH`.
