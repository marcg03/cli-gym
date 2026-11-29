# Answer: Find lines that contain a word

```sh
grep dog pets.txt > out.txt
```

- `grep PATTERN FILE` prints every line of FILE that contains PATTERN.
- It matches anywhere in the line, so `hotdog` counts too.
- It is case sensitive: `Dog` does not match `dog`.

**Remember:** `grep word file` keeps the lines that contain the word.
