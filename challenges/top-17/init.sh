pkill -f '/tmp/zoo/' 2>/dev/null || true
sleep 0.2
mkdir -p /tmp/zoo
printf '#!/bin/sh\nwhile :; do sleep 1000; done\n' > /tmp/zoo/worker
chmod +x /tmp/zoo/worker
for n in 4242 4343 4444; do nohup /tmp/zoo/worker $n > /dev/null 2>&1 < /dev/null & done
sleep 0.3
kill -STOP "$(pgrep -f 'worker 4343')"
