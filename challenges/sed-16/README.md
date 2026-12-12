# Answer: Replace whole lines

```sh
sed '/^password/c password = ********' db.conf > out.txt
```

- `c TEXT` (change) replaces the whole addressed line with TEXT, whatever it held.
- With `s` you would need a pattern that matches the rest of the line.

**Remember:** `sed '/line/c text'` swaps a whole line.
