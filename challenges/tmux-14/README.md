# Answer: See what runs in each window

```sh
tmux list-windows -t ops -F '#{window_name} #{pane_current_command}' > out.txt
tmux list-panes -a -F '#{session_name}:#{window_index} #{pane_pid} #{pane_current_command}'
```

- Format variables give scripts what you see in the status bar: commands, PIDs,
  paths, sizes. `-a` lists across all sessions.

**Remember:** `-F '#{window_name} #{pane_current_command}'`.
