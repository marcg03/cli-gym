# Answer: See what changed, briefly

```sh
git status --short > out.txt     # or: git status -s
```

- Two columns: the staged state, then the unstaged one. `M` modified, `A` added,
  `D` deleted, `??` untracked. `M ` is staged, ` M` is not.

**Remember:** `git status -s`.
