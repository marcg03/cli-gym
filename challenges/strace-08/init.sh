pkill -x sentry 2>/dev/null; pkill -x supervisor 2>/dev/null; pkill -x worker 2>/dev/null; pkill -x monitor 2>/dev/null
mkdir -p /tmp/.gym
printf '#!/bin/sh\nwhile :; do date > /dev/null; sleep 0.5; done\n' > /tmp/.gym/worker
printf '#!/bin/sh\n/tmp/.gym/worker &\nwait\n' > /tmp/.gym/supervisor
printf '#!/bin/sh\nwhile :; do sleep 1; done\n' > /tmp/.gym/monitor
chmod +x /tmp/.gym/worker /tmp/.gym/supervisor /tmp/.gym/monitor
ln -sf "$(command -v strace)" /tmp/.gym/sentry
nohup /tmp/.gym/supervisor >/dev/null 2>&1 < /dev/null &
nohup /tmp/.gym/monitor >/dev/null 2>&1 < /dev/null &
sleep 0.3
nohup /tmp/.gym/sentry -o /dev/null -p "$(pgrep -x worker)" >/dev/null 2>&1 < /dev/null &
sleep 0.3
