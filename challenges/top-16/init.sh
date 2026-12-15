pkill -f '/tmp/zoo/' 2>/dev/null || true
sleep 0.2
mkdir -p /tmp/zoo
py=$(command -v python3)
for n in spawner keeper; do ln -sf "$py" /tmp/zoo/$n; done
# spawner: its child exits and it never waits. keeper: its child lives on.
nohup /tmp/zoo/spawner -c 'import os, time
if os.fork() == 0: os._exit(0)
time.sleep(1e9)' > /dev/null 2>&1 < /dev/null &
nohup /tmp/zoo/keeper -c 'import os, time
if os.fork() == 0: time.sleep(1e9)
os.wait()' > /dev/null 2>&1 < /dev/null &
sleep 0.5
