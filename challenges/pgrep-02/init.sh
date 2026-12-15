pkill -f '/tmp/(worker|logger)' 2>/dev/null || true
pkill -x sleep 2>/dev/null || true
sleep 0.2
printf '#!/bin/sh\nwhile :; do sleep 1000; done\n' > /tmp/worker
chmod +x /tmp/worker
cp /tmp/worker /tmp/worker-monitor
nohup /tmp/worker 4242 >/dev/null 2>&1 < /dev/null &
sleep 0.3
nohup /tmp/worker-monitor 9 >/dev/null 2>&1 < /dev/null &
nohup /tmp/worker 4343 >/dev/null 2>&1 < /dev/null &
sleep 0.3
nohup /tmp/worker 4444 >/dev/null 2>&1 < /dev/null &
sleep 0.3
