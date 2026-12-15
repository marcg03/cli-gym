# Answer: Debug a crash with debug info from a server

```sh
export DEBUGINFOD_URLS=http://127.0.0.1:8002
gdb -iex 'set debuginfod enabled on' ./walk core    # then: bt
```

- gdb asks "Enable debuginfod for this session?" the first time; in batch
  mode or with no terminal the answer is no, so nothing is downloaded. `-iex`
  runs the setting before the files load; put `set debuginfod enabled on` in
  `~/.gdbinit` to keep it.
- `debuginfod-find debuginfo <build-id or file>` fetches the file into the
  cache and prints its path, for tools that don't speak debuginfod.
- systemd-coredump and `coredumpctl debug` use the same `DEBUGINFOD_URLS`.

**Remember:** `DEBUGINFOD_URLS=...` plus `set debuginfod enabled on` (gdb asks first, batch mode says no).
