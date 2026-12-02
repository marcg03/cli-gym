# Answer: Save a password without a prompt

```sh
echo plum-otter-55 | pass insert -e email/tuta
```

- `pass insert` asks twice, hidden. `-e` (echo) reads one line from stdin,
  which also works in scripts. Folders like `email/` are created on the way.
- A leading space keeps the command out of shell history, if your shell ignores
  such lines (zsh `HIST_IGNORE_SPACE`, bash `HISTCONTROL=ignorespace`).

**Remember:** `pass insert -e name` reads stdin.
