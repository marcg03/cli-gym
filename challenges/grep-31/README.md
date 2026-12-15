# Answer: Search a tree but skip some folders

```sh
grep -r --exclude-dir=node_modules --exclude-dir=.git TODO app > out.txt
```

- `--exclude-dir=GLOB` skips folders whose name matches, at any depth.
  `--exclude=GLOB` / `--include=GLOB` skip or keep files by name.
- grep doesn't read `.gitignore`; ripgrep (`rg`) does.

**Remember:** `--exclude-dir=NAME` (and `--exclude`, `--include` for files).
