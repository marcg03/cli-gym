tmux list-windows -t ops -F '#{window_name} #{pane_current_command}' > out.txt
