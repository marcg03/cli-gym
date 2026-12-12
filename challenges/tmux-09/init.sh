tmux kill-server 2>/dev/null || true
rm -f /tmp/build.log
tmux new -d -s build 'i=0; while :; do i=$((i+1)); echo step $i; sleep 0.3; done'
