# Answer: Split a pane

Press Ctrl-B then `%`, type the command and Enter, then Ctrl-D in each pane: 32
keys, mostly the command.

- Every tmux key starts with the prefix, Ctrl-B. `%` splits side by side, `"`
  splits top and bottom.
- Ctrl-B then an arrow moves between panes, `o` goes to the next one, `x` closes
  the current one, `z` zooms it to the whole window and back.
- A pane closes when its shell exits; tmux quits with the last one.

**Remember:** Ctrl-B % side by side, Ctrl-B " stacked.
