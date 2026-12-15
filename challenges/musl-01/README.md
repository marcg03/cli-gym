# Answer: Build a static program with musl

```sh
gcc -static -Lstatic-libs -o hello-glibc hello.c
x86_64-unknown-linux-musl-gcc -static -o hello-musl hello.c
ls -l hello-glibc hello-musl      # ~800 KB vs ~20 KB
```

- musl is a small C library built for static linking: a static hello is about
  20 KB, against about 800 KB with glibc, which pulls in locale, stdio and
  dynamic loading machinery (`dlopen` for NSS, iconv).
- In Nix: `pkgsStatic.<pkg>` builds a package static with musl;
  `pkgsMusl.<pkg>` builds it dynamic against musl. Called by hand, the
  `pkgsStatic` compiler still links dynamically unless you pass `-static`
  (stdenv adds it in package builds).
- Not every program works with musl: glibc extensions (`qsort_r` before
  1.2.3, `backtrace`, some `getaddrinfo` behaviour, DNS over TCP before 1.2.4)
  differ.

**Remember:** musl: `-static` with the musl toolchain (Nix: `pkgsStatic`/`pkgsMusl`); far smaller than static glibc.
