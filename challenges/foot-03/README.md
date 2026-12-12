# Answer: Change the TERM foot sets

```ini
[main]
term=xterm-256color
```

- `term` (or `foot -t`) sets the TERM foot gives its shell, `foot` by default.
  `xterm-256color` is known everywhere but lacks some of foot's capabilities.
- The better fix is to install foot's entry on the server (`infocmp -x foot |
  ssh host -- tic -x -`).

**Remember:** `[main] term=`.
