# Answer: List a program's libraries without ldd

```sh
"$(patchelf --print-interpreter app)" --list ./app
```

- `ldd` is only a shell script around this: it runs the program's loader
  with `--list` (or `LD_TRACE_LOADED_OBJECTS=1`). The loader is the program
  named in the binary's `PT_INTERP` (`readelf -l`, `patchelf
  --print-interpreter`).
- Never run `ldd` on an untrusted binary: with a crafted interpreter, the
  "listing" is code it chose.
- `linux-vdso.so.1` has no path: the kernel maps it into every process.

**Remember:** Run the loader itself: `/path/to/ld-linux-x86-64.so.2 --list ./prog`.
