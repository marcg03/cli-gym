# Answer: Squash commits into one

```sh
git rebase -i HEAD~3      # keep the first pick, mark the others squash
```

- In the todo list, `pick` keeps a commit, `squash` (`s`) melds it into the one
  above and combines the messages, `fixup` (`f`) melds it and drops its message.
- `git reset --soft HEAD~3` then one commit does the same for the latest ones.

**Remember:** `rebase -i`: pick, squash, fixup.
