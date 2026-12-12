# Answer: Write to the kernel log

```sh
echo "gym: maintenance starts" > /dev/kmsg
echo "<3>gym: as an error" > /dev/kmsg      # <N> sets the level
dmesg | tail -2
```

- Handy to mark a moment before reproducing a problem, so you know which kernel
  messages came after it.
- `logger` writes to the system log (journal) instead.

**Remember:** write to `/dev/kmsg`.
