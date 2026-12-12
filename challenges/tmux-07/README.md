# Answer: Change an option on a running server

```sh
tmux set -g prefix C-a
tmux set -g base-index 1
```

- `set -g` changes a global option now; the same lines in `~/.tmux.conf` apply
  at start, and `tmux source ~/.tmux.conf` reloads it. `show -g` lists them.

**Remember:** `tmux set -g option value`, `source` the conf.
