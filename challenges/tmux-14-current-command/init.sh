tmux kill-server 2>/dev/null || true
tmux new -d -s ops -n logs 'tail -f /dev/null'
tmux new-window -t ops -n wait 'sleep 9999'
