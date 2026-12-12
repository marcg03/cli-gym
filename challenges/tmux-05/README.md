# Answer: List sessions in a script-friendly way

```sh
tmux list-sessions -F '#{session_name}' | sort > out.txt
tmux ls -F '#{session_name}'
```

- `-F` takes a format with `#{variables}`: `session_name`, `window_name`,
  `pane_current_command`, `pane_pid`... `tmux display -p '#{...}'` prints one
  value.

**Remember:** `-F '#{session_name}'`.
