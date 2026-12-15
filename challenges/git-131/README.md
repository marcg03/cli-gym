# Answer: Go back to the previous branch

```sh
git switch -q -
```

- `-` stands for `@{-1}`, the branch checked out before; `@{-2}` the one
  before that. Works with `git checkout -` and `git merge -` too.

**Remember:** `git switch -` goes back to the previous branch, like `cd -`.
