# Answer: Raise a service's core limit

```sh
journalctl -t systemd-coredump    # Resource limits disable core dumping for process ...
systemctl show -p LimitCORE ledger   # 0
systemctl edit ledger                # [Service] LimitCORE=infinity
```

- With a pipe pattern, the kernel hands every crash to systemd-coredump
  whatever the limit, and passes the limit along. A core limit of 0 makes it
  log the crash but keep no core. The unit sets `LimitCORE=0`.
- `systemctl edit` writes a drop-in and reloads; then start the service.
  Compare with a `Storage=none` in `coredump.conf`, which drops the cores of
  every program, not one.

**Remember:** "Resource limits disable core dumping": unit `LimitCORE=infinity`.
