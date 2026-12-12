# Answer: Delete a line by its number

```sh
sed '1d' people.csv > out.txt
```

- An address can be a line number: `1d` deletes line 1, `3d` line 3.
- `$` is the last line: `$d` deletes it.

**Remember:** `sed '1d'` drops the first line.
