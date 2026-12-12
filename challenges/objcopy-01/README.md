# Answer: Ship a binary without its debug info

```sh
objcopy --only-keep-debug app app.debug
strip --strip-debug app
objcopy --add-gnu-debuglink=app.debug app
```

- Distributions ship small binaries and separate `-dbg`/debuginfo files. The
  debuglink (or build ID) tells gdb where to look. Nix does this with
  `separateDebugInfo = true`.

**Remember:** `objcopy --only-keep-debug`, `strip`, `--add-gnu-debuglink`.
