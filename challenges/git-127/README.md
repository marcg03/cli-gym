# Answer: Drop branches the server deleted

```sh
git fetch -q --prune
```

- Without it, `origin/old` stays forever after the server deleted `old`.
  `git config --global fetch.prune true` makes it the default.
- `git remote prune origin` prunes without fetching. Your local branches
  are never touched.

**Remember:** `git fetch --prune` deletes remote-tracking branches gone on the server.
