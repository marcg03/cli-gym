# Answer: Fix an older commit message

```sh
git rebase -i HEAD~4      # change pick to reword on that line
```

- `reword` (`r`) stops to edit just the message. `edit` (`e`) stops to change
  the commit itself: amend, then `git rebase --continue`.
- Every commit after it gets a new hash.

**Remember:** `rebase -i`: reword, edit.
