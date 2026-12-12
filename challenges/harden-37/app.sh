PATH=/run/current-system/sw/bin:$PATH
mkdir -p /var/lib/app 2>/dev/null
while :; do date >> /var/lib/app/log; sleep 1; done
