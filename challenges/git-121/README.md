# Answer: Undo a merge that is already pushed

```sh
git revert -m 1 --no-edit HEAD
```

- A merge has two parents, so revert must know which side is "mainline":
  `-m 1` keeps main's side and removes what the merge brought in.
- Later, re-merging the same branch brings nothing (its commits are
  already merged): revert the revert first.

**Remember:** `git revert -m 1 MERGE` undoes a merge relative to its first parent.
