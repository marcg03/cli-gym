# Answer: Delete digits without losing brackets

```sh
tr -d '[:digit:]' < app.log > out.txt
```

- tr's sets are lists of characters, not regexes, and a class is written
  `[:digit:]`. In `[[:digit:]]` the extra `[` and `]` are plain characters
  added to the set, so tr deletes every bracket too.
- grep, sed and awk are the opposite: a class only works inside a bracket
  expression, `[[:digit:]]`.

**Remember:** tr writes a class `[:digit:]`; `[[:digit:]]` also deletes `[` and `]`.
