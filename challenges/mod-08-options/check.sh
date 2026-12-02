#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

modprobe -c | grep -Eq '^options mac80211_hwsim .*radios=3' \
  || fail "no options line for mac80211_hwsim in /etc/modprobe.d (see modprobe -c)"
echo "reloading mac80211_hwsim to test it"
modprobe -r mac80211_hwsim && modprobe mac80211_hwsim || fail "could not reload mac80211_hwsim"
n=$(ls /sys/class/ieee80211 | wc -l)
[ "$n" = 3 ] || fail "after a reload there are $n radios, not 3"
echo right
