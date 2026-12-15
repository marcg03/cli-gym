# Answer: Measure a tree while skipping some folders

```sh
du -s --exclude=node_modules proj > out.txt
```

- `--exclude` skips files and folders whose name matches the glob, at any
  depth. `-x` stays on one filesystem. `-a` lists files too, `-c` adds a
  total line.

**Remember:** `du --exclude=PATTERN`.
