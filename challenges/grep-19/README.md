# Answer: Search only some kinds of files

```sh
grep -r --include='*.conf' TODO project > out.txt
```

- `--include=GLOB` makes a recursive search look only at files whose name matches.
  Quote the glob so the shell doesn't expand it first.
- `--exclude=GLOB` skips files, `--exclude-dir=DIR` skips folders (like `.git`).

**Remember:** `grep -r --include='*.ext'` filters by file name.
