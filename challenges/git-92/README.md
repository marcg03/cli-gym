# Answer: Delete a branch on the server

```sh
git push origin --delete old-ui      # same as: git push origin :old-ui
```

- A refspec is `src:dst`. An empty source pushes nothing over the destination,
  which deletes it. `git fetch --prune` cleans stale `origin/...` branches.

**Remember:** `git push origin --delete branch`.
