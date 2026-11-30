# Answer: Read a file from an earlier commit

```sh
git show HEAD~2:config.ini > out.txt
```

- `HEAD~1` is the parent of the current commit, `HEAD~2` its grandparent.
  `REV:path` names a file in that commit.

**Remember:** `git show REV:path`, `HEAD~N`.
