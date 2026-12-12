# Answer: Log a pane's output to a file

```sh
tmux pipe-pane -t build -o 'cat >> /tmp/build.log'
```

- pipe-pane sends the pane's output to a shell command; `-o` toggles it (run
  again to stop). capture-pane takes a snapshot, pipe-pane a stream.

**Remember:** `tmux pipe-pane -o 'cat >> file'`.
