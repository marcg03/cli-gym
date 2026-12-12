# Answer: Start a session in the background

```sh
tmux new -d -s work         # new-session; attach later with: tmux a -t work
```

- `-d` detached, `-s` name. `tmux ls` lists sessions; `tmux has -t work` tests
  one in scripts.

**Remember:** `tmux new -d -s name`, `tmux a -t name`.
