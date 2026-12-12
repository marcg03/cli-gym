# Answer: Start a session in a folder

```sh
tmux new -d -s proj -c /tmp/proj
```

- `-c DIR` sets the starting folder for new-session, new-window and
  split-window; `-c '#{pane_current_path}'` opens new panes where you are.

**Remember:** `-c dir`.
