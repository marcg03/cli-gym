# Answer: Find which library file a program uses

```sh
ldd report
```

```
linux-vdso.so.1 (0x...)
libc.so.6 => /nix/store/...-glibc-2.42/lib/libc.so.6 (0x...)
/nix/store/...-glibc-2.42/lib/ld-linux-x86-64.so.2 (0x...)
```

- `ldd` lists each library a program needs, `=>` the file it resolves to, and
  `not found` for those it can't find.
- `ldd` may run the program's loader: don't use it on programs you don't trust.
  `readelf -d report | grep NEEDED` lists the names without running anything.

**Remember:** `ldd prog` shows where each library comes from.
