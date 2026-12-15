# Answer: Match lines of an exact shape

```sh
grep -xE '[0-9]{5}' codes.txt > out.txt
```

- `{5}` is exactly five, `{2,4}` two to four, `{3,}` three or more. In basic
  regexes write `\{5\}`.
- `-x` anchors the whole line; without it `123456` contains five digits.

**Remember:** `{n}`, `{n,m}`, `{n,}`: repeat counts.
