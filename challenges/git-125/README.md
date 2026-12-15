# Answer: Name the current commit after the nearest tag

```sh
git describe --tags > out.txt
```

- Output like `v1.1-2-gabc1234`: tag, 2 commits after it, commit abc1234.
  On a tagged commit it prints just the tag.
- Plain `git describe` only uses annotated tags. `--always` falls back to a
  hash, `--dirty` appends `-dirty` with uncommitted changes, `--abbrev=0`
  prints the tag only.

**Remember:** `git describe --tags`: nearest tag, commits since, and `g` plus the short hash.
