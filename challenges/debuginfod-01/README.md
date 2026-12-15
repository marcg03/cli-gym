# Answer: Serve debug info to debuggers

```sh
debuginfod -F builds -p 8002 &
```

- debuginfod (elfutils) scans folders (`-F`) or distro packages (`-R` rpm,
  `-U` deb) and answers HTTP requests by build ID: `/buildid/<id>/debuginfo`,
  `/executable`, `/source/<path>`.
- Clients (gdb, `debuginfod-find`, `perf`, `valgrind`, `systemd-coredump`)
  read the server list from `DEBUGINFOD_URLS` and cache what they fetch in
  `~/.cache/debuginfod_client`.
- It keeps its index in `~/.debuginfod.sqlite` (`-d` to move it) and rescans
  every `-t` seconds.

**Remember:** `debuginfod -F DIR -p PORT`: index ELF files in DIR and serve them by build ID.
