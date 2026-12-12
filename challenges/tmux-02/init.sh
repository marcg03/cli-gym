tmux kill-server 2>/dev/null || true
rm -f /tmp/app.log
tmux new -d -s app
