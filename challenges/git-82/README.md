# Answer: Remove a file from all history

```sh
git filter-branch --index-filter \
  'git rm --cached --ignore-unmatch secrets.env' -- main
```

- It rewrites every commit, so every hash changes. The old ones stay in
  `refs/original/` until deleted. The faster modern tool is `git filter-repo`
  (`--invert-paths --path secrets.env`), installed separately.
- A pushed secret is leaked anyway: change it.

**Remember:** `filter-branch --index-filter`, or filter-repo.
