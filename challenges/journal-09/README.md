# Answer: Show a time window

```sh
journalctl --since '10 min ago'
```

- `--since`/`-S` and `--until`/`-U` take times like `'2026-11-30 14:00'`,
  `yesterday`, `today` or `'1 hour ago'`.

**Remember:** `journalctl --since '...' --until '...'`.
