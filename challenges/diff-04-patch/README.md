# Answer: Apply a patch

```sh
patch app.conf < fix.patch
```

- `patch` reads a unified diff and makes those changes. With no file name, it
  takes the name from the `---`/`+++` lines.
- `patch -R` undoes a patch, `--dry-run` tests it first.
- In a project, `patch -p1 < x.patch` drops the `a/` and `b/` that git puts in
  front of paths.

**Remember:** `patch file < changes.patch`.
