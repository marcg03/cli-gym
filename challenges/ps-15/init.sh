pkill -f '/tmp/(worker|supervisor|runner|janitor)|/proc/self/comm|time.sleep.10' 2>/dev/null || true
pkill -x sleep 2>/dev/null || true
sleep 0.2
printf '#!/bin/sh\nwhile :; do sleep 1000; done\n' > /tmp/worker
chmod +x /tmp/worker
nohup python3 -c 'import threading, time; open("/proc/self/comm", "w").write("janitor")
for i in range(4): threading.Thread(target=time.sleep, args=(10**6,)).start()
time.sleep(10**6)' >/dev/null 2>&1 < /dev/null &
nohup python3 -c 'import threading, time; open("/proc/self/comm", "w").write("porter")
threading.Thread(target=time.sleep, args=(10**6,)).start()
time.sleep(10**6)' >/dev/null 2>&1 < /dev/null &
sleep 0.5
