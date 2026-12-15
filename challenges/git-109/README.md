# Answer: List only the commits made on main itself

```sh
git log --first-parent --format=%s > out.txt
```

- A merge commit's first parent is the branch you were on, the second the
  branch merged in. `--first-parent` reads like a changelog of what landed
  on main.
- `--no-merges` drops merge commits instead (keeping the merged-in
  commits); `--merges` lists only merges.

**Remember:** `git log --first-parent` follows only the first parent of each merge: main's own line.
