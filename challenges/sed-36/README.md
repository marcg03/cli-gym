# Answer: Strip control characters from a log

```sh
sed 's/[[:cntrl:]]//g' app.log > out.txt
```

- `[[:cntrl:]]` is the ASCII control characters: bytes 0 to 31 and 127
  (bell, backspace, escape, delete, and also tab and newline).
- sed never sees the newline at the end of a line, so the lines stay.
  `tr -d '[:cntrl:]'` would delete the newlines too and join everything;
  `tr -cd '[:print:]\n'` is the tr way.
- `[[:print:]]` is the opposite set for ASCII: visible characters plus space.

**Remember:** `[[:cntrl:]]` is bytes 0-31 and 127; in sed the newline is safe.
