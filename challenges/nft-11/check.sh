#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = "$(sysctl -n net.netfilter.nf_conntrack_max)" ] || fail "out.txt does not hold the conntrack limit"
echo right
