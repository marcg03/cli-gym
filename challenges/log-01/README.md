# Answer: Read the kernel log

```sh
dmesg | sed -n 's/.*ticket //p' > out.txt
dmesg | grep -i tray
dmesg | tail          # the latest messages
```

- The kernel log holds what drivers and the kernel said since boot: disks found,
  errors, USB plugged in, processes killed. It's the first place to look when
  hardware misbehaves.
- `journalctl -k` shows the same through the journal.

**Remember:** `dmesg | grep word`.
