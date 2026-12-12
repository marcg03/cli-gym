# Answer: Let sequences pass through tmux

```sh
tmux set -g allow-passthrough on
```

- With it on, a program can wrap a sequence as `ESC Ptmux; ... ESC \` (each
  ESC inside doubled) and tmux hands it to the outer terminal unchanged: image
  protocols, notifications. Off by default, since it bypasses tmux.
- It is a pane option: `-g` sets the global default.

**Remember:** `set -g allow-passthrough on`.
