# Answer: See your branch and its distance from the server

```sh
git status -sb > out.txt
```

- `-s` short format: two columns, staged (left) and unstaged (right), `??`
  untracked. `-b` adds the branch line.
- `--porcelain=v2 --branch` is the stable format for scripts. Ahead/behind
  counts compare with the last fetch, not the live server.

**Remember:** `git status -sb`: short format plus a `## branch...upstream [ahead N]` line.
