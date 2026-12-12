# Answer: Delete matching lines

```sh
sed '/^#/d' app.conf > out.txt
```

- A pattern between slashes before a command is an address: the command only runs
  on lines that match.
- `d` (delete) drops the line, so it isn't printed.
- Same result as `grep -v '^#'`, but it can be combined with other sed commands.

**Remember:** `sed '/pattern/d'` deletes matching lines.
