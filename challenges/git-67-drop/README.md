# Answer: Remove a commit from the middle

```sh
git rebase -i <commit>~1     # mark it drop, or delete its line
```

- `drop` (`d`) removes the commit; later ones are replayed without it, which can
  conflict if they touch the same lines.

**Remember:** `rebase -i`: drop.
