# Answer: Print ps columns separated by commas

```sh
ps --ppid "$(pgrep -x supervisor)" --delimiter , -o pid,ppid,comm > out.txt
```

- `--delimiter C` (one character) puts C between columns instead of padding.
- Rewriting blanks into commas breaks on a name with a space, like
  `log shipper` here.

**Remember:** `ps --delimiter , -o ...`.
