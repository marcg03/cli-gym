PATH=/run/current-system/sw/bin:$PATH
set -e
while :; do chown root /srv/data/f; chown nobody /srv/data/f; sleep 1; done
