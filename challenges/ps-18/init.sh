pkill -f '/tmp/(worker|supervisor|runner|janitor)|/proc/self/comm|time.sleep.10' 2>/dev/null || true
pkill -x sleep 2>/dev/null || true
sleep 0.2
printf '#!/bin/sh\nwhile :; do sleep 1000; done\n' > /tmp/worker
chmod +x /tmp/worker
printf '#!%s python3\nimport time\ntime.sleep(10**6)\n' "$(command -v env)" > /tmp/janitor.py
chmod +x /tmp/janitor.py
nohup /tmp/janitor.py >/dev/null 2>&1 < /dev/null &
nohup python3 -c 'import time; time.sleep(10**6)' >/dev/null 2>&1 < /dev/null &
sleep 0.5
