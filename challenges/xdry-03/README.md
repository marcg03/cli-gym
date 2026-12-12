# Answer: Preview what rsync would copy

```sh
rsync -an --out-format='%n' src/ dst/       # or: rsync -anv, rsync -ani
```

- `-n` with `-v` lists what would change (with a header and totals); `-i`
  itemizes the reason per file; `--out-format='%n'` prints just the names.
- Files already the same (`a.txt`, same size and time) are skipped.

**Remember:** `rsync -an` is a dry run; add `-v`, `-i` or `--out-format` to see the list.
