# Answer: Lay out windows and panes

```sh
tmux new-window -t dev -n logs
tmux split-window -h -t dev:logs     # -h side by side, -v stacked
```

- Targets: `session:window.pane`, by name or index. In tmux, `-h` splits
  horizontally *into* left and right panes.

**Remember:** `new-window -n`, `split-window -h|-v`.
