# Answer: Close one session

```sh
tmux kill-session -t old
```

- `kill-session -a -t keep` closes all but `keep`; `kill-server` closes all.

**Remember:** `tmux kill-session -t name`.
