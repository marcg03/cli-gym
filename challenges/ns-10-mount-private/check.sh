#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(pgrep -fx "sleep 1000" | head -1)
[ -n "$pid" ] || fail "no sleep 1000 is running"

[ -e /srv/notes.txt ] || fail "/srv lost its files on the machine"
[ "$(nsenter -t "$pid" -m findmnt -n -o FSTYPE /srv)" = tmpfs ] || fail "/srv is not a tmpfs for sleep 1000"
findmnt -n /srv >/dev/null && fail "the tmpfs shows up on the machine too"
echo right
