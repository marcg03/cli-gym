# Answer: Restart a pane's command

```sh
tmux respawn-pane -t srv          # -k kills a still-running command first
```

- With `remain-on-exit on`, a pane stays after its command ends so you can read
  the output; respawn-pane reruns the command (or a new one given as argument).

**Remember:** `respawn-pane [-k]`.
