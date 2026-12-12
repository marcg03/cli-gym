tmux kill-server 2>/dev/null || true
tmux new -d -s grid -x 160 -y 48
for i in 1 2 3; do tmux split-window -v -t grid; tmux select-layout -t grid even-vertical; done
