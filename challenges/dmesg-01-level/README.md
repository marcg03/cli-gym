# Answer: Show only kernel warnings and errors

```sh
dmesg --level=err,warn       # or: journalctl -k -p warning
```

- `dmesg` prints the kernel ring buffer: hardware, drivers, OOM kills,
  segfaults. `-T` shows human dates, `-w` follows, `-H` pages with color.

**Remember:** `dmesg --level=err,warn`, `-T`.
