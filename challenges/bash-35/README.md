# Answer: Send a whole script's output to a log

```sh
exec >deploy.log 2>&1
```

- `exec` with only redirections changes them for the rest of the script.
  `exec > >(tee -a log) 2>&1` keeps showing output too.

**Remember:** `exec >log 2>&1` at the top.
