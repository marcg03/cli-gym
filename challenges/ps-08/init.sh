pkill -f '/tmp/(worker|supervisor|runner|janitor)|/proc/self/comm|time.sleep.10' 2>/dev/null || true
pkill -x sleep 2>/dev/null || true
sleep 0.2
printf '#!/bin/sh\nwhile :; do sleep 1000; done\n' > /tmp/worker
chmod +x /tmp/worker
nohup /tmp/worker 4242 >/dev/null 2>&1 < /dev/null &
nohup /tmp/worker 4343 >/dev/null 2>&1 < /dev/null &
cp /tmp/worker /tmp/worker-monitor
cp /tmp/worker /tmp/runner
nohup /tmp/worker-monitor 4444 >/dev/null 2>&1 < /dev/null &
nohup /tmp/runner worker >/dev/null 2>&1 < /dev/null &
sleep 0.5
