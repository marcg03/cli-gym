# Answer: Filter rg's JSON output with jq

```sh
rg --json TODO app.py | jq 'select(.type == "match") | .data.line_number' > out.txt
```

- `rg --json` prints one JSON object per line: `begin`, `match`, `end` and
  `summary` messages. Select the `match` ones; the line is in `.data.lines.text`,
  the number in `.data.line_number`.
- `journalctl -o json` also prints one object per line (JSON Lines); `ip -j`,
  `lsblk -J` and `sqlite3 -json` print one document. jq reads both.

**Remember:** `rg --json` is JSON Lines: `jq 'select(.type == "match")'`.
