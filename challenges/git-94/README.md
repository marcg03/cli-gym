# Answer: Pack loose objects

```sh
git gc            # or: git maintenance run
```

- Every new object starts as a file in `.git/objects`; `gc` compresses them into
  pack files and prunes old unreachable ones. `git count-objects -v` shows the
  state. `git maintenance start` schedules it.

**Remember:** `git gc`, `git count-objects -v`.
