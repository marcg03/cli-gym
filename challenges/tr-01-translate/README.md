# Answer: Change characters into others

```sh
tr a-z A-Z < shout.txt > out.txt
```

- `tr SET1 SET2` (translate) replaces each character of SET1 with the one in the
  same place in SET2: a with A, b with B, and so on.
- tr takes no file names: give it the file with `<`.
- It works on single characters. To replace words, use sed.

**Remember:** `tr a-z A-Z < file` uppercases.
