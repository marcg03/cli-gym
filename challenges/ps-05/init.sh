pkill -f 'worker|bytearray|supervisor|os.fork' 2>/dev/null; sleep 0.2
printf '#!/bin/sh\nwhile :; do sleep 1000; done\n' > /tmp/worker
chmod +x /tmp/worker
printf '#!/bin/sh\n/tmp/worker 4242\necho stopped\n' > /tmp/supervisor
chmod +x /tmp/supervisor
nohup /tmp/supervisor >/dev/null 2>&1 < /dev/null &
sleep 0.3
