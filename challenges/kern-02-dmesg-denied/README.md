# Answer: Let users read the kernel log

```sh
su alice -c dmesg               # Operation not permitted
sysctl kernel.dmesg_restrict    # 1
sysctl -w kernel.dmesg_restrict=0
```

- Some kernel files are restricted by a sysctl, not by file permissions:
  `kernel.dmesg_restrict` for the log, `kernel.kptr_restrict` for kernel
  addresses, `kernel.perf_event_paranoid` for `perf`, `kernel.yama.ptrace_scope`
  for `strace -p` and gdb.
- Adding alice to `systemd-journal` or `adm` lets her read `journalctl -k`
  instead, which is often the better fix.

**Remember:** "Operation not permitted" as root works but a user doesn't: look
for a `*_restrict` sysctl.
