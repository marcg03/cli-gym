# Answer: Debug a core of a stripped program

```sh
gdb ./walk core        # then: symbol-file walk.debug, bt
gdb -e walk -s walk.debug -c core
```

- Shipped binaries are stripped: no symbol names, no line info, so `bt` shows
  `?? ()`. Distros keep the debug info in separate files, made with
  `objcopy --only-keep-debug`, and matched by build ID.
- Load it with `symbol-file` (or `-s`). gdb finds it alone when it sits under
  `/usr/lib/debug/.build-id/`, when the binary has a `.gnu_debuglink`, or
  through debuginfod (`DEBUGINFOD_URLS`).

**Remember:** `symbol-file prog.debug`; `gdb -e prog -s prog.debug -c core`.
