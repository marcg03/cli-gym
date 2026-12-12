#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

gym-try-su alice bob bob >/dev/null || fail "alice still can't su to bob with bob's password"
before=0; [ -f /var/log/su-failed.log ] && before=$(wc -l < /var/log/su-failed.log)
gym-try-su carol alice wrong >/dev/null && fail "carol can su to alice with a wrong password"
new=$(tail -n +$((before + 1)) /var/log/su-failed.log 2>/dev/null)
[ "$new" = "carol -> alice" ] || fail "a failed su is not logged once to /var/log/su-failed.log"
echo right
