# Answer: Undo a pushed commit safely

```sh
git revert --no-edit <hash>
```

- `revert` adds a commit doing the opposite. History stays, so it's safe on shared
  branches, unlike reset.

**Remember:** `git revert <commit>`.
