pkill -f '/tmp/(worker|supervisor|runner|janitor)|/proc/self/comm|time.sleep.10' 2>/dev/null || true
pkill -x sleep 2>/dev/null || true
sleep 0.2
printf '#!/bin/sh\nwhile :; do sleep 1000; done\n' > /tmp/worker
chmod +x /tmp/worker
nohup /tmp/worker 4242 >/dev/null 2>&1 < /dev/null &
nohup sleep 1001 >/dev/null 2>&1 < /dev/null &
a=$!
nohup sleep 1002 >/dev/null 2>&1 < /dev/null &
nohup sleep 1003 >/dev/null 2>&1 < /dev/null &
b=$!
sleep 0.3
kill -STOP "$a" "$b"
nohup python3 -c 'import os, time
if os.fork() == 0: os._exit(0)
time.sleep(10**6)' >/dev/null 2>&1 < /dev/null &
sleep 0.5
