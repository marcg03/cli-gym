# Answer: Rename a term in the repository's files only

```sh
git ls-files -z | xargs -0 sed -i 's/acme_client/globex_client/g'
```

- `git ls-files` lists tracked files only, so build output (ignored) and scratch files (untracked) stay as they are; `grep -rl` would edit them too.
- `-z` ends each name with a NUL byte and `xargs -0` splits on it, so `src/old api.py` stays one argument. Without them, xargs splits at the space.
- `git grep -lz acme_client | xargs -0 sed -i ...` does the same, touching only tracked files that contain the term (sed -i on the others rewrites them unchanged).
- Check with `git diff --stat` before committing.

**Remember:** `git ls-files -z | xargs -0 sed -i 's/old/new/g'` edits exactly the tracked files, whatever their names.
