# Answer: Make a git shortcut

```sh
git config alias.st 'status --short'
```

- `git config key value` writes `.git/config`; `--global` writes `~/.gitconfig`
  for all repositories. `git config --list` shows everything.

**Remember:** `git config [--global] alias.name 'cmd'`.
