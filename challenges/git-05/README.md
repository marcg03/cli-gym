# Answer: Commit with a message

```sh
git commit -m 'Retry three times'
```

- Without `-m`, git opens your editor for the message. The first line is the
  subject: short, imperative.
- `git commit -am` also stages changes to tracked files first (not new ones).

**Remember:** `git commit -m 'message'`.
