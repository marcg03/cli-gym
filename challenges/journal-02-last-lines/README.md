# Answer: Show the last lines

```sh
journalctl -u chatty -n 3 -o cat > out.txt
```

- `-n N` shows the last N entries (10 without a number), like tail.
- `-e` opens the pager at the end.

**Remember:** `journalctl -n N`.
