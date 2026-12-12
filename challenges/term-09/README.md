# Answer: Configure tmux for your terminal

```
set -g default-terminal tmux-256color
set -as terminal-features ',foot:RGB'
set -s escape-time 10
```

- `default-terminal` is the TERM inside tmux; `terminal-features` describes
  the outer terminal; `escape-time` is how long tmux waits after Esc.
- `tmux source ~/.tmux.conf` applies it to a running server.

**Remember:** default-terminal inside, terminal-features outside.
