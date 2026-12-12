# Answer: Use the length of a line

```sh
awk 'length > 20' titles.txt > out.txt
```

- `length` on its own is the length of the whole line; `length($1)` of one field.

**Remember:** `awk 'length > N'` finds long lines.
