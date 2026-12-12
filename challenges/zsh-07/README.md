# Answer: Match everything except a pattern

```sh
setopt extendedglob
print -l files/^*.log > out.txt
```

- `setopt` turns zsh options on, `unsetopt` off. `extendedglob` adds `^` (not),
  `~` (except) and `#` (repeat) to globs.
- Put `setopt extendedglob` in `~/.zshrc` to keep it.

**Remember:** `setopt extendedglob`, then `^pattern`.
