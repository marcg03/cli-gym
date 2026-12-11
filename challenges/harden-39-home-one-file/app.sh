PATH=/run/current-system/sw/bin:$PATH
set -e
while :; do cat /root/app.conf > /dev/null; sleep 1; done
