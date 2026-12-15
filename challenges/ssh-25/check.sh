#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s known_hosts ] || fail "known_hosts is missing or empty"
grep -q 'gym' known_hosts && fail "known_hosts still shows host names"
for h in web.gym db.gym db2.gym '[db.gym]:2222'; do
  ssh-keygen -F "$h" -f known_hosts > /dev/null || fail "ssh can no longer find $h"
done
[ "$(wc -l < known_hosts)" = 4 ] || fail "known_hosts should still hold 4 entries"
[ -e known_hosts.old ] && fail "known_hosts.old still holds the names"
echo right
