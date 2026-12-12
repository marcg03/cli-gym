# Answer: Fix the last commit message

```sh
git commit --amend -m 'Add a TODO for retries'
```

- `--amend` replaces the last commit with a new one: new message, plus anything
  staged. Its hash changes, so don't amend commits you already pushed.
- `--amend --no-edit` adds staged changes and keeps the message.

**Remember:** `git commit --amend`.
