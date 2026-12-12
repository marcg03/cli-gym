#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

cp /root/bundle/config.json /tmp/gym-config.json
jq '.process.args = ["sh", "-c", "cat /data/note; touch /data/x 2>/dev/null && echo writable"]' /tmp/gym-config.json > /root/bundle/config.json
got=$(cd /root/bundle && crun run gym-check 2>&1)
cp /tmp/gym-config.json /root/bundle/config.json
[ "$got" = hi ] || fail "in the container, /data is not a read-only /srv/data (it printed: $got)"
echo right
