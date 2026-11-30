# Answer: Rescue commits made on a detached HEAD

```sh
git reflog                 # find the commit
git branch cache <hash>
```

- git warns when you leave a detached HEAD with new commits and prints the
  hash. The reflog keeps it too.

**Remember:** `git branch name <hash>` from the reflog.
