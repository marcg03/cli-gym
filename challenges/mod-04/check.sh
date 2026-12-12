#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

for m in mac80211_hwsim mac80211 cfg80211; do
  [ -d /sys/module/$m ] && fail "$m is still loaded"
done
true
echo right
