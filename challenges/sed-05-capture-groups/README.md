# Answer: Swap parts of a line

```sh
sed -E 's/(.*), (.*)/\2 \1/' authors.txt > out.txt
```

- `-E` turns on extended patterns, as in `grep -E`.
- Parentheses capture what they match. In the replacement, `\1` is the first
  group and `\2` the second.
- `.*` means "any characters, as many as possible".
- Without `-E`, groups are written `\(...\)`.

**Remember:** `sed -E 's/(a)(b)/\2\1/'` reorders captured parts.
