# Answer: Remove a symlink to a folder

```sh
rm current
```

- `rm current` (or `unlink current`) removes the link only. With a trailing
  slash, which tab completion adds, `current/` means the folder behind it:
  `rm -r current/` empties `releases/v3` and then fails on the link itself.

**Remember:** `rm link`, never `rm -r link/`.
