# Autotools and the install layout

## pipeline (medium)
What generates what in autotools?
---
`configure.ac` → (autoconf) → `configure`; `Makefile.am` → (automake) →
`Makefile.in`; running `./configure` turns each `Makefile.in` into a
`Makefile` (and `config.h.in` into `config.h`). `autoreconf -fi` runs the
generators; release tarballs ship their output so users need only a shell
and make.

## config-log (medium, react)
`./configure` failed. Where is the real reason?
---
In `config.log`: every test program it compiled, the exact command and the
compiler's error. Search for the failing check's name. `config.status`
records the options used (`./config.status --config`).

## standard-targets
Which make targets does an automake project provide?
---
`all` (default), `install`, `uninstall`, `check` (tests), `clean`,
`distclean` (also configure's output), `dist` (release tarball),
`distcheck` (build, test and install that tarball in a clean tree).

## vpath (medium)
How do you build an autotools project out of tree?
---
Run configure from another folder: `mkdir build && cd build &&
../configure && make`. The sources stay clean, and several configurations
can share one checkout.

## fhs-layout
Where does an install put things under its prefix?
---
`bin/` programs, `sbin/` admin programs, `lib/` libraries (`.so`, `.a`,
`pkgconfig/`, `cmake/`), `include/` headers, `share/` data
(`share/man`, `share/doc`, `share/applications`), `libexec/` helper
programs, `etc/` config (`sysconfdir`, often `/etc` instead). Default
prefix `/usr/local`, distributions use `/usr`, Nix uses `$out`.

## prefix-vs-destdir (medium)
`--prefix` vs `DESTDIR`?
---
The prefix is where the program will live and is compiled into it (data
paths, rpaths). `DESTDIR` only redirects where `make install` writes,
prepended to every path, for staging a package; the program still expects
to run from the prefix.

## static-shared (medium)
Static vs shared library: what are the trade-offs?
---
Static (`.a`, an `ar` archive of objects): copied into each program at
link time; no runtime lookup, bigger binaries, updates need a relink.
Shared (`.so`): loaded at run time by ld.so, shared between programs,
updatable alone, but must be found at run time (rpath, `LD_LIBRARY_PATH`,
ld.so.cache) and needs `-fPIC`. With both installed, `-lgeo` picks the
`.so`.
