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

## declaration-vs-definition
Declaration versus definition of a C global?
---
A declaration says the name exists and what type it has: `extern int score;`.
It takes no memory and may appear in many files, normally through a header. A
definition creates it: `int score = 0;`, in exactly one `.c` file. None:
`undefined reference`. Two: `multiple definition`.

## names-not-types (medium)
What does the linker check when it joins a use of a symbol to its definition?
---
That the name exists (and, for a strong one, only once). Not the type, and not
whether it is a function or a variable: C object files carry no types for it to
compare. So `extern float level` joins `int level` without a warning, and in a
shared library an `extern` variable can join a libc function. Only the compiler checks types, within
one `.c` file: share declarations through a header that the defining file
includes too. `-flto` compares across files (`-Wlto-type-mismatch`).

## static-global (medium)
What does `static` do to a global variable or function?
---
It keeps the name inside its `.c` file (internal linkage): other files can't
refer to it, two files can each have their own, and it can't collide with a
library's symbol. It doesn't change how long the variable lives: globals exist
for the whole run either way.

## libc-names (medium)
Why not name a C global `time`, `read`, `write` or `index`?
---
libc already owns those names. In a shared library, `extern float time;` with no
definition links to libc's function instead of failing (a default PIE program
fails with a confusing relocation error), and your own non-`static` `write()` replaces
libc's for the libraries your program loads. Including the function's header
(`<time.h>`, `<unistd.h>`) turns the clash into a compile error. Otherwise use a
specific name (`game_time`) or `static`.
