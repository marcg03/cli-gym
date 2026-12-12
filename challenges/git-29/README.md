# Answer: Recover a lost commit

```sh
git reflog
git reset --hard HEAD@{1}
```

- The reflog records every place HEAD has been, even commits no branch points to
  anymore. `HEAD@{1}` is where HEAD was one move ago.

**Remember:** `git reflog` finds lost commits.
