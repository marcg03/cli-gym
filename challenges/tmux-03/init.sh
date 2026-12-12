tmux kill-server 2>/dev/null || true
tmux new -d -s logs "printf 'job %s ok\\n' alpha beta gamma; sleep 100000"
sleep 0.5
