tmux kill-server 2>/dev/null || true
tmux new -d -s fleet
tmux split-window -t fleet
