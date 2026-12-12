#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = "$(systemctl show -p MainPID --value poller)" ] || fail "out.txt does not hold the PID that opens /etc/gym/token"
echo right
