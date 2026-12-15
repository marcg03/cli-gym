# The processes the top, htop and btop drills look at, started in the
# background: names and sizes that differ, so a wrong sort or filter shows.
#   indexer   about 64 MiB resident (RES), idle
#   mapper    2 GiB of address space (VIRT) it never touches, little RES
#   cruncher  busy about a third of one CPU
#   pool      one process with five threads, all asleep
#   worker    two copies, `worker 4242` and `worker 4343`, asleep
# A restart starts over: the old ones are stopped first.
pkill -f '/tmp/zoo/' 2>/dev/null || true
sleep 0.2
mkdir -p /tmp/zoo
py=$(command -v python3)
for name in indexer mapper cruncher pool; do ln -sf "$py" "/tmp/zoo/$name"; done
printf '#!/bin/sh\nwhile :; do sleep 1000; done\n' > /tmp/zoo/worker
chmod +x /tmp/zoo/worker
start() { nohup "$@" > /dev/null 2>&1 < /dev/null & }
start /tmp/zoo/indexer -c 'import time; b = bytearray(64 << 20); time.sleep(1e9)'
start /tmp/zoo/mapper -c 'import mmap, time; m = mmap.mmap(-1, 2 << 30, flags=mmap.MAP_PRIVATE); time.sleep(1e9)'
start /tmp/zoo/cruncher -c '
import time
while True:
    t = time.time()
    while time.time() - t < 0.03: pass
    time.sleep(0.06)'
start /tmp/zoo/pool -c '
import threading, time
for _ in range(4): threading.Thread(target=time.sleep, args=(1e9,), daemon=True).start()
time.sleep(1e9)'
start /tmp/zoo/worker 4242
start /tmp/zoo/worker 4343
sleep 0.5
