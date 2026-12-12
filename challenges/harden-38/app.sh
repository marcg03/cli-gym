PATH=/run/current-system/sw/bin:$PATH
cat /proc/sys/kernel/random/uuid > /tmp/report.txt
while :; do sleep 2; done
