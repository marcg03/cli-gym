# Answer: Read what a pane shows

```sh
tmux capture-pane -p -t logs > out.txt          # -S -1000 to include scrollback
```

- `-p` prints to stdout instead of a tmux buffer. Scripts use it to wait for
  a prompt or read results from a long job.

**Remember:** `tmux capture-pane -p -t target`.
