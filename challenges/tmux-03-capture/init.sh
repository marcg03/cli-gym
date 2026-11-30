tmux kill-server 2>/dev/null
tmux new -d -s logs "printf 'job %s ok\\n' alpha beta gamma; sleep 100000"
sleep 0.5
