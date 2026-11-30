tmux kill-server 2>/dev/null
for s in api db web cron; do tmux new -d -s $s; done
