# Answer: See what's new on the server

```sh
git fetch origin
git log main..origin/main --format=%s > out.txt
```

- `fetch` only updates the `origin/...` branches. Nothing changes in your files
  until you merge. `git pull` is fetch plus merge (or rebase).

**Remember:** `git fetch`, then compare with `origin/main`.
