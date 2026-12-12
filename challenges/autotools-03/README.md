# Answer: No configure script in the checkout

```sh
autoreconf -fi
```

- Release tarballs ship a generated `configure`; repositories usually
  don't. `autoreconf` runs aclocal, autoconf, automake (and libtoolize):
  `-i` installs missing helper files, `-f` regenerates everything.
- Some projects wrap it in `./autogen.sh` or `./bootstrap`.

**Remember:** no configure? `autoreconf -fi`.
