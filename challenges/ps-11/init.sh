pkill -f '/tmp/(worker|supervisor|runner|janitor)|/proc/self/comm|time.sleep.10' 2>/dev/null || true
pkill -x sleep 2>/dev/null || true
sleep 0.2
printf '#!/bin/sh\nwhile :; do sleep 1000; done\n' > /tmp/worker
chmod +x /tmp/worker
nohup python3 -c 'import time; open("/proc/self/comm", "w").write("hog"); x = b"x" * (30 << 20); time.sleep(10**6)' >/dev/null 2>&1 < /dev/null &
nohup python3 -c 'import time; open("/proc/self/comm", "w").write("cache"); x = b"x" * (20 << 20); time.sleep(10**6)' >/dev/null 2>&1 < /dev/null &
nohup python3 -c 'import time; open("/proc/self/comm", "w").write("hog"); x = b"x" * (10 << 20); time.sleep(10**6)' >/dev/null 2>&1 < /dev/null &
nohup python3 -c 'import time; open("/proc/self/comm", "w").write("cache"); x = b"x" * (40 << 20); time.sleep(10**6)' >/dev/null 2>&1 < /dev/null &
nohup python3 -c 'import time; open("/proc/self/comm", "w").write("hog"); x = b"x" * (50 << 20); time.sleep(10**6)' >/dev/null 2>&1 < /dev/null &
sleep 1
sleep 0.5
