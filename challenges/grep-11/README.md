# Answer: Print only the part that matches

```sh
grep -o '[0-9][0-9][0-9][0-9]' history.txt > out.txt
```

- `-o` (only matching) prints just the matching text, each match on its own line.
  A line with two years gives two lines.
- Four `[0-9]` in a row match exactly four digits.

**Remember:** `grep -o` extracts the matches.
