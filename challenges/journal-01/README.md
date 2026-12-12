# Answer: Show only the messages

```sh
journalctl -u chatty -o cat > out.txt
```

- `-o` picks the output format: `short` (default), `cat` (message only),
  `short-iso`, `verbose` (every field), `json`.

**Remember:** `-o cat` for bare messages.
