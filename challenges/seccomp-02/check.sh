#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

systemctl is-active --quiet worker || fail "worker is $(systemctl is-active worker)"
f=$(systemctl show -p SystemCallFilter --value worker)
for c in reboot swapon mount; do echo "$f" | grep -qw $c || fail "worker may now call $c"; done
true
echo right
