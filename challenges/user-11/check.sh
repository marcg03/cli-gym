#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
left=$(find / -xdev -uid 1001 2>/dev/null | head -1)
[ -z "$left" ] || fail "$left is still owned by uid 1001"
while read -r f; do
  [ "$(stat -c %u "$f")" = 0 ] || fail "$f is not owned by root"
done < /var/lib/gym/uid1001.list
[ "$(stat -c %u /srv/projects/legacy.c)" = 1002 ] || fail "leave the files of uid 1002 alone"
echo right
