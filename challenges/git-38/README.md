# Answer: Replay a branch on top of main

```sh
git rebase main
```

- `rebase` takes your commits, then re-applies them one by one on the new base:
  a straight history. They get new hashes, so don't rebase commits others have.
- On a conflict: fix, `git add`, `git rebase --continue` (or `--abort`).

**Remember:** `git rebase main` from your branch.
