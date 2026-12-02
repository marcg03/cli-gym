# Answer: Fix a broken sudoers file

```sh
visudo -c                   # /etc/sudoers:NN:22: syntax error
sed -n 'NNp' /etc/sudoers   # alice ALL=(ALL) ALL,   <- trailing comma
visudo                      # fix it; visudo won't save a broken file
```

- A broken sudoers locks every admin out of sudo. As root (or with `pkexec visudo`,
  or a rescue boot) fix it with `visudo`, which refuses to save errors.
- Always edit with `visudo`, never a plain editor, for this reason.

**Remember:** `visudo -c` finds the line.
