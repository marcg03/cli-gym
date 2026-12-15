# Answer: Export a release as a tarball

```sh
git archive --prefix=shop-1.0/ -o shop-1.0.tar.gz v1.0
```

- The format follows `-o`'s extension (`.tar`, `.tar.gz`, `.zip`) or
  `--format`. Times inside are the commit time, so the archive is
  reproducible.
- Files marked `export-ignore` in `.gitattributes` are left out.
- `git archive --remote=...` asks a server for it.

**Remember:** `git archive --prefix=DIR/ -o FILE.tar.gz REV` packs a tree.
