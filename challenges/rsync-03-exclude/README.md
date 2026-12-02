# Answer: Leave files out of a copy

```sh
rsync -a --exclude drafts/ --exclude '*.tmp' site/ public/
```

- Patterns match anywhere in the tree; a trailing `/` matches folders only, a
  leading `/` anchors to the source root. Quote globs so the shell leaves them.
  `--exclude-from=FILE` reads a list.

**Remember:** `--exclude PATTERN` (quoted); `dir/` = folders.
