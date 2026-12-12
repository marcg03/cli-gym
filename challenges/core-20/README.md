# Answer: List the crashes systemd caught

```sh
coredumpctl list               # TIME PID UID GID SIG COREFILE EXE SIZE
coredumpctl info indexer       # Signal: 6 (ABRT)
```

- On systemd systems the kernel pipes every core to `systemd-coredump`
  (`kernel.core_pattern` starts with `|`). It logs the crash in the journal
  and keeps the core, compressed, in `/var/lib/systemd/coredump/`.
- `coredumpctl list` shows one line per crash; a program name, PID or path
  selects some (`coredumpctl list indexer`), and `--since`, `-r` (newest
  first), `-1` (only the latest) narrow it down. The COREFILE column says if
  the core is still there (`present`) or not (`none`, `missing`).

**Remember:** `coredumpctl list`; `coredumpctl info NAME`.
