# Answer: Match at the start of a line

```sh
grep -o '^#[0-9a-f]*' theme.txt > out.txt
```

- In a pattern, `^` means "start of the line", so `^#` only matches a `#` that is
  the very first character.
- `-o` prints only the matching part instead of the whole line. Without `^`,
  it would also print the later colours (`#ffffff`, `#333333`, ...).
- Quote patterns with special characters (`'^#'`) so the shell passes them to grep
  unchanged.

**Remember:** `^` anchors a pattern to the start of the line.
