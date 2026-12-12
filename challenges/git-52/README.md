# Answer: Push a new branch

```sh
git push -u origin fix-login
```

- `-u` (`--set-upstream`) records `origin/fix-login` as the branch's upstream:
  then `git push`, `git pull` and `git status` know where to look.

**Remember:** `git push -u origin branch` the first time.
