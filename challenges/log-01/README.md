# Answer: Read the kernel log

```sh
dmesg | sed -n 's/.*ticket //p' > out.txt
```

- `dmesg` reads the kernel's ring buffer: what the kernel and drivers said since
  boot (disks found, errors, USB plugged in, processes killed). It's in memory, so
  the oldest lines are overwritten when it fills up, and a reboot clears it.
- `journalctl -k` shows the copy that journald, a userspace service, makes of it.
  The copy can go back to earlier boots (`-b -1`), and usually either command does.
- Here journald has `ReadKMsg=false` in `journald.conf`, so it makes no copy and only
  `dmesg` has the line.

**Remember:** `dmesg` asks the kernel, `journalctl -k` asks the journal.
