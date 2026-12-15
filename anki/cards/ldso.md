# The dynamic loader (ld.so)

## ldso
What does the dynamic loader do?
---
`ld.so` (glibc's `ld-linux-x86-64.so.2`), started by the kernel before the
program: loads every `DT_NEEDED` library (recursively), maps them, applies
relocations, binds symbols, runs constructors (`.init_array`), then jumps to
the program's entry point. Userspace code, not part of the kernel.

## search-order (medium)
In which order does glibc's loader search for a needed library?
---
1. `DT_RPATH` of the object (only if it has no `DT_RUNPATH`), 2.
`LD_LIBRARY_PATH`, 3. `DT_RUNPATH` of the object, 4. `/etc/ld.so.cache`, 5.
the default folders (`/lib`, `/usr/lib`). A name with a slash is used as a
path directly. `LD_DEBUG=libs` shows the search.

## rpath-runpath (medium, react)
`DT_RPATH` versus `DT_RUNPATH`?
---
RPATH (old) is searched before `LD_LIBRARY_PATH`, so users can't override it,
and applies to the whole dependency tree. RUNPATH (new,
`--enable-new-dtags`) is searched after it and only for the object's own
direct dependencies. `patchelf --set-rpath` writes RUNPATH.

## origin
What does `$ORIGIN` mean in a RUNPATH?
---
The folder of the object that holds the entry (program or library), resolved
by the loader at run time: `-Wl,-rpath,'$ORIGIN/../lib'` makes a relocatable
bundle. Quote it in the shell; ignored in secure-execution mode unless the
path is trusted.

## ld-so-cache (medium)
What are `/etc/ld.so.cache` and `ldconfig`?
---
`ldconfig` scans the folders in `/etc/ld.so.conf` (plus the defaults), creates
SONAME symlinks and writes a cache from library name to path, which the
loader consults before the default folders. After installing a library into
those folders, run `ldconfig`. NixOS has no global cache: binaries carry
RUNPATHs to store paths.

## ld-debug
What does `LD_DEBUG` do?
---
Makes glibc's loader trace itself on stderr: `libs` (search and load), `bindings`
(which library each symbol came from), `symbols` (lookups), `reloc`, `files`,
`versions`, `statistics`, `all`. `LD_DEBUG=help ./prog` lists them,
`LD_DEBUG_OUTPUT=file` writes `file.PID` instead.

## ld-bind-now (medium)
What does `LD_BIND_NOW=1` change?
---
The loader resolves every function symbol at start instead of at its first
call (lazy binding). Missing symbols fail immediately with `symbol lookup
error`, and startup is a bit slower. Linking with `-z now` (`BIND_NOW` flag,
part of full RELRO) does the same permanently.

## ld-preload
What is `LD_PRELOAD`?
---
A list of shared objects the loader loads before the program's own
dependencies, so their symbols take precedence: you can replace `malloc`,
`fopen`, `time`... without touching the program. Also `/etc/ld.so.preload`
(system-wide) and `ld.so --preload`. Ignored in secure-execution mode except
for trusted paths.

## rtld-next (medium)
How does an `LD_PRELOAD` wrapper call the function it replaces?
---
`dlsym(RTLD_NEXT, "name")` returns the next definition of that symbol after
the current object in lookup order, normally libc's. Needs `_GNU_SOURCE` and
`<dlfcn.h>`. Store the pointer once; take care when wrapping functions dlsym
itself uses (`malloc`, `calloc`).

## interpose-limits (medium, react)
When does an `LD_PRELOAD` replacement have no effect?
---
When the call doesn't go through the loader by that name: static programs (no
loader), calls the program makes to its own functions, calls inside a library
to itself, inlined or `-fno-plt`-bound code, a different function than the one
you hooked (`clock_gettime` instead of `time`), raw `syscall()`, and setuid
programs (secure mode). Check imports with `nm -D` or `ltrace`.

## symbol-lookup (medium)
Two loaded libraries define the same function: which one is used?
---
The first in the global lookup scope: the program itself, then `LD_PRELOAD`
objects, then the `DT_NEEDED` libraries breadth-first in their listed order.
No error, no warning: the other definition is silently ignored (unless the
library binds to itself with `-Bsymbolic` or hidden visibility).

## ld-so-direct (medium)
Why run `/lib64/ld-linux-x86-64.so.2 ./prog`?
---
To run a program through a chosen loader: one without the execute bit (the
loader just mmaps it), one whose `PT_INTERP` is wrong, or with options instead
of environment variables (inherited by children): `--library-path`,
`--preload`, `--inhibit-cache`, `--argv0`, `--list` (what `ldd` uses).

## ldd-danger (hard, react)
Why shouldn't you run `ldd` on an untrusted binary?
---
`ldd` works by asking the binary's own loader to list its libraries, and the
binary chooses its loader (`PT_INTERP`): a crafted one runs any code it wants
when "listed". Use `readelf -d` / `objdump -p` (they only read the file), or
`ld.so --list` with the system's loader.

## symbol-lookup-error (medium, react)
`symbol lookup error: undefined symbol: foo` minutes after start?
---
A library the program loaded no longer has `foo` (replaced by an incompatible
version), and lazy binding only noticed at the first call. `LD_BIND_NOW=1`
reproduces it at start; `nm -D lib.so` shows what the library exports.

## nixos-foreign-binary (medium, react)
How do you run a prebuilt binary from another distro on NixOS?
---
It expects `/lib64/ld-linux-x86-64.so.2` and libraries in `/usr/lib`, which
NixOS doesn't have. Options: `patchelf --set-interpreter` plus `--set-rpath`
to store paths (`autoPatchelfHook` does this in a derivation), `programs.nix-ld`
(a shim loader at the standard path), `steam-run`/`buildFHSEnv` (an FHS
sandbox), or packaging it properly.
