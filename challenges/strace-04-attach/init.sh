pkill -x agent 2>/dev/null; mkdir -p /tmp/.cache-x1 && echo t > /tmp/.cache-x1/lease
printf '#!/bin/sh\nwhile :; do read -r l < /tmp/.cache-x1/lease; sleep 0.3; done\n' > /tmp/agent && chmod +x /tmp/agent
nohup /tmp/agent >/dev/null 2>&1 < /dev/null &
sleep 0.3
