# Answer: Run a Meson project's tests

```sh
meson test -C build
```

- Builds what the tests need, then runs each `test()` from meson.build;
  the log is in `build/meson-logs/testlog.txt`. `meson test -C build
  NAME` runs one, `--wrapper valgrind` or `--gdb` wraps them,
  `--print-errorlogs` shows failures.

**Remember:** `meson test -C BUILD`.
