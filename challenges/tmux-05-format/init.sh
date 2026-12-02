tmux kill-server 2>/dev/null || true
for s in api db web cron; do tmux new -d -s $s; done
