# Answer: Search for text that looks like a pattern

```sh
grep -F 1.2.3 versions.txt > out.txt
```

- In a pattern, `.` means "any character", so `grep 1.2.3` also matches `1x2y3`.
- `-F` (fixed strings) searches for the text exactly as written, with no special
  characters. Escaping works too: `grep '1\.2\.3'`.

**Remember:** `grep -F` searches for plain text.
