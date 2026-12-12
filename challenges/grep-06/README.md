# Answer: Match whole words only

```sh
grep -w cat words.txt > out.txt
```

- `-w` (word) only matches when the pattern is a whole word: the characters
  around it must not be letters, digits or `_`.
- `cat.` and `(cat)` still match: punctuation ends a word.

**Remember:** `grep -w` matches whole words.
