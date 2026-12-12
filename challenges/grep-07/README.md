# Answer: Match at the start of a line

```sh
grep -o '^[a-z]*' settings.conf > out.txt
```

- In a pattern, `^` means "start of the line", so `^[a-z]*` only matches
  letters that are the very first characters. On a comment line that is
  nothing, so it gives no output.
- `-o` prints only the matching part instead of the whole line. Without `^`,
  it would also print the words after `=` (`dark`, `item`, ...).
- Quote patterns with special characters (`'^[a-z]*'`) so the shell passes them
  to grep unchanged.

**Remember:** `^` anchors a pattern to the start of the line.
