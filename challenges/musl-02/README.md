# Answer: Fix a binary pointed at the wrong C library

```sh
patchelf --print-interpreter sizer                 # .../ld-musl-x86_64.so.1
patchelf --set-interpreter "$(patchelf --print-interpreter "$(command -v ls)")" sizer
```

- The interpreter (`PT_INTERP`) picks the dynamic loader, and musl's loader
  is also its libc. It resolves the program's imports against musl, which
  has a partial glibc compatibility layer: trivial programs may even run.
- glibc headers redirect calls to glibc-only symbols (`__isoc23_strtol`
  since glibc 2.38 with C23, `__printf_chk` with fortify) and attach symbol
  versions (`@GLIBC_2.34`): musl has neither. The ABIs differ, so the fix for
  "run on musl" is a rebuild against musl, never a loader swap.
- `Error relocating` is musl's loader talking; glibc's says `symbol lookup
  error`.

**Remember:** A glibc-built binary needs glibc's loader and libc: restore the interpreter (`patchelf --set-interpreter`).
