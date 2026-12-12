PATH=/run/current-system/sw/bin:$PATH
while :; do date > /var/lib/app/beat 2>/dev/null; sleep 1; done
