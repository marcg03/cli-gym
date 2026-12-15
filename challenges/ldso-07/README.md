# Answer: Make a library path override work

```sh
readelf -d app | grep -i path      # RPATH, the old kind: searched BEFORE LD_LIBRARY_PATH
patchelf --set-rpath '$ORIGIN/old' app   # rewritten as RUNPATH: searched after it
```

- Two tags for the same idea: `DT_RPATH` (old) is searched before
  `LD_LIBRARY_PATH`, so users can't override it; `DT_RUNPATH` (new, written by
  `--enable-new-dtags`, the default in most toolchains) comes after it. A
  binary has one or the other; RPATH is ignored when RUNPATH exists.
- `patchelf --set-rpath` writes RUNPATH (`--force-rpath` for RPATH);
  `readelf -d` shows which.
- Nix's toolchain also writes the store paths of glibc and gcc's libraries
  into every binary's RUNPATH: that's how NixOS binaries find libraries with
  no `/etc/ld.so.cache`.

**Remember:** DT_RPATH beats LD_LIBRARY_PATH, DT_RUNPATH doesn't: convert with `patchelf --set-rpath`.
