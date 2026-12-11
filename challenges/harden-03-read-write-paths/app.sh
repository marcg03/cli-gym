PATH=/run/current-system/sw/bin:$PATH
set -e
while :; do date >> /srv/data/out.log; sleep 1; done
