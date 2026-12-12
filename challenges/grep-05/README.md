# Answer: Show where the matches are

```sh
grep -n night poem.txt > out.txt
```

- `-n` puts the line number and a colon before each matching line: `3:...`.
- Useful to jump to the line in an editor (`vim +3 poem.txt`).

**Remember:** `grep -n` shows line numbers.
