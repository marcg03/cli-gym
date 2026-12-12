tmux kill-server 2>/dev/null || true
tmux new -d -s main
tmux set -s escape-time 1000
