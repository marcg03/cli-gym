# Answer: Show kernel log times as dates

```sh
dmesg -T > out.txt          # [Mon Nov 30 13:05:12 2026] ...
```

- The kernel stamps messages with seconds since boot. `-T` converts them, and can
  be off after a suspend.
- `dmesg -w` keeps following new messages, like `tail -f`.
- `journalctl -k` shows dates by default, from journald's copy of the messages.
  Here journald has `ReadKMsg=false`, so there is no copy.

**Remember:** `dmesg -T` for dates.
