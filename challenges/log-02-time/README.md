# Answer: Show kernel log times as dates

```sh
dmesg -T > out.txt          # [Mon Nov 30 13:05:12 2026] ...
dmesg -w          # keep following new messages, like tail -f
journalctl -k     # the journal's copy, with real timestamps, and -b -1 for the last boot
```

- The kernel stamps messages with seconds since boot. `-T` converts them, and can
  be off after a suspend: `journalctl -k` is exact.

**Remember:** `dmesg -T` for dates, `-w` to follow.
