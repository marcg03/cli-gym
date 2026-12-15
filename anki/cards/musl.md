# musl

## musl
What is musl?
---
A small, standards-focused C library for Linux, an alternative to glibc.
Designed for static linking (a static hello is about 20 KB against 800 KB
with glibc), used by Alpine Linux and for portable static binaries. Its
dynamic loader and libc are the same file (`ld-musl-x86_64.so.1`).

## busybox-not-libc (medium, react)
Is busybox a C library you can link against?
---
No. Busybox is one program bundling small versions of many Unix tools (`ls`,
`sh`, `grep`...), often built statically against musl. The C library you'd
switch a program to is musl.

## glibc-musl-abi (medium, react)
Can you make a glibc-built program run on musl by changing its loader?
---
No: the ABIs differ. glibc headers redirect calls to glibc-only symbols
(`__isoc23_strtol`, `__printf_chk`), programs need versioned symbols
(`printf@GLIBC_2.2.5`), and structures can differ. musl's loader then fails
with `Error relocating ...: symbol not found` (trivial programs may happen to
run). Rebuild against musl instead.

## nix-musl (medium)
How do you build with musl in Nix?
---
`pkgsMusl.<pkg>`: the package built dynamically against musl.
`pkgsStatic.<pkg>`: built statically with musl (`nix build nixpkgs#pkgsStatic.hello`).
Their compilers are `pkgsMusl.stdenv.cc` and `pkgsStatic.stdenv.cc`
(`x86_64-unknown-linux-musl-gcc`); called by hand, the latter still needs
`-static` to link statically.

## musl-differences (hard)
What commonly breaks when moving a program from glibc to musl?
---
glibc extensions (`backtrace`, `mallinfo`, `error()`), locale and iconv
coverage, DNS details (no NSS; TCP fallback only since 1.2.4), smaller default
thread stacks (128 KiB), a slower `malloc` for allocation-heavy programs, and
different `strerror` texts. Build failures show most of them early.
