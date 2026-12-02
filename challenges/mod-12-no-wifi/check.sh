#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

n=$(ls /sys/class/ieee80211 2>/dev/null | wc -l)
[ "$n" -ge 1 ] || fail "there is still no WiFi radio (see iw phy)"
echo right
