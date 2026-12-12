PATH=/run/current-system/sw/bin:$PATH
set -e
n=0
while :; do n=$((n + 1)); echo $n > /var/lib/app/count; sleep 1; done
