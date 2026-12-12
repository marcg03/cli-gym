tmux kill-server 2>/dev/null || true
rm -f /tmp/srv.log
echo 'set -g remain-on-exit on' > /tmp/srv.conf
tmux -f /tmp/srv.conf new -d -s srv 'echo started >> /tmp/srv.log'
sleep 0.5
