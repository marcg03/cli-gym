# Answer: Show only kernel warnings and errors

```sh
dmesg --level=warn+ > out.txt
```

- `dmesg` prints the kernel ring buffer: hardware, drivers, OOM kills,
  segfaults. `-T` shows human dates, `-w` follows, `-H` pages with color.
- `journalctl -k -p warning` does the same from journald's copy of the messages.
  Here journald has `ReadKMsg=false`, so there is no copy.

**Remember:** `dmesg --level=warn+` (warn and more severe), `-T`.
