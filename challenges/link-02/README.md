# Answer: Tell which programs are really static

```sh
file bin/*                       # "statically linked" or "static-pie linked"
readelf -l bin/X | grep INTERP   # static: no INTERP segment
```

- A program is static when it has no `INTERP` program header: the kernel then
  runs it directly instead of loading `ld.so` first.
- `static-pie` is static and position-independent: type `DYN` like a shared
  library or a PIE, no INTERP, and a small self-relocation step at start. Going
  by the ELF type gets it wrong.
- `ldd` answers "not a dynamic executable" for a classic static binary but
  "statically linked" for a static-pie; `file` says "static-pie linked".

**Remember:** Static = no `PT_INTERP` (no loader); static-pie is static too, though its type is DYN.
