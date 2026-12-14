# Answer: Show the last lines

```sh
journalctl -u chatty -n 3 -o cat > out.txt
```

- `-n N` shows the last N entries (10 without a number), like tail.
- `-e` opens the pager at the end.
- Surprise: `-n` picks the newest entries but keeps them in chronological order (oldest first). `-r` reverses the whole output (newest first), so `-n 3 -r` selects the same three but prints them backwards. Both are journalctl, a userspace tool reading the journal files; the kernel is not involved.

**Remember:** `journalctl -n N`.
