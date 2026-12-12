# Answer: Esc lags inside tmux

```sh
tmux show -s escape-time        # 1000
tmux set -s escape-time 10
```

- Esc and the start of an arrow key's sequence are the same byte, so tmux
  waits `escape-time` ms to see whether more follows before passing Esc on.
  tmux before 3.5 waited 500 ms by default; 10 or 0 is fine on a local
  terminal.
- Put `set -s escape-time 10` in `~/.tmux.conf` to keep it.

**Remember:** Esc lag in tmux: `escape-time`.
