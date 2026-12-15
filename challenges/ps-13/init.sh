pkill -f '/tmp/(worker|supervisor|runner|janitor)|/proc/self/comm|time.sleep.10' 2>/dev/null || true
pkill -x sleep 2>/dev/null || true
sleep 0.2
printf '#!/bin/sh\nwhile :; do sleep 1000; done\n' > /tmp/worker
chmod +x /tmp/worker
printf '#!/bin/sh\n/tmp/worker 4242 &\npython3 -c "import time; open(\x27/proc/self/comm\x27, \x27w\x27).write(\x27log shipper\x27); time.sleep(10**6)" &\n/tmp/worker 7 &\nwait\n' > /tmp/supervisor
chmod +x /tmp/supervisor
nohup /tmp/supervisor >/dev/null 2>&1 < /dev/null &
nohup /tmp/worker 4343 >/dev/null 2>&1 < /dev/null &
sleep 0.5
