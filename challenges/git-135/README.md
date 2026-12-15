# Answer: List the server's branches without fetching

```sh
git ls-remote origin > out.txt
```

- `--heads` (branches) and `--tags` limit the list; works with a URL too,
  without any local repository.
- Quick check whether a branch exists remotely: `git ls-remote --exit-code
  --heads origin NAME`.

**Remember:** `git ls-remote REMOTE` lists the server's refs with their hashes.
