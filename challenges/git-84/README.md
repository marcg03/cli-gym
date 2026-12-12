# Answer: Block a commit with a hook

```sh
#!/bin/sh
# .git/hooks/pre-commit
! git diff --cached | grep -q '^+.*DEBUG'
```

- Hooks are executable scripts in `.git/hooks` named after the event. A non-zero
  exit from `pre-commit` stops the commit. `--no-verify` skips it.
- Make it executable, or git ignores it with a hint.

**Remember:** `.git/hooks/pre-commit`, executable, exit non-zero to block.
