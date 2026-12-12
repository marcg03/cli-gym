# Answer: Fetch a branch into a local branch

```sh
git fetch origin release:release
```

- `src:dst` maps a remote ref to a local one. The default refspec,
  `+refs/heads/*:refs/remotes/origin/*`, is in `.git/config`.

**Remember:** refspec `src:dst`.
