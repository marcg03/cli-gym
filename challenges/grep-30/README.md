# Answer: Find doubled words

```sh
grep -E '\b([[:alpha:]]+) \1\b' draft.txt > out.txt
```

- A back-reference `\1` matches the same text the first group matched, not
  the same pattern. In basic regexes the group is `\(...\)`:
  `grep '\b\([[:alpha:]]*\) \1\b'`.
- `\b` keeps `the theme` out: the repeat must end at a word boundary.

**Remember:** `\1` repeats what group 1 matched.
