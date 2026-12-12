# Answer: Squeeze repeated characters

```sh
tr -s ' ' < ragged.txt > out.txt
```

- `-s` (squeeze) turns a run of the same character into just one.
- Squeezed lines split cleanly with `cut -d ' '`.

**Remember:** `tr -s ' '` collapses repeated spaces.
