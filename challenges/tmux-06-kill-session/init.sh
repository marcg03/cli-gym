tmux kill-server 2>/dev/null
for s in old main scratch; do tmux new -d -s $s; done
