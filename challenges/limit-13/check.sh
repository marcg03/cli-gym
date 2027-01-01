#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

p=$(pgrep -fx 'sleep 4242') || fail "sleep 4242 is not running anymore"
[ "$p" = "$(cat /run/encode.pid)" ] || fail "sleep 4242 was restarted"
[[ $(cat /proc/$p/cgroup) = */encode.scope ]] || fail "it is not in encode.scope anymore"
[ "$(systemctl show -p MemoryMax --value encode.scope)" = 314572800 ] || fail "its limit is $(systemctl show -p MemoryMax --value encode.scope)"
echo right
