# Answer: Show only kernel warnings and errors

```sh
dmesg --level=warn+ > out.txt     # or: journalctl -k -p warning > out.txt
```

- `dmesg` prints the kernel ring buffer: hardware, drivers, OOM kills,
  segfaults. `-T` shows human dates, `-w` follows, `-H` pages with color.

**Remember:** `dmesg --level=warn+` (warn and more severe), `-T`.
