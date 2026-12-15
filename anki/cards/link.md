# Static and dynamic linking

## static-vs-dynamic
Static versus dynamic linking?
---
Static: the linker copies the library code the program uses (from `.a`
archives) into it; the result needs no loader or `.so` files and runs on any
Linux of the same architecture. Dynamic: the program records library names
(`DT_NEEDED`) and `ld.so` loads the shared `.so` files at run time: smaller,
shared in memory, updated with the library.

## no-dynamic-to-static (medium, react)
Can you convert an already linked dynamic program into a static one?
---
Not really. The linker's inputs (object files, `.a` archives) are gone, and
the program's calls into libraries are left as relocations for `ld.so`.
Relink from source or objects with `-static`, or bundle the program with its
exact libraries and loader (Nix closures, AppImage, `nix bundle`).

## archive-order (medium, react)
Why does `gcc -static -lm prog.o` fail with `undefined reference to 'sqrt'`?
---
ld reads its inputs once, left to right, and takes members from an archive
only for symbols still undefined at that point. `-lm` comes before anything
needs it, so nothing is taken. Put libraries after the objects that use them:
`gcc -static prog.o -lm`.

## static-glibc-nss (hard, react)
"Using 'getpwnam' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking"?
---
glibc's user, group and host lookups go through NSS, which `dlopen`s
`libnss_*.so` modules at run time, even in a static program. So a static glibc
program that resolves names still depends on the target's glibc. musl has no
NSS (it reads `/etc/passwd` and DNS directly), one reason static builds favour
musl.

## static-libs (medium)
Where does `libc.a` come from?
---
A separate package: `glibc.static` in Nix (`pkgsStatic` builds everything
static with musl), `glibc-static` on Fedora, part of `libc6-dev` on Debian.
`gcc -static` fails with `cannot find -lc` without it.

## bundle (medium)
How do Nix and AppImage ship dynamic programs that run anywhere?
---
They carry the exact libraries along. Nix: every binary's RUNPATH points at
store paths of its dependencies, and the closure (`nix-store -qR`) is copied
together; `nix bundle` wraps a closure into one runnable file. AppImage: a
squashfs with the program and its libraries, started with an adjusted
library path.
