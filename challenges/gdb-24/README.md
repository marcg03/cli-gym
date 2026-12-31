# Answer: Load a project's gdb script automatically

```sh
mkdir -p ~/.config/gdb
echo "add-auto-load-safe-path $PWD/app-gdb.py" >> ~/.config/gdb/gdbinit
```

- When gdb opens `app` it looks for `app-gdb.py` next to it and runs it, but
  only from a trusted path: a script can do anything you can, and you may be
  debugging a program you just downloaded. The warning says "auto-loading has
  been declined by your `auto-load safe-path`".
- A file or a folder (with all below it) can be trusted. `set auto-load
  safe-path /` trusts everything: avoid it.
- `~/.gdbinit` works too. `info auto-load` shows what was loaded.
- All of this is gdb, in userspace; the kernel is not involved.

**Remember:** `PROG-gdb.py` is loaded with PROG only if `add-auto-load-safe-path` covers it.
