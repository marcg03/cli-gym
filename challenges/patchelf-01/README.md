# Answer: Point a binary at its libraries

```sh
patchelf --set-rpath '$ORIGIN/vendor' app
patchelf --print-rpath app
```

- patchelf edits an existing ELF file: RUNPATH, interpreter, NEEDED entries.
  This is how Nix makes prebuilt binaries find their libraries.

**Remember:** `patchelf --set-rpath`.
