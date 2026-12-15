# Answer: Remove a leaked library search path

```sh
patchelf --remove-rpath agent
```

- A RUNPATH or RPATH to a folder an attacker can write is a code execution
  hole: they drop a library with the expected name there. Common with
  absolute build paths, or an empty entry (`::`), which means the current
  directory.
- `patchelf --print-rpath` shows it, `--set-rpath` replaces it,
  `--shrink-rpath` keeps only the entries that hold a needed library.
- Nix runs `patchelf --shrink-rpath` in the fixup phase for the same reason.

**Remember:** `patchelf --remove-rpath file`; check with `readelf -d`.
