# Answer: Find which copy of a library a program loads

```sh
LD_DEBUG=libs ./app 2>&1 | grep -e 'trying file' -e 'calling init'
ldd ./app       # same answer: ldd asks the loader to trace instead of run
```

- `LD_DEBUG` makes glibc's loader (`ld.so`, userspace) explain itself on
  stderr: `libs` (search), `bindings` (which library each symbol came from),
  `symbols`, `reloc`, `files`, `all`; `LD_DEBUG=help ./prog` lists them, and
  `LD_DEBUG_OUTPUT=file` writes to file.PID.
- Search order for a needed library: `DT_RPATH` (only if no RUNPATH),
  `LD_LIBRARY_PATH`, `DT_RUNPATH`, `/etc/ld.so.cache`, then the default
  folders. Here RUNPATH lists `vendor/c` first, but the copy there has the
  wrong file name.
- The `glibc-hwcaps/x86-64-v3` subfolders it tries first hold optimized
  builds for newer CPUs.

**Remember:** `LD_DEBUG=libs ./prog`: every path the loader tries, and what it loads.
