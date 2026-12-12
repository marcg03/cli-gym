# Answer: Fold a fix into an older commit

```sh
git commit --fixup=<hash>
git rebase -i --autosquash <hash>~1
```

- `--fixup` makes a commit named `fixup! <subject>`. `--autosquash` moves it under
  its target and marks it fixup. `rebase.autoSquash = true` makes that default.

**Remember:** `commit --fixup`, `rebase -i --autosquash`.
